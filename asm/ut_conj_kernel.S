/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Dual-ABI (Win64 / SysV AMD64) Hand-Written x86-64 Assembly Kernels:
 *
 * 1. uint64_t ut_conj_asm(uint64_t x_pack, uint64_t y_pack);
 *    Packed 64-bit encoding of an element (d, k, u_mask, v_mask) of Q_d (d <= 16):
 *      bits  0..15 : u_mask (bits 0..k-1)
 *      bits 16..31 : v_mask (bits k+2..d-1)
 *      bits 32..39 : k      (orbit index 0..d-2)
 *      bits 40..47 : d      (matrix dimension 2..16)
 *    Computes exact rank-1 UT_d(F_2) conjugation x * y in pure integer bitwise ops!
 *
 * 2. uint64_t quandle_count_rdist_asm(const uint8_t *tbl, uint64_t n);
 *    Counts exact right self-distributive triples (x, y, z) in [0, n)^3 where
 *      tbl[tbl[x*n + y]*n + z] == tbl[tbl[x*n + z]*n + tbl[y*n + z]].
 */
    .text
    .globl ut_conj_asm
    .globl quandle_count_rdist_asm
#if !defined(_WIN32) && !defined(__APPLE__)
    .type ut_conj_asm, @function
    .type quandle_count_rdist_asm, @function
#endif

ut_conj_asm:
    /* Normalize arguments into r8 = x_pack, r9 = y_pack */
#if defined(_WIN32)
    movq    %rcx, %r8
    movq    %rdx, %r9
#else
    movq    %rdi, %r8
    movq    %rsi, %r9
#endif
    movq    %r8, %rax           /* default return = x_pack */

    /* Extract kx = (x_pack >> 32) & 0xFF, ky = (y_pack >> 32) & 0xFF */
    movq    %r8, %r10
    shrq    $32, %r10
    movzbl  %r10b, %r10d        /* r10 = kx */

    movq    %r9, %r11
    shrq    $32, %r11
    movzbl  %r11b, %r11d        /* r11 = ky */

    cmpq    %r11, %r10
    je      .Lut_done           /* kx == ky -> return x_pack unchanged! */

    /* Extract d = (x_pack >> 40) & 0xFF -> compute dmask = (1 << d) - 1 in rsi/rdi? Use rcx & rdx */
    pushq   %rbx
    movq    %r8, %rcx
    shrq    $40, %rcx
    movzbl  %cl, %ecx           /* cl = d */
    movl    $1, %ebx
    shll    %cl, %ebx
    decl    %ebx                /* ebx = dmask = (1 << d) - 1 */

    cmpq    %r11, %r10
    ja      .Lut_gt

    /* Case kx < ky:
     *   xfv = ((x_pack >> 16) & 0xFFFF) | (1 << (kx + 1))
     *   yfu = (y_pack & 0xFFFF) | (1 << ky)
     *   dot = parity(xfv & yfu)
     */
    movq    %r8, %rdx
    shrq    $16, %rdx
    andl    $0xFFFF, %edx       /* edx = x.v_mask */
    movl    %r10d, %ecx
    incl    %ecx                /* cl = kx + 1 */
    movl    $1, %eax
    shll    %cl, %eax
    orl     %eax, %edx          /* edx = xfv */

    movl    %r9d, %eax
    andl    $0xFFFF, %eax       /* eax = y.u_mask */
    movl    %r11d, %ecx         /* cl = ky */
    movl    $1, %ecx
    xchgl   %ecx, %r11d         /* save ky in ecx? simpler: use r11d directly */
    movl    %ecx, %r11d         /* restore r11d = ky */
    movl    %r11d, %ecx
    pushq   %rdx
    movl    $1, %edx
    shll    %cl, %edx
    orl     %edx, %eax          /* eax = yfu */
    popq    %rdx

    andl    %edx, %eax          /* eax = xfv & yfu */
    /* Compute parity of 16-bit eax using shifts (no POPCNT ISA requirement!) */
    movl    %eax, %edx
    shrl    $8, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $4, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $2, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $1, %edx
    xorl    %edx, %eax
    testl   $1, %eax
    movq    %r8, %rax
    jz      .Lut_pop_done

    /* dot == 1: yfv = ((y_pack >> 16) & 0xFFFF) | (1 << (ky + 1))
     * above = dmask & ~((1 << (kx + 2)) - 1)
     * new_v = (x.v_mask ^ yfv) & above
     */
    movq    %r9, %rdx
    shrq    $16, %rdx
    andl    $0xFFFF, %edx
    movl    %r11d, %ecx
    incl    %ecx
    movl    $1, %eax
    shll    %cl, %eax
    orl     %eax, %edx          /* edx = yfv */

    movl    %r10d, %ecx
    addl    $2, %ecx            /* cl = kx + 2 */
    movl    $1, %eax
    shll    %cl, %eax
    decl    %eax
    notl    %eax
    andl    %ebx, %eax          /* eax = above */

    andl    %eax, %edx          /* edx = yfv & above */
    shlq    $16, %rdx
    movq    %r8, %rax
    xorq    %rdx, %rax          /* toggle bits in v_mask slice directly! */
    jmp     .Lut_pop_done

.Lut_gt:
    /* Case kx > ky:
     *   yfv = ((y_pack >> 16) & 0xFFFF) | (1 << (ky + 1))
     *   xfu = (x_pack & 0xFFFF) | (1 << kx)
     *   dot = parity(yfv & xfu)
     */
    movq    %r9, %rdx
    shrq    $16, %rdx
    andl    $0xFFFF, %edx
    movl    %r11d, %ecx
    incl    %ecx
    movl    $1, %eax
    shll    %cl, %eax
    orl     %eax, %edx          /* edx = yfv */

    movl    %r8d, %eax
    andl    $0xFFFF, %eax
    movl    %r10d, %ecx
    pushq   %rdx
    movl    $1, %edx
    shll    %cl, %edx
    orl     %edx, %eax          /* eax = xfu */
    popq    %rdx

    andl    %edx, %eax          /* eax = yfv & xfu */
    movl    %eax, %edx
    shrl    $8, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $4, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $2, %edx
    xorl    %edx, %eax
    movl    %eax, %edx
    shrl    $1, %edx
    xorl    %edx, %eax
    testl   $1, %eax
    movq    %r8, %rax
    jz      .Lut_pop_done

    /* dot == 1: yfu = (y_pack & 0xFFFF) | (1 << ky)
     * below = (1 << kx) - 1
     * new_u = (x.u_mask ^ yfu) & below
     */
    movl    %r9d, %edx
    andl    $0xFFFF, %edx
    movl    %r11d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    orl     %eax, %edx          /* edx = yfu */

    movl    %r10d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    decl    %eax                /* eax = below */

    andl    %eax, %edx          /* edx = yfu & below */
    movq    %r8, %rax
    xorq    %rdx, %rax          /* toggle bits in u_mask slice directly! */

.Lut_pop_done:
    popq    %rbx
.Lut_done:
    ret

/* ============================================================================
 * uint64_t quandle_count_rdist_asm(const uint8_t *tbl, uint64_t n);
 * Counts triples (x, y, z) in [0, n)^3 with (x*y)*z == (x*z)*(y*z).
 * ============================================================================ */
quandle_count_rdist_asm:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
#if defined(_WIN32)
    pushq   %rdi
    pushq   %rsi
    movq    %rcx, %r12          /* r12 = tbl */
    movq    %rdx, %r13          /* r13 = n */
#else
    movq    %rdi, %r12          /* r12 = tbl */
    movq    %rsi, %r13          /* r13 = n */
#endif
    xorq    %rax, %rax          /* count = 0 */
    testq   %r13, %r13
    jz      .Lrdist_done

    xorq    %r8, %r8            /* x = 0 */
    xorq    %r14, %r14          /* rx = x * n */
.Lrx:
    xorq    %r9, %r9            /* y = 0 */
    xorq    %r15, %r15          /* ry = y * n */
.Lry:
    leaq    (%r14, %r9), %rcx
    movzbq  (%r12, %rcx), %rbp  /* xy = tbl[rx + y] */
    imulq   %r13, %rbp          /* rxy = xy * n */

    xorq    %r10, %r10          /* z = 0 */
.Lrz:
    /* lhs = tbl[rxy + z] */
    leaq    (%rbp, %r10), %rcx
    movzbq  (%r12, %rcx), %rbx

    /* xz = tbl[rx + z] */
    leaq    (%r14, %r10), %rcx
    movzbq  (%r12, %rcx), %rdx
    imulq   %r13, %rdx          /* rxz = xz * n */

    /* yz = tbl[ry + z] */
    leaq    (%r15, %r10), %rcx
    movzbq  (%r12, %rcx), %r11

    /* rhs = tbl[rxz + yz] */
    addq    %r11, %rdx
    movzbq  (%r12, %rdx), %r11

    cmpq    %r11, %rbx
    jne     .Lrz_next
    incq    %rax
.Lrz_next:
    incq    %r10
    cmpq    %r13, %r10
    jb      .Lrz

    addq    %r13, %r15
    incq    %r9
    cmpq    %r13, %r9
    jb      .Lry

    addq    %r13, %r14
    incq    %r8
    cmpq    %r13, %r8
    jb      .Lrx

.Lrdist_done:
#if defined(_WIN32)
    popq    %rsi
    popq    %rdi
#endif
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
#if !defined(_WIN32) && !defined(__APPLE__)
    .size ut_conj_asm, .-ut_conj_asm
    .size quandle_count_rdist_asm, .-quandle_count_rdist_asm
    .section .note.GNU-stack,"",@progbits
#endif
