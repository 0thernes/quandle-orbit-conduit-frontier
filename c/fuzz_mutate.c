/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * ISO C11 Fuzzing (100,000 iterations) & 6-Mutant Mutation Testing Harness
 * Compiled strictly with: gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3
 */
#include <inttypes.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
    uint8_t d;
    uint8_t k;
    uint32_t u_mask;
    uint32_t v_mask;
} UtElem;

static inline uint32_t popcnt32(uint32_t x) {
    uint32_t c = 0;
    while (x) {
        c += x & 1u;
        x >>= 1;
    }
    return c;
}

static inline UtElem ut_op(UtElem x, UtElem y) {
    if (x.k == y.k) return x;
    uint32_t dmask = (1u << x.d) - 1u;
    uint32_t xf_u = x.u_mask | (1u << x.k);
    uint32_t xf_v = x.v_mask | (1u << (x.k + 1u));
    uint32_t yf_u = y.u_mask | (1u << y.k);
    uint32_t yf_v = y.v_mask | (1u << (y.k + 1u));
    if (x.k < y.k) {
        if ((popcnt32(xf_v & yf_u) & 1u) != 0u) {
            uint32_t above = dmask & ~((1u << (x.k + 2u)) - 1u);
            x.v_mask = (x.v_mask ^ yf_v) & above;
        }
        return x;
    } else {
        if ((popcnt32(yf_v & xf_u) & 1u) != 0u) {
            uint32_t below = (1u << x.k) - 1u;
            x.u_mask = (x.u_mask ^ yf_u) & below;
        }
        return x;
    }
}

static inline bool ut_eq(UtElem a, UtElem b) {
    return a.d == b.d && a.k == b.k && a.u_mask == b.u_mask && a.v_mask == b.v_mask;
}

/* SplitMix64 deterministic PRNG */
static uint64_t g_rng = 0x20261203CAFEBABEULL;
static uint64_t rng_next(void) {
    uint64_t z = (g_rng += 0x9E3779B97F4A7C15ULL);
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL;
    return z ^ (z >> 31);
}

static UtElem random_ut(uint8_t d) {
    uint64_t r = rng_next();
    uint8_t k = (uint8_t)(r % (uint64_t)(d - 1u));
    uint32_t u = (uint32_t)((r >> 8) & ((1u << k) - 1u));
    uint32_t vbits = (uint32_t)(d - 2u - k);
    uint32_t v = (uint32_t)(((r >> 24) & ((1u << vbits) - 1u)) << (k + 2u));
    UtElem e = {d, k, u, v};
    return e;
}

/* 6 deliberately mutated operations to verify 100% (6/6) mutation kill rate */
static UtElem ut_op_mutant(UtElem x, UtElem y, int mid) {
    switch (mid) {
        case 1: /* M1: drop k == y.k guard -> corrupts same-orbit action */
            if (x.k == y.k) {
                uint32_t above = ((1u << x.d) - 1u) & ~((1u << (x.k + 2u)) - 1u);
                x.v_mask ^= above;
                return x;
            }
            return ut_op(x, y);
        case 2: /* M2: invert parity condition in k < y.k branch */
            if (x.k < y.k) {
                uint32_t dmask = (1u << x.d) - 1u;
                uint32_t xf_v = x.v_mask | (1u << (x.k + 1u));
                uint32_t yf_u = y.u_mask | (1u << y.k);
                uint32_t yf_v = y.v_mask | (1u << (y.k + 1u));
                if ((popcnt32(xf_v & yf_u) & 1u) == 0u) {
                    uint32_t above = dmask & ~((1u << (x.k + 2u)) - 1u);
                    x.v_mask = (x.v_mask ^ yf_v) & above;
                }
                return x;
            }
            return ut_op(x, y);
        case 3: /* M3: omit pivot bit 1<<k in yf_u */
            if (x.k < y.k) {
                uint32_t dmask = (1u << x.d) - 1u;
                uint32_t xf_v = x.v_mask | (1u << (x.k + 1u));
                uint32_t yf_u = y.u_mask; /* BUG */
                uint32_t yf_v = y.v_mask | (1u << (y.k + 1u));
                if ((popcnt32(xf_v & yf_u) & 1u) != 0u) {
                    uint32_t above = dmask & ~((1u << (x.k + 2u)) - 1u);
                    x.v_mask = (x.v_mask ^ yf_v) & above;
                }
                return x;
            }
            return ut_op(x, y);
        case 4: /* M4: replace XOR with OR in v_mask update */
            if (x.k < y.k) {
                uint32_t dmask = (1u << x.d) - 1u;
                uint32_t xf_v = x.v_mask | (1u << (x.k + 1u));
                uint32_t yf_u = y.u_mask | (1u << y.k);
                uint32_t yf_v = y.v_mask | (1u << (y.k + 1u));
                if ((popcnt32(xf_v & yf_u) & 1u) != 0u) {
                    uint32_t above = dmask & ~((1u << (x.k + 2u)) - 1u);
                    x.v_mask = (x.v_mask | yf_v) & above; /* BUG */
                }
                return x;
            }
            return ut_op(x, y);
        case 5: /* M5: skip k > y.k update */
            if (x.k > y.k) return x;
            return ut_op(x, y);
        case 6: /* M6: swap u_mask instead of XORing */
            if (x.k > y.k) {
                uint32_t below = (1u << x.k) - 1u;
                x.u_mask = y.u_mask & below;
                return x;
            }
            return ut_op(x, y);
        default:
            return ut_op(x, y);
    }
}

static bool test_quandle_suite(int mid) {
    /* Exhaustive check on Q_4 (d = 4, 12 elements) */
    UtElem elems[12];
    int n = 0;
    for (uint8_t k = 0; k < 3; ++k) {
        for (uint32_t u = 0; u < (1u << k); ++u) {
            for (uint32_t v = 0; v < (1u << (2u - k)); ++v) {
                UtElem e = {4, k, u, v << (k + 2u)};
                elems[n++] = e;
            }
        }
    }
    for (int i = 0; i < n; ++i) {
        if (!ut_eq(ut_op_mutant(elems[i], elems[i], mid), elems[i])) return false;
        for (int j = 0; j < n; ++j) {
            UtElem xy = ut_op_mutant(elems[i], elems[j], mid);
            if (!ut_eq(ut_op_mutant(xy, elems[j], mid), elems[i])) return false;
            if (!ut_eq(ut_op_mutant(elems[j], ut_op_mutant(elems[j], elems[i], mid), mid), elems[j])) return false;
            for (int l = 0; l < n; ++l) {
                UtElem lhs = ut_op_mutant(xy, elems[l], mid);
                UtElem rhs = ut_op_mutant(ut_op_mutant(elems[i], elems[l], mid),
                                          ut_op_mutant(elems[j], elems[l], mid), mid);
                if (!ut_eq(lhs, rhs)) return false;
            }
        }
    }
    /* Non-triviality check: g_0 * g_1 != g_0 and g_1 * g_0 != g_1 */
    UtElem g0 = {4, 0, 0, 0};
    UtElem g1 = {4, 1, 0, 0};
    if (ut_eq(ut_op_mutant(g0, g1, mid), g0)) return false;
    if (ut_eq(ut_op_mutant(g1, g0, mid), g1)) return false;
    return true;
}

/* Optional libFuzzer entry point (compiled when -DFUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION is set) */
#ifdef FUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION
int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size) {
    if (size < 6) return 0;
    uint8_t d = (uint8_t)(3u + (data[0] % 6u));
    UtElem x = {d, (uint8_t)(data[1] % (d - 1u)), 0u, 0u};
    UtElem y = {d, (uint8_t)(data[2] % (d - 1u)), 0u, 0u};
    UtElem z = {d, (uint8_t)(data[3] % (d - 1u)), 0u, 0u};
    x.u_mask = (uint32_t)data[4] & ((1u << x.k) - 1u);
    y.v_mask = ((uint32_t)data[5] & ((1u << (d - 2u - y.k)) - 1u)) << (y.k + 2u);
    if (!ut_eq(ut_op(ut_op(x, y), y), x)) abort();
    if (!ut_eq(ut_op(ut_op(x, y), z), ut_op(ut_op(x, z), ut_op(y, z)))) abort();
    return 0;
}
#else
int main(void) {
    /* 1. 100,000-iteration fuzz harness over d in {3, 4, 5, 6, 8, 10} */
    const uint8_t dims[6] = {3, 4, 5, 6, 8, 10};
    for (uint32_t it = 0; it < 100000u; ++it) {
        uint8_t d = dims[it % 6u];
        UtElem x = random_ut(d);
        UtElem y = random_ut(d);
        UtElem z = random_ut(d);
        if (!ut_eq(ut_op(x, x), x)) { fprintf(stderr, "FAIL idem\n"); return 1; }
        if (!ut_eq(ut_op(ut_op(x, y), y), x)) { fprintf(stderr, "FAIL invol\n"); return 1; }
        if (!ut_eq(ut_op(y, ut_op(y, x)), y)) { fprintf(stderr, "FAIL 2-loc-red\n"); return 1; }
        if (!ut_eq(ut_op(ut_op(x, y), z), ut_op(ut_op(x, z), ut_op(y, z)))) {
            fprintf(stderr, "FAIL rdist\n"); return 1;
        }
        /* Check (d-1)-reductivity on random right-nested word of length d-1 */
        UtElem w1 = x, w2 = y;
        for (uint8_t step = 0; step < (uint8_t)(d - 1u); ++step) {
            UtElem a = random_ut(d);
            w1 = ut_op(a, w1);
            w2 = ut_op(a, w2);
        }
        if (!ut_eq(w1, w2)) { fprintf(stderr, "FAIL (d-1)-reductive at d=%u\n", (unsigned)d); return 1; }
    }

    /* 2. Baseline + 6-mutant mutation suite */
    if (!test_quandle_suite(0)) {
        fprintf(stderr, "[c-fuzz] FAIL: baseline suite failed!\n");
        return 2;
    }
    int killed = 0;
    for (int m = 1; m <= 6; ++m) {
        if (!test_quandle_suite(m)) killed++;
    }
    printf("{\"engine\":\"c11-fuzz-mutate\",\"fuzz_iterations\":100000,\"dims_tested\":[3,4,5,6,8,10],"
           "\"mutants_total\":6,\"mutants_killed\":%d,\"kill_rate\":%.2f,\"all_passed\":%s}\n",
           killed, (double)killed / 6.0, killed == 6 ? "true" : "false");
    return killed == 6 ? 0 : 3;
}
#endif
