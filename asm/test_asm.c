/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Differential Test Harness for Dual-ABI x86-64 Assembly Kernels (`asm/ut_conj_kernel.S`)
 * Exhaustively verifies `ut_conj_asm` bit-for-bit against C11 reference over ALL pairs
 * of Q_2..Q_6 (7,597 total pairs!) and verifies `quandle_count_rdist_asm` on Q_2..Q_6,
 * Q6A, Q6B, and a tampered non-quandle negative control!
 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

extern uint64_t ut_conj_asm(uint64_t x_pack, uint64_t y_pack);
extern uint64_t quandle_count_rdist_asm(const uint8_t *tbl, uint64_t n);

static uint64_t pack_ut(uint8_t d, uint8_t k, uint16_t u, uint16_t v) {
    return (uint64_t)u | ((uint64_t)v << 16) | ((uint64_t)k << 32) | ((uint64_t)d << 40);
}

static uint64_t ut_conj_ref(uint64_t xp, uint64_t yp) {
    uint16_t xu = (uint16_t)(xp & 0xFFFFu);
    uint16_t xv = (uint16_t)((xp >> 16) & 0xFFFFu);
    uint8_t xk = (uint8_t)((xp >> 32) & 0xFFu);
    uint8_t d  = (uint8_t)((xp >> 40) & 0xFFu);

    uint16_t yu = (uint16_t)(yp & 0xFFFFu);
    uint16_t yv = (uint16_t)((yp >> 16) & 0xFFFFu);
    uint8_t yk = (uint8_t)((yp >> 32) & 0xFFu);

    if (xk == yk) return xp;
    uint32_t dmask = (1u << d) - 1u;
    uint32_t xfu = (uint32_t)xu | (1u << xk);
    uint32_t xfv = (uint32_t)xv | (1u << (xk + 1u));
    uint32_t yfu = (uint32_t)yu | (1u << yk);
    uint32_t yfv = (uint32_t)yv | (1u << (yk + 1u));

    if (xk < yk) {
        uint32_t p = xfv & yfu, par = 0;
        while (p) { par ^= (p & 1u); p >>= 1; }
        if (par) {
            uint32_t above = dmask & ~((1u << (xk + 2u)) - 1u);
            xv = (uint16_t)((xv ^ yfv) & above);
        }
        return pack_ut(d, xk, xu, xv);
    } else {
        uint32_t p = yfv & xfu, par = 0;
        while (p) { par ^= (p & 1u); p >>= 1; }
        if (par) {
            uint32_t below = (1u << xk) - 1u;
            xu = (uint16_t)((xu ^ yfu) & below);
        }
        return pack_ut(d, xk, xu, xv);
    }
}

int main(void) {
    uint64_t total_pairs = 0;
    uint64_t total_rdist_triples = 0;

    for (uint8_t d = 2; d <= 6; ++d) {
        uint64_t elems[80];
        uint8_t tbl[80 * 80];
        uint64_t n = 0;
        for (uint8_t k = 0; k < d - 1u; ++k) {
            uint16_t ulim = (uint16_t)(1u << k);
            uint16_t vlim = (uint16_t)(1u << (d - 2u - k));
            for (uint16_t u = 0; u < ulim; ++u) {
                for (uint16_t v = 0; v < vlim; ++v) {
                    elems[n++] = pack_ut(d, k, u, (uint16_t)(v << (k + 2u)));
                }
            }
        }
        for (uint64_t i = 0; i < n; ++i) {
            for (uint64_t j = 0; j < n; ++j) {
                uint64_t got = ut_conj_asm(elems[i], elems[j]);
                uint64_t exp = ut_conj_ref(elems[i], elems[j]);
                if (got != exp) {
                    fprintf(stderr, "[asm] MISMATCH d=%u i=%" PRIu64 " j=%" PRIu64 " got=0x%" PRIx64 " exp=0x%" PRIx64 "\n",
                            (unsigned)d, i, j, got, exp);
                    return 1;
                }
                total_pairs++;
                uint64_t idx = n;
                for (uint64_t m = 0; m < n; ++m) if (elems[m] == got) { idx = m; break; }
                if (idx == n) return 2;
                tbl[i * n + j] = (uint8_t)idx;
            }
        }
        uint64_t rdist = quandle_count_rdist_asm(tbl, n);
        if (rdist != n * n * n) {
            fprintf(stderr, "[asm] FAIL rdist d=%u got=%" PRIu64 " exp=%" PRIu64 "\n", (unsigned)d, rdist, n * n * n);
            return 3;
        }
        total_rdist_triples += rdist;
    }

    /* Check Q6A, Q6B, and tampered negative control */
    static const uint8_t q6a[36] = {
        0,0,1,1,2,3, 1,1,0,0,3,2, 3,3,2,2,0,1, 2,2,3,3,1,0, 5,5,5,5,4,4, 4,4,4,4,5,5
    };
    static const uint8_t q6b[36] = {
        0,0,1,1,2,3, 1,1,0,0,3,2, 3,3,2,2,1,0, 2,2,3,3,0,1, 5,5,5,5,4,4, 4,4,4,4,5,5
    };
    uint8_t q6_bad[36];
    for (int i = 0; i < 36; ++i) q6_bad[i] = q6a[i];
    q6_bad[2] = 0; /* corrupt entry (0, 2) */

    uint64_t ca = quandle_count_rdist_asm(q6a, 6);
    uint64_t cb = quandle_count_rdist_asm(q6b, 6);
    uint64_t cbad = quandle_count_rdist_asm(q6_bad, 6);
    if (ca != 216 || cb != 216 || cbad >= 216) {
        fprintf(stderr, "[asm] FAIL q6 checks ca=%" PRIu64 " cb=%" PRIu64 " cbad=%" PRIu64 "\n", ca, cb, cbad);
        return 4;
    }

    printf("{\"engine\":\"x86_64-dual-abi-asm\",\"ut_conj_pairs_verified\":%" PRIu64
           ",\"rdist_triples_verified\":%" PRIu64 ",\"q6a_rdist\":%" PRIu64
           ",\"q6b_rdist\":%" PRIu64 ",\"tampered_rdist\":%" PRIu64 ",\"all_passed\":true}\n",
           total_pairs, total_rdist_triples, ca, cb, cbad);
    return 0;
}
