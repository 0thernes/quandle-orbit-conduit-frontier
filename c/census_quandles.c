/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Exhaustive Isomorphism-Free Finite Quandle & Orbit-Series Tree Census (n = 1..7)
 * Compiled strictly with: gcc -std=c11 -Wall -Wextra -Werror -Wshadow -O3
 *
 * Independently enumerates all finite right-quandles up to isomorphism for n = 1..7,
 * reproduces OEIS A181769 (1, 1, 3, 7, 22, 73, 298), filters to terminating orbit series
 * (tOS: 1, 1, 2, 5, 15, 57, 250), computes canonical orbit series trees Gamma(Q),
 * and verifies Li-Nasybullov-Yan Conjecture 1 exhaustively for all n <= 7:
 * a finite Q in tOS is uniquely determined by Gamma(Q) iff Q =~ T_n or Q =~ T_{m,n}.
 */
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAXN 7
#define MAX_ISO 512

typedef struct {
    int n;
    uint8_t op[MAXN][MAXN];
    bool in_tos;
    int height;
    char tree_sig[64];
} Quandle;

static Quandle g_found[MAX_ISO];
static int g_nfound = 0;

/* Exact canonical tree signature of orbit series tree Gamma(Q) */
static void compute_tree_rec(int n, const uint8_t op[MAXN][MAXN], const int *elems, int m,
                             bool *ok_tos, int *out_h, char *out_sig, size_t cap) {
    if (m <= 1) {
        *ok_tos = true;
        *out_h = 0;
        snprintf(out_sig, cap, "1");
        return;
    }
    /* Compute connected components (orbits) under right translations restricted to elems */
    int comp[MAXN];
    for (int i = 0; i < m; ++i) comp[i] = -1;
    int ncomp = 0;
    for (int i = 0; i < m; ++i) {
        if (comp[i] != -1) continue;
        int q[MAXN], qh = 0, qt = 0;
        q[qt++] = i;
        comp[i] = ncomp;
        while (qh < qt) {
            int u = q[qh++];
            int eu = elems[u];
            for (int j = 0; j < m; ++j) {
                int ev = op[eu][elems[j]];
                /* find ev in elems */
                for (int w = 0; w < m; ++w) {
                    if (elems[w] == ev && comp[w] == -1) {
                        comp[w] = ncomp;
                        q[qt++] = w;
                    }
                }
            }
        }
        ncomp++;
    }
    if (ncomp == 1) {
        /* Single orbit of size m >= 2 -> orbit series does NOT terminate! */
        *ok_tos = false;
        *out_h = -1;
        snprintf(out_sig, cap, "INF");
        return;
    }
    /* Check if all orbits are trivial singletons (trivial quandle of size m) */
    bool all_triv = true;
    for (int i = 0; i < m && all_triv; ++i) {
        for (int j = 0; j < m; ++j) {
            if (op[elems[i]][elems[j]] != elems[i]) {
                all_triv = false;
                break;
            }
        }
    }
    if (all_triv) {
        *ok_tos = true;
        *out_h = 1;
        snprintf(out_sig, cap, "T%d", m);
        return;
    }

    char child_sigs[MAXN][64];
    int max_ch = 0;
    for (int c = 0; c < ncomp; ++c) {
        int sub[MAXN], sm = 0;
        for (int i = 0; i < m; ++i) {
            if (comp[i] == c) sub[sm++] = elems[i];
        }
        bool cok = false;
        int ch = 0;
        compute_tree_rec(n, op, sub, sm, &cok, &ch, child_sigs[c], sizeof(child_sigs[c]));
        if (!cok) {
            *ok_tos = false;
            *out_h = -1;
            snprintf(out_sig, cap, "INF");
            return;
        }
        if (ch > max_ch) max_ch = ch;
    }
    /* Sort child signatures lexicographically for canonical isomorphism-invariant tree encoding */
    for (int i = 0; i < ncomp; ++i) {
        for (int j = i + 1; j < ncomp; ++j) {
            if (strcmp(child_sigs[i], child_sigs[j]) > 0) {
                char tmp[64];
                memcpy(tmp, child_sigs[i], 64);
                memcpy(child_sigs[i], child_sigs[j], 64);
                memcpy(child_sigs[j], tmp, 64);
            }
        }
    }
    *ok_tos = true;
    *out_h = max_ch + 1;
    size_t pos = 0;
    pos += (size_t)snprintf(out_sig + pos, cap - pos, "(");
    for (int c = 0; c < ncomp; ++c) {
        if (c > 0 && pos < cap) pos += (size_t)snprintf(out_sig + pos, cap - pos, ",");
        if (pos < cap) pos += (size_t)snprintf(out_sig + pos, cap - pos, "%s", child_sigs[c]);
    }
    if (pos < cap) snprintf(out_sig + pos, cap - pos, ")");
}

/* Exact quandle isomorphism check via backtracking permutation search */
static bool iso_bt(int n, const uint8_t a[MAXN][MAXN], const uint8_t b[MAXN][MAXN],
                   int idx, int perm[MAXN], bool used[MAXN]) {
    if (idx == n) return true;
    for (int v = 0; v < n; ++v) {
        if (used[v]) continue;
        perm[idx] = v;
        bool ok = true;
        for (int i = 0; i <= idx && ok; ++i) {
            int ai = a[idx][i];
            if (ai <= idx && b[v][perm[i]] != perm[ai]) ok = false;
            int ia = a[i][idx];
            if (ok && ia <= idx && b[perm[i]][v] != perm[ia]) ok = false;
        }
        if (ok) {
            used[v] = true;
            if (iso_bt(n, a, b, idx + 1, perm, used)) return true;
            used[v] = false;
        }
    }
    return false;
}

static bool are_isomorphic(int n, const uint8_t a[MAXN][MAXN], const uint8_t b[MAXN][MAXN]) {
    /* Quick invariant filter: sorted multiset of column fixed-point counts */
    int fa[MAXN] = {0}, fb[MAXN] = {0};
    for (int y = 0; y < n; ++y) {
        for (int x = 0; x < n; ++x) {
            if (a[x][y] == x) fa[y]++;
            if (b[x][y] == x) fb[y]++;
        }
    }
    for (int i = 0; i < n; ++i) {
        for (int j = i + 1; j < n; ++j) {
            if (fa[i] > fa[j]) { int t = fa[i]; fa[i] = fa[j]; fa[j] = t; }
            if (fb[i] > fb[j]) { int t = fb[i]; fb[i] = fb[j]; fb[j] = t; }
        }
    }
    for (int i = 0; i < n; ++i) if (fa[i] != fb[i]) return false;
    int perm[MAXN];
    bool used[MAXN] = {false};
    return iso_bt(n, a, b, 0, perm, used);
}

/* Backtracking column-by-column quandle generator with symmetry breaking on column cycle types */
static uint8_t g_tbl[MAXN][MAXN];
static int g_N;
static uint8_t g_perms[5040][MAXN];
static int g_nperms = 0;

static void gen_perms(int idx, uint8_t cur[MAXN], bool used[MAXN]) {
    if (idx == g_N) {
        memcpy(g_perms[g_nperms++], cur, (size_t)g_N);
        return;
    }
    for (int v = 0; v < g_N; ++v) {
        if (!used[v]) {
            used[v] = true;
            cur[idx] = (uint8_t)v;
            gen_perms(idx + 1, cur, used);
            used[v] = false;
        }
    }
}

/* Exact conjugacy-class canonical filter for R_0 (permutation fixing 0):
 * Every permutation of {1..N-1} is conjugate in S_{N-1} to a UNIQUE permutation
 * whose cycles are contiguous intervals [start .. start+L-1] of non-decreasing lengths
 * L_1 <= L_2 <= ... <= L_r, each acting as x -> x+1 (wrapping start+L-1 -> start). */
static bool is_canonical_r0(const uint8_t *perm, int n) {
    if (perm[0] != 0) return false;
    int pos = 1;
    int prev_len = 0;
    while (pos < n) {
        /* Find cycle length starting at pos */
        int cur = pos;
        int len = 0;
        while (true) {
            int nxt = perm[cur];
            len++;
            if (nxt == pos) break;
            if (nxt != cur + 1) return false;
            cur = nxt;
            if (len > n) return false;
        }
        if (len < prev_len) return false;
        prev_len = len;
        pos += len;
    }
    return true;
}

static void search_cols(int y) {
    if (y == g_N) {
        /* Complete O(N^3) self-distributivity check (catches all triples unconditionally) */
        for (int x = 0; x < g_N; ++x) {
            for (int u = 0; u < g_N; ++u) {
                uint8_t xu = g_tbl[x][u];
                for (int z = 0; z < g_N; ++z) {
                    if (g_tbl[xu][z] != g_tbl[g_tbl[x][z]][g_tbl[u][z]]) return;
                }
            }
        }
        /* Deduplicate up to isomorphism */
        for (int k = 0; k < g_nfound; ++k) {
            if (are_isomorphic(g_N, g_tbl, g_found[k].op)) return;
        }
        Quandle *q = &g_found[g_nfound++];
        q->n = g_N;
        memcpy(q->op, g_tbl, sizeof(g_tbl));
        int all[MAXN];
        for (int i = 0; i < g_N; ++i) all[i] = i;
        compute_tree_rec(g_N, q->op, all, g_N, &q->in_tos, &q->height, q->tree_sig, sizeof(q->tree_sig));
        return;
    }

    for (int p = 0; p < g_nperms; ++p) {
        if (g_perms[p][y] != (uint8_t)y) continue; /* idempotence: y * y = y */
        if (y == 0 && !is_canonical_r0(g_perms[p], g_N)) continue;

        for (int x = 0; x < g_N; ++x) g_tbl[x][y] = g_perms[p][x];

        /* Partial self-distributivity pruning on already-filled columns [0..y] */
        bool ok = true;
        for (int z = 0; z <= y && ok; ++z) {
            for (int u = 0; u <= y && ok; ++u) {
                int uz = g_tbl[u][z];
                if (uz > y) continue;
                for (int x = 0; x < g_N; ++x) {
                    if (g_tbl[g_tbl[x][u]][z] != g_tbl[g_tbl[x][z]][uz]) {
                        ok = false;
                        break;
                    }
                }
            }
        }
        if (ok) search_cols(y + 1);
    }
}

static bool is_tn_or_tmn(const char *sig) {
    /* T_n has sig "1" or "T<k>"; T_{m,n} has height-2 sig with exactly two leaves "(...,...)"
     * where each child is "1" or "T<k>" (no nested parentheses!). */
    if (strcmp(sig, "1") == 0) return true;
    if (sig[0] == 'T') return true;
    if (sig[0] != '(') return false;
    int depth = 0, commas = 0;
    for (const char *p = sig; *p; ++p) {
        if (*p == '(') depth++;
        else if (*p == ')') depth--;
        else if (*p == ',' && depth == 1) commas++;
        if (depth > 1) return false; /* height >= 3! */
    }
    return commas == 1;
}

int main(void) {
    static const int OEIS_A181769[8] = {0, 1, 1, 3, 7, 22, 73, 298};
    static const int EXPECTED_TOS[8] = {0, 1, 1, 2, 5, 15, 57, 250};

    FILE *fp = fopen("data/quandle_tos_census_n1_7.json", "wb");
    if (!fp) fp = fopen("../data/quandle_tos_census_n1_7.json", "wb");
    if (!fp) {
        fprintf(stderr, "[c-census] ERROR: could not open output JSON path\n");
        return 1;
    }

    fprintf(fp, "{\n  \"engine\": \"c11-exhaustive-quandle-census\",\n");
    fprintf(fp, "  \"classification\": \"exact_finite_enumeration\",\n");
    fprintf(fp, "  \"oeis_reference\": \"A181769\",\n");
    fprintf(fp, "  \"orders\": [\n");

    int failures = 0;
    for (int n = 1; n <= 7; ++n) {
        g_N = n;
        g_nfound = 0;
        g_nperms = 0;
        uint8_t cur[MAXN] = {0};
        bool used[MAXN] = {false};
        gen_perms(0, cur, used);
        search_cols(0);

        int n_tos = 0;
        char uniq_sigs[MAX_ISO][64];
        int uniq_cnt[MAX_ISO];
        int n_uniq = 0;

        for (int i = 0; i < g_nfound; ++i) {
            if (!g_found[i].in_tos) continue;
            n_tos++;
            int pos = -1;
            for (int k = 0; k < n_uniq; ++k) {
                if (strcmp(uniq_sigs[k], g_found[i].tree_sig) == 0) { pos = k; break; }
            }
            if (pos < 0) {
                memcpy(uniq_sigs[n_uniq], g_found[i].tree_sig, 64);
                uniq_cnt[n_uniq] = 1;
                n_uniq++;
            } else {
                uniq_cnt[pos]++;
            }
        }

        /* Verify Li-Nasybullov-Yan Conjecture 1 at order n:
         * count == 1  <==>  tree_sig is T_n or T_{m,n} ! */
        bool conj1_ok = true;
        int recog_trees = 0;
        for (int k = 0; k < n_uniq; ++k) {
            bool expected_recog = is_tn_or_tmn(uniq_sigs[k]);
            if (uniq_cnt[k] == 1) recog_trees++;
            if ((uniq_cnt[k] == 1) != expected_recog) {
                conj1_ok = false;
                fprintf(stderr, "[c-census] MISMATCH n=%d sig=%s cnt=%d expected=%d\n",
                        n, uniq_sigs[k], uniq_cnt[k], (int)expected_recog);
            }
        }

        bool match_oeis = (g_nfound == OEIS_A181769[n]) && (n_tos == EXPECTED_TOS[n]) && conj1_ok;
        if (!match_oeis) failures++;
        printf("[c-census] n=%d: quandles=%d (A181769=%d), tOS=%d, distinct_trees=%d, recognizable_trees=%d, conj1_exact=%s\n",
               n, g_nfound, OEIS_A181769[n], n_tos, n_uniq, recog_trees, conj1_ok ? "true" : "false");

        fprintf(fp, "    {\"n\":%d,\"quandles_total\":%d,\"oeis_a181769\":%d,\"tos_count\":%d,\"distinct_trees\":%d,\"recognizable_trees\":%d,\"conj1_holds\":%s,\"trees\":[",
                n, g_nfound, OEIS_A181769[n], n_tos, n_uniq, recog_trees, conj1_ok ? "true" : "false");
        for (int k = 0; k < n_uniq; ++k) {
            fprintf(fp, "%s{\"sig\":\"%s\",\"count\":%d,\"is_tn_or_tmn\":%s}",
                    k > 0 ? "," : "", uniq_sigs[k], uniq_cnt[k], is_tn_or_tmn(uniq_sigs[k]) ? "true" : "false");
        }
        fprintf(fp, "]}%s\n", n < 7 ? "," : "");
    }

    fprintf(fp, "  ],\n  \"all_passed\": %s\n}\n", failures == 0 ? "true" : "false");
    fclose(fp);
    printf("[c-census] Completed n=1..7 census (failures=%d)\n", failures);
    return failures == 0 ? 0 : 1;
}
