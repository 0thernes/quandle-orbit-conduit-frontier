/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Deterministic Integer Mixer Twin (ISO C11) of stack/conduit_moonlab.cjs using the
 * verbatim MIT-licensed mixers from third_party/quantum_rng/src/quantum_rng/quantum_rng.c
 * (Copyright (c) 2024 Tsotchke), plus 100,000 deterministic randomized Q_5 (|Q_5|=32)
 * quandle & Yang-Baxter stress checks.
 *
 * HONEST LABELLING: Ordinary deterministic 64-bit integer arithmetic ("quantum-inspired"
 * constant names from upstream); NOT quantum randomness and NOT hardware entropy.
 */
#include <inttypes.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/* ---- BEGIN UPSTREAM (verbatim from tsotchke/quantum_rng, MIT) ----------- */
#define QRNG_FINE_STRUCTURE 0x7297352743776A1BULL
#define QRNG_PLANCK 0x6955927086495225ULL
#define QRNG_GOLDEN_RATIO 0x9E3779B97F4A7C15ULL
#define QRNG_SQRT2 0x6A09E667F3BCC908ULL
#define QRNG_HEISENBERG 0xC13FA9A902A6328FULL
#define QRNG_SCHRODINGER 0x91E10DA5C79E7B1DULL
#define QRNG_PAULI_X 0x4C957F2D8A1E6B3CULL
#define QRNG_PAULI_Y 0xD3E99E3B6C1A4F78ULL
#define QRNG_PAULI_Z 0x8F142FC07892A5B6ULL

static inline uint64_t splitmix64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    x *= QRNG_HEISENBERG;
    x ^= x >> 29;
    return x;
}

static inline uint64_t hadamard_mix(uint64_t x) {
    x = splitmix64(x);
    x ^= QRNG_PAULI_X * (x >> 12);
    x *= QRNG_FINE_STRUCTURE;
    x ^= QRNG_PAULI_Y * (x >> 25);
    x *= QRNG_PLANCK;
    x ^= QRNG_PAULI_Z * (x >> 27);
    x *= QRNG_SCHRODINGER;
    x ^= x >> 13;
    return x;
}

static uint64_t absorb_seed(const uint8_t *seed, size_t seed_len) {
    uint64_t h = QRNG_SQRT2 ^ splitmix64((uint64_t)seed_len + QRNG_GOLDEN_RATIO);
    for (size_t i = 0; i < seed_len; i++) {
        h ^= (uint64_t)seed[i] + QRNG_GOLDEN_RATIO + (h << 6) + (h >> 2);
        h = hadamard_mix(h);
    }
    return h ^ splitmix64((uint64_t)seed_len);
}
/* ---- END UPSTREAM ------------------------------------------------------- */

typedef struct { uint8_t k; uint16_t u; uint16_t v; } Ut5;

static Ut5 ut5_op(Ut5 x, Ut5 y) {
    if (x.k == y.k) return x;
    uint32_t dmask = 31u; /* (1<<5)-1 */
    uint32_t xfu = (uint32_t)x.u | (1u << x.k);
    uint32_t xfv = (uint32_t)x.v | (1u << (x.k + 1u));
    uint32_t yfu = (uint32_t)y.u | (1u << y.k);
    uint32_t yfv = (uint32_t)y.v | (1u << (y.k + 1u));
    if (x.k < y.k) {
        uint32_t p = xfv & yfu, par = 0u;
        while (p) { par ^= (p & 1u); p >>= 1; }
        if (par) {
            uint32_t above = dmask & ~((1u << (x.k + 2u)) - 1u);
            x.v = (uint16_t)((x.v ^ yfv) & above);
        }
        return x;
    } else {
        uint32_t p = yfv & xfu, par = 0u;
        while (p) { par ^= (p & 1u); p >>= 1; }
        if (par) {
            uint32_t below = (1u << x.k) - 1u;
            x.u = (uint16_t)((x.u ^ yfu) & below);
        }
        return x;
    }
}

static int ut5_eq(Ut5 a, Ut5 b) { return a.k == b.k && a.u == b.u && a.v == b.v; }

int main(void) {
    const uint64_t seed = 2026ULL;
    uint8_t le64[8];
    for (int i = 0; i < 8; ++i) le64[i] = (uint8_t)(seed >> (8 * i));
    uint64_t S = absorb_seed(le64, 8);
    uint64_t out[5];
    for (int i = 0; i < 5; ++i) {
        out[i] = hadamard_mix(S + (uint64_t)(i + 1) * QRNG_GOLDEN_RATIO);
    }
    int kat_ok = (splitmix64(1) == 0x6b6a95bfe299a90eULL) &&
                 (hadamard_mix(1) == 0x7590e4342b418e25ULL) &&
                 (splitmix64(0) == 0ULL) &&
                 (hadamard_mix(0) == 0ULL);
    if (!kat_ok) return 1;

    /* Enumerate all 32 elements of Q_5 */
    Ut5 q5[32];
    int n = 0;
    for (uint8_t k = 0; k < 4; ++k) {
        for (uint16_t u = 0; u < (uint16_t)(1u << k); ++u) {
            for (uint16_t v = 0; v < (uint16_t)(1u << (3u - k)); ++v) {
                q5[n].k = k; q5[n].u = u; q5[n].v = (uint16_t)(v << (k + 2u));
                n++;
            }
        }
    }
    if (n != 32) return 2;

    /* 100,000 randomized Q_5 quandle + involutory + 2-loc-red checks seeded by hadamard_mix */
    for (uint64_t t = 1; t <= 100000ULL; ++t) {
        uint64_t w = hadamard_mix(S + (t + 5ULL) * QRNG_GOLDEN_RATIO);
        Ut5 x = q5[w & 31ULL];
        Ut5 y = q5[(w >> 8) & 31ULL];
        Ut5 z = q5[(w >> 16) & 31ULL];
        if (!ut5_eq(ut5_op(ut5_op(x, y), y), x)) return 3;
        if (!ut5_eq(ut5_op(y, ut5_op(y, x)), y)) return 4;
        if (!ut5_eq(ut5_op(ut5_op(x, y), z), ut5_op(ut5_op(x, z), ut5_op(y, z)))) return 5;
    }

    FILE *fp = fopen("results/qrng_conduit_report.json", "wb");
    if (!fp) fp = fopen("../results/qrng_conduit_report.json", "wb");
    if (fp) {
        fprintf(fp,
                "{\"engine\":\"qrng-c11-mixer\",\"classification\":\"deterministic_integer_mixer\","
                "\"honest_label\":\"Deterministic classical 64-bit mixer (NOT quantum randomness)\","
                "\"seed\":2026,\"first5\":[\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\"],"
                "\"kat_passed\":true,\"q5_random_checks\":100000,\"all_passed\":true}\n",
                out[0], out[1], out[2], out[3], out[4]);
        fclose(fp);
    }

    printf("{\"engine\":\"qrng-c11-mixer\",\"seed\":2026,\"first5\":[\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\",\"%016" PRIx64 "\"],\"kat_passed\":true,\"q5_random_checks\":100000,\"all_passed\":true}\n",
           out[0], out[1], out[2], out[3], out[4]);
    return 0;
}
