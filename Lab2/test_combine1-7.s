	.file	"test_combine1-7.c"
# GNU C17 (GCC) version 8.5.0 20210514 (Red Hat 8.5.0-22) (x86_64-redhat-linux)
#	compiled by GNU C version 8.5.0 20210514 (Red Hat 8.5.0-22), GMP version 6.1.2, MPFR version 3.1.6-p2, MPC version 1.1.0, isl version none
# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed:  test_combine1-7.c -mtune=generic -march=x86-64 -O1
# -fverbose-asm
# options enabled:  -faggressive-loop-optimizations
# -fasynchronous-unwind-tables -fauto-inc-dec -fbranch-count-reg
# -fchkp-check-incomplete-type -fchkp-check-read -fchkp-check-write
# -fchkp-instrument-calls -fchkp-narrow-bounds -fchkp-optimize
# -fchkp-store-bounds -fchkp-use-static-bounds
# -fchkp-use-static-const-bounds -fchkp-use-wrappers
# -fcombine-stack-adjustments -fcommon -fcompare-elim -fcprop-registers
# -fdefer-pop -fdelete-null-pointer-checks -fdwarf2-cfi-asm
# -fearly-inlining -feliminate-unused-debug-types -fforward-propagate
# -ffp-int-builtin-inexact -ffunction-cse -fgcse-lm -fgnu-runtime
# -fgnu-unique -fguess-branch-probability -fident -fif-conversion
# -fif-conversion2 -finline -finline-atomics -finline-functions-called-once
# -fipa-profile -fipa-pure-const -fipa-reference -fira-hoist-pressure
# -fira-share-save-slots -fira-share-spill-slots -fivopts
# -fkeep-static-consts -fleading-underscore -flifetime-dse
# -flto-odr-type-merging -fmath-errno -fmerge-constants
# -fmerge-debug-strings -fmove-loop-invariants -fomit-frame-pointer
# -fpeephole -fplt -fprefetch-loop-arrays -freg-struct-return
# -freorder-blocks -fsched-critical-path-heuristic
# -fsched-dep-count-heuristic -fsched-group-heuristic -fsched-interblock
# -fsched-last-insn-heuristic -fsched-rank-heuristic -fsched-spec
# -fsched-spec-insn-heuristic -fsched-stalled-insns-dep -fschedule-fusion
# -fsemantic-interposition -fshow-column -fshrink-wrap
# -fshrink-wrap-separate -fsigned-zeros -fsplit-ivs-in-unroller
# -fsplit-wide-types -fssa-backprop -fssa-phiopt -fstdarg-opt
# -fstrict-volatile-bitfields -fsync-libcalls -ftoplevel-reorder
# -ftrapping-math -ftree-bit-ccp -ftree-builtin-call-dce -ftree-ccp
# -ftree-ch -ftree-coalesce-vars -ftree-copy-prop -ftree-cselim -ftree-dce
# -ftree-dominator-opts -ftree-dse -ftree-forwprop -ftree-fre
# -ftree-loop-if-convert -ftree-loop-im -ftree-loop-ivcanon
# -ftree-loop-optimize -ftree-parallelize-loops= -ftree-phiprop -ftree-pta
# -ftree-reassoc -ftree-scev-cprop -ftree-sink -ftree-slsr -ftree-sra
# -ftree-ter -funit-at-a-time -funwind-tables -fverbose-asm
# -fzero-initialized-in-bss -m128bit-long-double -m64 -m80387
# -malign-stringops -mavx256-split-unaligned-load
# -mavx256-split-unaligned-store -mfancy-math-387 -mfp-ret-in-387 -mfxsr
# -mglibc -mieee-fp -mlong-double-80 -mmmx -mno-sse4 -mpush-args -mred-zone
# -msse -msse2 -mstv -mtls-direct-seg-refs -mvzeroupper

	.text
	.globl	interval
	.type	interval, @function
interval:
.LFB22:
	.cfi_startproc
# test_combine1-7.c:83:   temp.tv_sec = end.tv_sec - start.tv_sec;
	subq	%rdi, %rdx	# start, temp$tv_sec
# test_combine1-7.c:85:   if (temp.tv_nsec < 0) {
	subq	%rsi, %rcx	# start, temp$tv_nsec
	js	.L3	#,
.L2:
# test_combine1-7.c:89:   return (((double)temp.tv_sec) + ((double)temp.tv_nsec)*1.0e-9);
	pxor	%xmm0, %xmm0	# tmp103
	cvtsi2sdq	%rcx, %xmm0	# temp$tv_nsec, tmp103
# test_combine1-7.c:89:   return (((double)temp.tv_sec) + ((double)temp.tv_nsec)*1.0e-9);
	mulsd	.LC0(%rip), %xmm0	#, tmp104
# test_combine1-7.c:89:   return (((double)temp.tv_sec) + ((double)temp.tv_nsec)*1.0e-9);
	pxor	%xmm1, %xmm1	# tmp106
	cvtsi2sdq	%rdx, %xmm1	# temp$tv_sec, tmp106
# test_combine1-7.c:89:   return (((double)temp.tv_sec) + ((double)temp.tv_nsec)*1.0e-9);
	addsd	%xmm1, %xmm0	# tmp106, tmp102
# test_combine1-7.c:90: }
	ret	
.L3:
# test_combine1-7.c:86:     temp.tv_sec = temp.tv_sec - 1;
	subq	$1, %rdx	#, temp$tv_sec
# test_combine1-7.c:87:     temp.tv_nsec = temp.tv_nsec + 1000000000;
	addq	$1000000000, %rcx	#, temp$tv_nsec
	jmp	.L2	#
	.cfi_endproc
.LFE22:
	.size	interval, .-interval
	.globl	wakeup_delay
	.type	wakeup_delay, @function
wakeup_delay:
.LFB23:
	.cfi_startproc
	pushq	%rbx	#
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$48, %rsp	#,
	.cfi_def_cfa_offset 64
# test_combine1-7.c:114:   clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	32(%rsp), %rsi	#, tmp100
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:113:   double quasi_random = 0;
	pxor	%xmm2, %xmm2	# <retval>
	movsd	%xmm2, 8(%rsp)	# <retval>, %sfp
# test_combine1-7.c:115:   j = 100;
	movl	$100, %ebx	#, j
	jmp	.L5	#
.L9:
# test_combine1-7.c:123:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	16(%rsp), %rsi	#,
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:124:     meas = interval(time_start, time_stop);
	movq	16(%rsp), %rdx	# time_stop,
	movq	24(%rsp), %rcx	# time_stop,
	movq	32(%rsp), %rdi	# time_start,
	movq	40(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:125:     j *= 2; /* Twice as much delay next time, until we've taken 1 second */
	addl	%ebx, %ebx	# j
# test_combine1-7.c:116:   while (meas < 1.0) {
	movsd	.LC3(%rip), %xmm1	#, tmp98
	comisd	%xmm0, %xmm1	# meas, tmp98
	jbe	.L13	#,
.L5:
# test_combine1-7.c:117:     for (i=1; i<j; i++) {
	movl	$1, %eax	#, i
# test_combine1-7.c:121:       quasi_random = quasi_random*quasi_random - 1.923432;
	movsd	.LC2(%rip), %xmm1	#, tmp93
# test_combine1-7.c:117:     for (i=1; i<j; i++) {
	cmpl	$1, %ebx	#, j
	jle	.L9	#,
.L6:
# test_combine1-7.c:121:       quasi_random = quasi_random*quasi_random - 1.923432;
	movsd	8(%rsp), %xmm0	# %sfp, <retval>
	mulsd	%xmm0, %xmm0	# <retval>, <retval>
# test_combine1-7.c:121:       quasi_random = quasi_random*quasi_random - 1.923432;
	subsd	%xmm1, %xmm0	# tmp93, _1
	movsd	%xmm0, 8(%rsp)	# _1, %sfp
# test_combine1-7.c:117:     for (i=1; i<j; i++) {
	addl	$1, %eax	#, i
# test_combine1-7.c:117:     for (i=1; i<j; i++) {
	cmpl	%ebx, %eax	# j, i
	jne	.L6	#,
	jmp	.L9	#
.L13:
# test_combine1-7.c:128: }
	movsd	8(%rsp), %xmm0	# %sfp,
	addq	$48, %rsp	#,
	.cfi_def_cfa_offset 16
	popq	%rbx	#
	.cfi_def_cfa_offset 8
	ret	
	.cfi_endproc
.LFE23:
	.size	wakeup_delay, .-wakeup_delay
	.globl	new_array
	.type	new_array, @function
new_array:
.LFB25:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx	#
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp	#,
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbp	# len, len
# test_combine1-7.c:410:   array_ptr result = (array_ptr) malloc(sizeof(array_rec));
	movl	$16, %edi	#,
	call	malloc	#
	movq	%rax, %rbx	#, <retval>
# test_combine1-7.c:411:   if (!result) return NULL;  /* Couldn't allocate storage */
	testq	%rax, %rax	# <retval>
	je	.L15	#,
# test_combine1-7.c:412:   result->len = len;
	movq	%rbp, (%rax)	# len, result_6->len
# test_combine1-7.c:415:   if (len > 0) {
	testq	%rbp, %rbp	# len
	jg	.L20	#,
# test_combine1-7.c:423:   else result->data = NULL;
	movq	$0, 8(%rax)	#, result_6->data
.L15:
# test_combine1-7.c:426: }
	movq	%rbx, %rax	# <retval>,
	addq	$8, %rsp	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx	#
	.cfi_def_cfa_offset 16
	popq	%rbp	#
	.cfi_def_cfa_offset 8
	ret	
.L20:
	.cfi_restore_state
# test_combine1-7.c:416:     data_t *data = (data_t *) calloc(len, sizeof(data_t));
	movl	$8, %esi	#,
	movq	%rbp, %rdi	# len,
	call	calloc	#
	movq	%rax, %rbp	#, data
# test_combine1-7.c:417:     if (!data) {
	testq	%rax, %rax	# data
	je	.L21	#,
# test_combine1-7.c:421:     result->data = data;
	movq	%rax, 8(%rbx)	# data, result_6->data
	jmp	.L15	#
.L21:
# test_combine1-7.c:418:       free((void *) result);
	movq	%rbx, %rdi	# <retval>,
	call	free	#
# test_combine1-7.c:419:       return NULL;  /* Couldn't allocate storage */
	movq	%rbp, %rbx	# data, <retval>
	jmp	.L15	#
	.cfi_endproc
.LFE25:
	.size	new_array, .-new_array
	.globl	get_array_element
	.type	get_array_element, @function
get_array_element:
.LFB26:
	.cfi_startproc
# test_combine1-7.c:434:     return 0;
	movl	$0, %eax	#, <retval>
# test_combine1-7.c:433:   if (index < 0 || index >= v->len) {
	testq	%rsi, %rsi	# index
	js	.L22	#,
# test_combine1-7.c:433:   if (index < 0 || index >= v->len) {
	cmpq	%rsi, (%rdi)	# index, v_11(D)->len
	jle	.L22	#,
# test_combine1-7.c:436:   *dest = v->data[index];
	movq	8(%rdi), %rax	# v_11(D)->data, v_11(D)->data
	movsd	(%rax,%rsi,8), %xmm0	# *_5, _6
# test_combine1-7.c:436:   *dest = v->data[index];
	movsd	%xmm0, (%rdx)	# _6, *dest_12(D)
# test_combine1-7.c:437:   return 1;
	movl	$1, %eax	#, <retval>
.L22:
# test_combine1-7.c:438: }
	ret	
	.cfi_endproc
.LFE26:
	.size	get_array_element, .-get_array_element
	.globl	get_array_length
	.type	get_array_length, @function
get_array_length:
.LFB27:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rax	# v_2(D)->len, v_2(D)->len
# test_combine1-7.c:444: }
	ret	
	.cfi_endproc
.LFE27:
	.size	get_array_length, .-get_array_length
	.globl	set_array_length
	.type	set_array_length, @function
set_array_length:
.LFB28:
	.cfi_startproc
# test_combine1-7.c:449:   v->len = index;
	movq	%rsi, (%rdi)	# index, v_2(D)->len
# test_combine1-7.c:451: }
	movl	$1, %eax	#,
	ret	
	.cfi_endproc
.LFE28:
	.size	set_array_length, .-set_array_length
	.globl	init_array
	.type	init_array, @function
init_array:
.LFB29:
	.cfi_startproc
# test_combine1-7.c:465:   else return 0;
	movl	$0, %eax	#, <retval>
# test_combine1-7.c:458:   if (len > 0) {
	testq	%rsi, %rsi	# len
	jle	.L28	#,
# test_combine1-7.c:459:     v->len = len;
	movq	%rsi, (%rdi)	# len, v_13(D)->len
	movl	$0, %edx	#, ivtmp.86
# test_combine1-7.c:460:     for (i = 0; i < len; i++) {
	movl	$0, %eax	#, i
.L30:
# test_combine1-7.c:461:       v->data[i] = (data_t)(i+1);
	addq	$1, %rax	#, i
# test_combine1-7.c:461:       v->data[i] = (data_t)(i+1);
	movq	8(%rdi), %rcx	# v_13(D)->data, v_13(D)->data
# test_combine1-7.c:461:       v->data[i] = (data_t)(i+1);
	pxor	%xmm0, %xmm0	# tmp96
	cvtsi2sdq	%rax, %xmm0	# i, tmp96
	movsd	%xmm0, (%rcx,%rdx)	# tmp96, *_5
	addq	$8, %rdx	#, ivtmp.86
# test_combine1-7.c:460:     for (i = 0; i < len; i++) {
	cmpq	%rsi, %rax	# len, i
	jne	.L30	#,
# test_combine1-7.c:463:     return 1;
	movl	$1, %eax	#, <retval>
.L28:
# test_combine1-7.c:466: }
	ret	
	.cfi_endproc
.LFE29:
	.size	init_array, .-init_array
	.globl	get_array_start
	.type	get_array_start, @function
get_array_start:
.LFB30:
	.cfi_startproc
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rax	# v_2(D)->data, v_2(D)->data
# test_combine1-7.c:471: }
	ret	
	.cfi_endproc
.LFE30:
	.size	get_array_start, .-get_array_start
	.globl	combine1
	.type	combine1, @function
combine1:
.LFB31:
	.cfi_startproc
# test_combine1-7.c:481:   *dest = IDENT;
	movq	.LC3(%rip), %rax	#, tmp101
	movq	%rax, (%rsi)	# tmp101, *dest_8(D)
# test_combine1-7.c:482:   for (i = 0; i < get_array_length(v); i++) {
	cmpq	$0, (%rdi)	#, v_10(D)->len
	jle	.L39	#,
# test_combine1-7.c:477: {
	pushq	%r12	#
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp	#
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx	#
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$16, %rsp	#,
	.cfi_def_cfa_offset 48
	movq	%rsi, %r12	# dest, dest
	movq	%rdi, %rbp	# v, v
# test_combine1-7.c:482:   for (i = 0; i < get_array_length(v); i++) {
	movl	$0, %ebx	#, i
.L36:
# test_combine1-7.c:484:     get_array_element(v, i, &val);
	leaq	8(%rsp), %rdx	#, tmp102
	movq	%rbx, %rsi	# i,
	movq	%rbp, %rdi	# v,
	call	get_array_element	#
# test_combine1-7.c:485:     *dest = *dest OP val;
	movsd	(%r12), %xmm0	# *dest_8(D), *dest_8(D)
	addsd	8(%rsp), %xmm0	# val, tmp97
# test_combine1-7.c:485:     *dest = *dest OP val;
	movsd	%xmm0, (%r12)	# tmp97, *dest_8(D)
# test_combine1-7.c:482:   for (i = 0; i < get_array_length(v); i++) {
	addq	$1, %rbx	#, i
# test_combine1-7.c:482:   for (i = 0; i < get_array_length(v); i++) {
	cmpq	0(%rbp), %rbx	# v_10(D)->len, i
	jl	.L36	#,
# test_combine1-7.c:487: }
	addq	$16, %rsp	#,
	.cfi_def_cfa_offset 32
	popq	%rbx	#
	.cfi_def_cfa_offset 24
	popq	%rbp	#
	.cfi_def_cfa_offset 16
	popq	%r12	#
	.cfi_def_cfa_offset 8
	ret	
.L39:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	ret	
	.cfi_endproc
.LFE31:
	.size	combine1, .-combine1
	.globl	combine2
	.type	combine2, @function
combine2:
.LFB32:
	.cfi_startproc
	pushq	%r13	#
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12	#
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp	#
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx	#
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$16, %rsp	#,
	.cfi_def_cfa_offset 56
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r13	# v_7(D)->len, _15
# test_combine1-7.c:497:   *dest = IDENT;
	movq	.LC3(%rip), %rax	#, tmp100
	movq	%rax, (%rsi)	# tmp100, *dest_9(D)
# test_combine1-7.c:498:   for (i = 0; i < length; i++) {
	testq	%r13, %r13	# _15
	jle	.L42	#,
	movq	%rsi, %rbp	# dest, dest
	movq	%rdi, %r12	# v, v
# test_combine1-7.c:498:   for (i = 0; i < length; i++) {
	movl	$0, %ebx	#, i
.L44:
# test_combine1-7.c:500:     get_array_element(v, i, &val);
	leaq	8(%rsp), %rdx	#, tmp101
	movq	%rbx, %rsi	# i,
	movq	%r12, %rdi	# v,
	call	get_array_element	#
# test_combine1-7.c:501:     *dest = *dest OP val;
	movsd	0(%rbp), %xmm0	# *dest_9(D), *dest_9(D)
	addsd	8(%rsp), %xmm0	# val, tmp96
# test_combine1-7.c:501:     *dest = *dest OP val;
	movsd	%xmm0, 0(%rbp)	# tmp96, *dest_9(D)
# test_combine1-7.c:498:   for (i = 0; i < length; i++) {
	addq	$1, %rbx	#, i
# test_combine1-7.c:498:   for (i = 0; i < length; i++) {
	cmpq	%r13, %rbx	# _15, i
	jne	.L44	#,
.L42:
# test_combine1-7.c:503: }
	addq	$16, %rsp	#,
	.cfi_def_cfa_offset 40
	popq	%rbx	#
	.cfi_def_cfa_offset 32
	popq	%rbp	#
	.cfi_def_cfa_offset 24
	popq	%r12	#
	.cfi_def_cfa_offset 16
	popq	%r13	#
	.cfi_def_cfa_offset 8
	ret	
	.cfi_endproc
.LFE32:
	.size	combine2, .-combine2
	.globl	combine3
	.type	combine3, @function
combine3:
.LFB33:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rdx	# v_10(D)->len, _18
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rcx	# v_10(D)->data, _17
# test_combine1-7.c:513:   *dest = IDENT;
	movq	.LC3(%rip), %rax	#, tmp103
	movq	%rax, (%rsi)	# tmp103, *dest_13(D)
# test_combine1-7.c:514:   for (i = 0; i < length; i++) {
	testq	%rdx, %rdx	# _18
	jle	.L47	#,
	movq	%rcx, %rax	# _17, ivtmp.96
	leaq	(%rcx,%rdx,8), %rdx	#, _25
.L49:
# test_combine1-7.c:515:     *dest = *dest OP data[i];
	movsd	(%rsi), %xmm0	# *dest_13(D), *dest_13(D)
	addsd	(%rax), %xmm0	# MEM[base: _19, offset: 0B], tmp101
# test_combine1-7.c:515:     *dest = *dest OP data[i];
	movsd	%xmm0, (%rsi)	# tmp101, *dest_13(D)
	addq	$8, %rax	#, ivtmp.96
# test_combine1-7.c:514:   for (i = 0; i < length; i++) {
	cmpq	%rdx, %rax	# _25, ivtmp.96
	jne	.L49	#,
.L47:
# test_combine1-7.c:517: }
	ret	
	.cfi_endproc
.LFE33:
	.size	combine3, .-combine3
	.globl	combine4
	.type	combine4, @function
combine4:
.LFB34:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rdx	# v_8(D)->len, _16
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rcx	# v_8(D)->data, _15
# test_combine1-7.c:528:   for (i = 0; i < length; i++) {
	testq	%rdx, %rdx	# _16
	jle	.L54	#,
	movq	%rcx, %rax	# _15, ivtmp.100
	leaq	(%rcx,%rdx,8), %rdx	#, _24
# test_combine1-7.c:526:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
.L53:
# test_combine1-7.c:529:     acc = acc OP data[i];
	addsd	(%rax), %xmm0	# MEM[base: _20, offset: 0B], acc
	addq	$8, %rax	#, ivtmp.100
# test_combine1-7.c:528:   for (i = 0; i < length; i++) {
	cmpq	%rdx, %rax	# _24, ivtmp.100
	jne	.L53	#,
.L52:
# test_combine1-7.c:531:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_13(D)
# test_combine1-7.c:532: }
	ret	
.L54:
# test_combine1-7.c:526:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
	jmp	.L52	#
	.cfi_endproc
.LFE34:
	.size	combine4, .-combine4
	.globl	combine5
	.type	combine5, @function
combine5:
.LFB35:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rcx	# v_19(D)->len, _30
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %r8	# v_19(D)->data, _29
# test_combine1-7.c:545:   for (i = 0; i < limit; i+=2) {
	cmpq	$1, %rcx	#, _30
	jle	.L61	#,
	movq	%r8, %rax	# _29, ivtmp.110
	leaq	-2(%rcx), %rdi	#, tmp108
	shrq	%rdi	# _47
	movq	%rdi, %rdx	# _47, tmp110
	salq	$4, %rdx	#, tmp110
	leaq	16(%r8,%rdx), %rdx	#, _51
# test_combine1-7.c:542:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
.L58:
# test_combine1-7.c:546:     acc = (acc OP data[i]) OP data[i+1];
	addsd	(%rax), %xmm0	# MEM[base: _44, offset: 0B], _5
# test_combine1-7.c:546:     acc = (acc OP data[i]) OP data[i+1];
	addsd	8(%rax), %xmm0	# MEM[base: _44, offset: 8B], acc
	addq	$16, %rax	#, ivtmp.110
# test_combine1-7.c:545:   for (i = 0; i < limit; i+=2) {
	cmpq	%rdx, %rax	# _51, ivtmp.110
	jne	.L58	#,
	leaq	2(%rdi,%rdi), %rax	#, i
.L57:
# test_combine1-7.c:550:   for (; i < length; i++) {
	cmpq	%rax, %rcx	# i, _30
	jle	.L59	#,
.L60:
# test_combine1-7.c:551:     acc = acc OP data[i];
	addsd	(%r8,%rax,8), %xmm0	# MEM[base: _29, index: _40, step: 8, offset: 0B], acc
# test_combine1-7.c:550:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:550:   for (; i < length; i++) {
	cmpq	%rcx, %rax	# _30, i
	jne	.L60	#,
.L59:
# test_combine1-7.c:553:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_27(D)
# test_combine1-7.c:554: }
	ret	
.L61:
# test_combine1-7.c:542:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:545:   for (i = 0; i < limit; i+=2) {
	movl	$0, %eax	#, i
	jmp	.L57	#
	.cfi_endproc
.LFE35:
	.size	combine5, .-combine5
	.globl	combine5_unroll3
	.type	combine5_unroll3, @function
combine5_unroll3:
.LFB36:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_24(D)->len, _35
# test_combine1-7.c:559:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdx	# v_24(D)->data, _34
# test_combine1-7.c:564:   for (i = 0; i < limit; i+=3) {
	testq	%rcx, %rcx	# limit
	jle	.L69	#,
# test_combine1-7.c:561:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:564:   for (i = 0; i < limit; i+=3) {
	movl	$0, %eax	#, i
.L66:
# test_combine1-7.c:565:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2];
	addsd	(%rdx,%rax,8), %xmm0	# MEM[base: _34, index: _21, step: 8, offset: 0B], tmp102
# test_combine1-7.c:565:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2];
	addsd	8(%rdx,%rax,8), %xmm0	# MEM[base: _34, index: _21, step: 8, offset: 8B], _10
# test_combine1-7.c:565:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2];
	addsd	16(%rdx,%rax,8), %xmm0	# MEM[base: _34, index: _21, step: 8, offset: 16B], acc
# test_combine1-7.c:564:   for (i = 0; i < limit; i+=3) {
	addq	$3, %rax	#, i
# test_combine1-7.c:564:   for (i = 0; i < limit; i+=3) {
	cmpq	%rax, %rcx	# i, limit
	jg	.L66	#,
.L65:
# test_combine1-7.c:569:   for (; i < length; i++) {
	cmpq	%rax, %r8	# i, _35
	jle	.L67	#,
.L68:
# test_combine1-7.c:570:     acc = acc OP data[i];
	addsd	(%rdx,%rax,8), %xmm0	# MEM[base: _34, index: _20, step: 8, offset: 0B], acc
# test_combine1-7.c:569:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:569:   for (; i < length; i++) {
	cmpq	%r8, %rax	# _35, i
	jne	.L68	#,
.L67:
# test_combine1-7.c:572:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_32(D)
# test_combine1-7.c:573: }
	ret	
.L69:
# test_combine1-7.c:561:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:564:   for (i = 0; i < limit; i+=3) {
	movl	$0, %eax	#, i
	jmp	.L65	#
	.cfi_endproc
.LFE36:
	.size	combine5_unroll3, .-combine5_unroll3
	.globl	combine5_unroll4
	.type	combine5_unroll4, @function
combine5_unroll4:
.LFB37:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rcx	# v_29(D)->len, _40
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %r8	# v_29(D)->data, _39
# test_combine1-7.c:583:   for (i = 0; i < limit; i+=4) {
	cmpq	$1, %rcx	#, _40
	jle	.L77	#,
	movq	%r8, %rax	# _39, ivtmp.132
	leaq	-2(%rcx), %rdi	#, tmp112
	shrq	$2, %rdi	#, _60
	movq	%rdi, %rdx	# _60, tmp114
	salq	$5, %rdx	#, tmp114
	leaq	32(%r8,%rdx), %rdx	#, _64
# test_combine1-7.c:580:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
.L74:
# test_combine1-7.c:584:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3];
	addsd	(%rax), %xmm0	# MEM[base: _54, offset: 0B], tmp115
# test_combine1-7.c:584:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3];
	addsd	8(%rax), %xmm0	# MEM[base: _54, offset: 8B], tmp116
# test_combine1-7.c:584:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3];
	addsd	16(%rax), %xmm0	# MEM[base: _54, offset: 16B], _15
# test_combine1-7.c:584:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3];
	addsd	24(%rax), %xmm0	# MEM[base: _54, offset: 24B], acc
	addq	$32, %rax	#, ivtmp.132
# test_combine1-7.c:583:   for (i = 0; i < limit; i+=4) {
	cmpq	%rdx, %rax	# _64, ivtmp.132
	jne	.L74	#,
	leaq	4(,%rdi,4), %rax	#, i
.L73:
# test_combine1-7.c:588:   for (; i < length; i++) {
	cmpq	%rax, %rcx	# i, _40
	jle	.L75	#,
.L76:
# test_combine1-7.c:589:     acc = acc OP data[i];
	addsd	(%r8,%rax,8), %xmm0	# MEM[base: _39, index: _50, step: 8, offset: 0B], acc
# test_combine1-7.c:588:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:588:   for (; i < length; i++) {
	cmpq	%rcx, %rax	# _40, i
	jne	.L76	#,
.L75:
# test_combine1-7.c:591:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_37(D)
# test_combine1-7.c:592: }
	ret	
.L77:
# test_combine1-7.c:580:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:583:   for (i = 0; i < limit; i+=4) {
	movl	$0, %eax	#, i
	jmp	.L73	#
	.cfi_endproc
.LFE37:
	.size	combine5_unroll4, .-combine5_unroll4
	.globl	combine5_unroll5
	.type	combine5_unroll5, @function
combine5_unroll5:
.LFB38:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_34(D)->len, _45
# test_combine1-7.c:597:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdx	# v_34(D)->data, _44
# test_combine1-7.c:602:   for (i = 0; i < limit; i+=5) {
	testq	%rcx, %rcx	# limit
	jle	.L85	#,
# test_combine1-7.c:599:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:602:   for (i = 0; i < limit; i+=5) {
	movl	$0, %eax	#, i
.L82:
# test_combine1-7.c:603:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4];
	addsd	(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _31, step: 8, offset: 0B], tmp106
# test_combine1-7.c:603:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4];
	addsd	8(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _31, step: 8, offset: 8B], tmp107
# test_combine1-7.c:603:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4];
	addsd	16(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _31, step: 8, offset: 16B], tmp108
# test_combine1-7.c:603:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4];
	addsd	24(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _31, step: 8, offset: 24B], _20
# test_combine1-7.c:603:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4];
	addsd	32(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _31, step: 8, offset: 32B], acc
# test_combine1-7.c:602:   for (i = 0; i < limit; i+=5) {
	addq	$5, %rax	#, i
# test_combine1-7.c:602:   for (i = 0; i < limit; i+=5) {
	cmpq	%rax, %rcx	# i, limit
	jg	.L82	#,
.L81:
# test_combine1-7.c:607:   for (; i < length; i++) {
	cmpq	%rax, %r8	# i, _45
	jle	.L83	#,
.L84:
# test_combine1-7.c:608:     acc = acc OP data[i];
	addsd	(%rdx,%rax,8), %xmm0	# MEM[base: _44, index: _30, step: 8, offset: 0B], acc
# test_combine1-7.c:607:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:607:   for (; i < length; i++) {
	cmpq	%r8, %rax	# _45, i
	jne	.L84	#,
.L83:
# test_combine1-7.c:610:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_42(D)
# test_combine1-7.c:611: }
	ret	
.L85:
# test_combine1-7.c:599:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:602:   for (i = 0; i < limit; i+=5) {
	movl	$0, %eax	#, i
	jmp	.L81	#
	.cfi_endproc
.LFE38:
	.size	combine5_unroll5, .-combine5_unroll5
	.globl	combine5_unroll6
	.type	combine5_unroll6, @function
combine5_unroll6:
.LFB39:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_39(D)->len, _50
# test_combine1-7.c:616:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdi	# v_39(D)->data, _49
# test_combine1-7.c:621:   for (i = 0; i < limit; i+=6) {
	testq	%rcx, %rcx	# limit
	jle	.L93	#,
	movq	%rdi, %rax	# _49, ivtmp.152
# test_combine1-7.c:618:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:621:   for (i = 0; i < limit; i+=6) {
	movl	$0, %edx	#, i
.L90:
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	(%rax), %xmm0	# MEM[base: _52, offset: 0B], tmp109
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	8(%rax), %xmm0	# MEM[base: _52, offset: 8B], tmp110
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	16(%rax), %xmm0	# MEM[base: _52, offset: 16B], tmp111
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	24(%rax), %xmm0	# MEM[base: _52, offset: 24B], tmp112
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	32(%rax), %xmm0	# MEM[base: _52, offset: 32B], _25
# test_combine1-7.c:622:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5];
	addsd	40(%rax), %xmm0	# MEM[base: _52, offset: 40B], acc
# test_combine1-7.c:621:   for (i = 0; i < limit; i+=6) {
	addq	$6, %rdx	#, i
	addq	$48, %rax	#, ivtmp.152
# test_combine1-7.c:621:   for (i = 0; i < limit; i+=6) {
	cmpq	%rdx, %rcx	# i, limit
	jg	.L90	#,
.L89:
# test_combine1-7.c:626:   for (; i < length; i++) {
	cmpq	%rdx, %r8	# i, _50
	jle	.L91	#,
.L92:
# test_combine1-7.c:627:     acc = acc OP data[i];
	addsd	(%rdi,%rdx,8), %xmm0	# MEM[base: _49, index: _35, step: 8, offset: 0B], acc
# test_combine1-7.c:626:   for (; i < length; i++) {
	addq	$1, %rdx	#, i
# test_combine1-7.c:626:   for (; i < length; i++) {
	cmpq	%r8, %rdx	# _50, i
	jne	.L92	#,
.L91:
# test_combine1-7.c:629:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_47(D)
# test_combine1-7.c:630: }
	ret	
.L93:
# test_combine1-7.c:618:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:621:   for (i = 0; i < limit; i+=6) {
	movl	$0, %edx	#, i
	jmp	.L89	#
	.cfi_endproc
.LFE39:
	.size	combine5_unroll6, .-combine5_unroll6
	.globl	combine5_unroll7
	.type	combine5_unroll7, @function
combine5_unroll7:
.LFB40:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_44(D)->len, _55
# test_combine1-7.c:635:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdi	# v_44(D)->data, _54
# test_combine1-7.c:640:   for (i = 0; i < limit; i+=7) {
	testq	%rcx, %rcx	# limit
	jle	.L101	#,
	movq	%rdi, %rax	# _54, ivtmp.162
# test_combine1-7.c:637:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:640:   for (i = 0; i < limit; i+=7) {
	movl	$0, %edx	#, i
.L98:
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	(%rax), %xmm0	# MEM[base: _57, offset: 0B], tmp111
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	8(%rax), %xmm0	# MEM[base: _57, offset: 8B], tmp112
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	16(%rax), %xmm0	# MEM[base: _57, offset: 16B], tmp113
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	24(%rax), %xmm0	# MEM[base: _57, offset: 24B], tmp114
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	32(%rax), %xmm0	# MEM[base: _57, offset: 32B], tmp115
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	40(%rax), %xmm0	# MEM[base: _57, offset: 40B], _30
# test_combine1-7.c:641:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6];
	addsd	48(%rax), %xmm0	# MEM[base: _57, offset: 48B], acc
# test_combine1-7.c:640:   for (i = 0; i < limit; i+=7) {
	addq	$7, %rdx	#, i
	addq	$56, %rax	#, ivtmp.162
# test_combine1-7.c:640:   for (i = 0; i < limit; i+=7) {
	cmpq	%rdx, %rcx	# i, limit
	jg	.L98	#,
.L97:
# test_combine1-7.c:645:   for (; i < length; i++) {
	cmpq	%rdx, %r8	# i, _55
	jle	.L99	#,
.L100:
# test_combine1-7.c:646:     acc = acc OP data[i];
	addsd	(%rdi,%rdx,8), %xmm0	# MEM[base: _54, index: _40, step: 8, offset: 0B], acc
# test_combine1-7.c:645:   for (; i < length; i++) {
	addq	$1, %rdx	#, i
# test_combine1-7.c:645:   for (; i < length; i++) {
	cmpq	%r8, %rdx	# _55, i
	jne	.L100	#,
.L99:
# test_combine1-7.c:648:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_52(D)
# test_combine1-7.c:649: }
	ret	
.L101:
# test_combine1-7.c:637:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:640:   for (i = 0; i < limit; i+=7) {
	movl	$0, %edx	#, i
	jmp	.L97	#
	.cfi_endproc
.LFE40:
	.size	combine5_unroll7, .-combine5_unroll7
	.globl	combine5_unroll8
	.type	combine5_unroll8, @function
combine5_unroll8:
.LFB41:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rcx	# v_49(D)->len, _60
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %r8	# v_49(D)->data, _59
# test_combine1-7.c:659:   for (i = 0; i < limit; i+=8) {
	cmpq	$1, %rcx	#, _60
	jle	.L109	#,
	movq	%r8, %rax	# _59, ivtmp.172
	leaq	-2(%rcx), %rdi	#, tmp120
	shrq	$3, %rdi	#, _84
	movq	%rdi, %rdx	# _84, tmp122
	salq	$6, %rdx	#, tmp122
	leaq	64(%r8,%rdx), %rdx	#, _88
# test_combine1-7.c:656:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
.L106:
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	(%rax), %xmm0	# MEM[base: _74, offset: 0B], tmp123
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	8(%rax), %xmm0	# MEM[base: _74, offset: 8B], tmp124
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	16(%rax), %xmm0	# MEM[base: _74, offset: 16B], tmp125
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	24(%rax), %xmm0	# MEM[base: _74, offset: 24B], tmp126
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	32(%rax), %xmm0	# MEM[base: _74, offset: 32B], tmp127
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	40(%rax), %xmm0	# MEM[base: _74, offset: 40B], tmp128
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	48(%rax), %xmm0	# MEM[base: _74, offset: 48B], _35
# test_combine1-7.c:660:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7];
	addsd	56(%rax), %xmm0	# MEM[base: _74, offset: 56B], acc
	addq	$64, %rax	#, ivtmp.172
# test_combine1-7.c:659:   for (i = 0; i < limit; i+=8) {
	cmpq	%rdx, %rax	# _88, ivtmp.172
	jne	.L106	#,
	leaq	8(,%rdi,8), %rax	#, i
.L105:
# test_combine1-7.c:664:   for (; i < length; i++) {
	cmpq	%rax, %rcx	# i, _60
	jle	.L107	#,
.L108:
# test_combine1-7.c:665:     acc = acc OP data[i];
	addsd	(%r8,%rax,8), %xmm0	# MEM[base: _59, index: _70, step: 8, offset: 0B], acc
# test_combine1-7.c:664:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:664:   for (; i < length; i++) {
	cmpq	%rcx, %rax	# _60, i
	jne	.L108	#,
.L107:
# test_combine1-7.c:667:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_57(D)
# test_combine1-7.c:668: }
	ret	
.L109:
# test_combine1-7.c:656:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:659:   for (i = 0; i < limit; i+=8) {
	movl	$0, %eax	#, i
	jmp	.L105	#
	.cfi_endproc
.LFE41:
	.size	combine5_unroll8, .-combine5_unroll8
	.globl	combine5_unroll9
	.type	combine5_unroll9, @function
combine5_unroll9:
.LFB42:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_54(D)->len, _65
# test_combine1-7.c:673:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdi	# v_54(D)->data, _64
# test_combine1-7.c:678:   for (i = 0; i < limit; i+=9) {
	testq	%rcx, %rcx	# limit
	jle	.L117	#,
	movq	%rdi, %rax	# _64, ivtmp.182
# test_combine1-7.c:675:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:678:   for (i = 0; i < limit; i+=9) {
	movl	$0, %edx	#, i
.L114:
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	(%rax), %xmm0	# MEM[base: _67, offset: 0B], tmp115
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	8(%rax), %xmm0	# MEM[base: _67, offset: 8B], tmp116
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	16(%rax), %xmm0	# MEM[base: _67, offset: 16B], tmp117
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	24(%rax), %xmm0	# MEM[base: _67, offset: 24B], tmp118
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	32(%rax), %xmm0	# MEM[base: _67, offset: 32B], tmp119
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	40(%rax), %xmm0	# MEM[base: _67, offset: 40B], tmp120
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	48(%rax), %xmm0	# MEM[base: _67, offset: 48B], tmp121
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	56(%rax), %xmm0	# MEM[base: _67, offset: 56B], _40
# test_combine1-7.c:679:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8];
	addsd	64(%rax), %xmm0	# MEM[base: _67, offset: 64B], acc
# test_combine1-7.c:678:   for (i = 0; i < limit; i+=9) {
	addq	$9, %rdx	#, i
	addq	$72, %rax	#, ivtmp.182
# test_combine1-7.c:678:   for (i = 0; i < limit; i+=9) {
	cmpq	%rdx, %rcx	# i, limit
	jg	.L114	#,
.L113:
# test_combine1-7.c:683:   for (; i < length; i++) {
	cmpq	%rdx, %r8	# i, _65
	jle	.L115	#,
.L116:
# test_combine1-7.c:684:     acc = acc OP data[i];
	addsd	(%rdi,%rdx,8), %xmm0	# MEM[base: _64, index: _50, step: 8, offset: 0B], acc
# test_combine1-7.c:683:   for (; i < length; i++) {
	addq	$1, %rdx	#, i
# test_combine1-7.c:683:   for (; i < length; i++) {
	cmpq	%r8, %rdx	# _65, i
	jne	.L116	#,
.L115:
# test_combine1-7.c:686:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_62(D)
# test_combine1-7.c:687: }
	ret	
.L117:
# test_combine1-7.c:675:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:678:   for (i = 0; i < limit; i+=9) {
	movl	$0, %edx	#, i
	jmp	.L113	#
	.cfi_endproc
.LFE42:
	.size	combine5_unroll9, .-combine5_unroll9
	.globl	combine5_unroll10
	.type	combine5_unroll10, @function
combine5_unroll10:
.LFB43:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %r8	# v_59(D)->len, _70
# test_combine1-7.c:692:   long int limit = length - 1;
	leaq	-1(%r8), %rcx	#, limit
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %rdi	# v_59(D)->data, _69
# test_combine1-7.c:697:   for (i = 0; i < limit; i+=10) {
	testq	%rcx, %rcx	# limit
	jle	.L125	#,
	movq	%rdi, %rax	# _69, ivtmp.192
# test_combine1-7.c:694:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:697:   for (i = 0; i < limit; i+=10) {
	movl	$0, %edx	#, i
.L122:
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	(%rax), %xmm0	# MEM[base: _72, offset: 0B], tmp117
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	8(%rax), %xmm0	# MEM[base: _72, offset: 8B], tmp118
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	16(%rax), %xmm0	# MEM[base: _72, offset: 16B], tmp119
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	24(%rax), %xmm0	# MEM[base: _72, offset: 24B], tmp120
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	32(%rax), %xmm0	# MEM[base: _72, offset: 32B], tmp121
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	40(%rax), %xmm0	# MEM[base: _72, offset: 40B], tmp122
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	48(%rax), %xmm0	# MEM[base: _72, offset: 48B], tmp123
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	56(%rax), %xmm0	# MEM[base: _72, offset: 56B], tmp124
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	64(%rax), %xmm0	# MEM[base: _72, offset: 64B], _45
# test_combine1-7.c:698:     acc = (acc OP data[i]) OP data[i+1] OP data[i+2] OP data[i+3] OP data[i+4] OP data[i+5] OP data[i+6] OP data[i+7] OP data[i+8] OP data[i+9];
	addsd	72(%rax), %xmm0	# MEM[base: _72, offset: 72B], acc
# test_combine1-7.c:697:   for (i = 0; i < limit; i+=10) {
	addq	$10, %rdx	#, i
	addq	$80, %rax	#, ivtmp.192
# test_combine1-7.c:697:   for (i = 0; i < limit; i+=10) {
	cmpq	%rdx, %rcx	# i, limit
	jg	.L122	#,
.L121:
# test_combine1-7.c:702:   for (; i < length; i++) {
	cmpq	%rdx, %r8	# i, _70
	jle	.L123	#,
.L124:
# test_combine1-7.c:703:     acc = acc OP data[i];
	addsd	(%rdi,%rdx,8), %xmm0	# MEM[base: _69, index: _55, step: 8, offset: 0B], acc
# test_combine1-7.c:702:   for (; i < length; i++) {
	addq	$1, %rdx	#, i
# test_combine1-7.c:702:   for (; i < length; i++) {
	cmpq	%r8, %rdx	# _70, i
	jne	.L124	#,
.L123:
# test_combine1-7.c:705:   *dest = acc;
	movsd	%xmm0, (%rsi)	# acc, *dest_67(D)
# test_combine1-7.c:706: }
	ret	
.L125:
# test_combine1-7.c:694:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm0	#, acc
# test_combine1-7.c:697:   for (i = 0; i < limit; i+=10) {
	movl	$0, %edx	#, i
	jmp	.L121	#
	.cfi_endproc
.LFE43:
	.size	combine5_unroll10, .-combine5_unroll10
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"Vector reduction (combine) examples"
	.align 8
.LC5:
	.string	"Testing %d variants of combine(),\n"
	.align 8
.LC6:
	.string	"  on arrays of %d sizes from %d to %ld\n"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC7:
	.string	"testing option %d\n"
	.section	.rodata.str1.8
	.align 8
.LC8:
	.string	"size, unroll_1, unroll_2, unroll_3, unroll_4, unroll_5, unroll_6, unroll_7, unroll_8, unroll_9, unroll_10"
	.section	.rodata.str1.1
.LC9:
	.string	"%d,  "
.LC10:
	.string	", "
.LC12:
	.string	"%ld"
.LC13:
	.string	"Sum of all results: %g\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB24:
	.cfi_startproc
	pushq	%r13	#
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12	#
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp	#
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx	#
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$1656, %rsp	#,
	.cfi_def_cfa_offset 1696
# test_combine1-7.c:141:   printf("Vector reduction (combine) examples\n");
	movl	$.LC4, %edi	#,
	call	puts	#
# test_combine1-7.c:143:   wakeup_delay();
	movl	$0, %eax	#,
	call	wakeup_delay	#
# test_combine1-7.c:145:   final_answer = wakeup_delay();
	movl	$0, %eax	#,
	call	wakeup_delay	#
	movsd	%xmm0, 8(%rsp)	#, %sfp
# test_combine1-7.c:151:   array_ptr v0 = new_array(alloc_size);
	movl	$2005, %edi	#,
	call	new_array	#
	movq	%rax, %rbp	#, v0
# test_combine1-7.c:152:   init_array(v0, alloc_size);
	movl	$2005, %esi	#,
	movq	%rax, %rdi	# v0,
	call	init_array	#
# test_combine1-7.c:153:   result = (data_t *) malloc(sizeof(data_t));
	movl	$8, %edi	#,
	call	malloc	#
	movq	%rax, %rbx	#, result
# test_combine1-7.c:155:   printf("Testing %d variants of combine(),\n", OPTIONS);
	movl	$10, %esi	#,
	movl	$.LC5, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:156:   printf("  on arrays of %d sizes from %d to %ld\n", NUM_TESTS, C, alloc_size);
	movl	$2005, %ecx	#,
	movl	$10, %edx	#,
	movl	$20, %esi	#,
	movl	$.LC6, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:160:   printf("testing option %d\n", OPTION);
	movl	$0, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L131:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:163:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp408
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_388
.L129:
# test_combine1-7.c:165:       combine4(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine4	#
# test_combine1-7.c:166:       final_answer += *result;
	movsd	8(%rsp), %xmm1	# %sfp, final_answer
	addsd	(%rbx), %xmm1	# *result_144, final_answer
	movsd	%xmm1, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:164:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_388
	jne	.L129	#,
# test_combine1-7.c:168:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp410
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:169:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:169:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 16(%rsp,%r13,8)	# _2, MEM[symbol: time_stamp, index: _124, step: 8, offset: 0B]
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L130	#,
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp242
	imulq	%r13, %rax	# x, tmp242
	leaq	(%rax,%rax,4), %rax	#, tmp245
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp248
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:161:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L131	#,
.L130:
# test_combine1-7.c:173:   printf("testing option %d\n", OPTION);
	movl	$1, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L134:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:176:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp412
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_392
.L132:
# test_combine1-7.c:178:       combine5(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5	#
# test_combine1-7.c:179:       final_answer += *result;
	movsd	8(%rsp), %xmm2	# %sfp, final_answer
	addsd	(%rbx), %xmm2	# *result_144, final_answer
	movsd	%xmm2, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:177:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_392
	jne	.L132	#,
# test_combine1-7.c:181:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp414
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:182:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:182:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 176(%rsp,%r13,8)	# _8, MEM[symbol: time_stamp, index: _125, step: 8, offset: 160B]
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L133	#,
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp257
	imulq	%r13, %rax	# x, tmp257
	leaq	(%rax,%rax,4), %rax	#, tmp260
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp263
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:174:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L134	#,
.L133:
# test_combine1-7.c:186:   printf("testing option %d\n", OPTION);
	movl	$2, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L137:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:189:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp416
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_396
.L135:
# test_combine1-7.c:191:       combine5_unroll3(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll3	#
# test_combine1-7.c:192:       final_answer += *result;
	movsd	8(%rsp), %xmm3	# %sfp, final_answer
	addsd	(%rbx), %xmm3	# *result_144, final_answer
	movsd	%xmm3, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:190:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_396
	jne	.L135	#,
# test_combine1-7.c:194:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp418
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:195:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:195:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 336(%rsp,%r13,8)	# _14, MEM[symbol: time_stamp, index: _287, step: 8, offset: 320B]
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L136	#,
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp272
	imulq	%r13, %rax	# x, tmp272
	leaq	(%rax,%rax,4), %rax	#, tmp275
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp278
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:187:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L137	#,
.L136:
# test_combine1-7.c:199:   printf("testing option %d\n", OPTION);
	movl	$3, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L140:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:202:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp420
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_400
.L138:
# test_combine1-7.c:204:       combine5_unroll4(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll4	#
# test_combine1-7.c:205:       final_answer += *result;
	movsd	8(%rsp), %xmm4	# %sfp, final_answer
	addsd	(%rbx), %xmm4	# *result_144, final_answer
	movsd	%xmm4, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:203:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_400
	jne	.L138	#,
# test_combine1-7.c:207:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp422
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:208:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:208:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 496(%rsp,%r13,8)	# _20, MEM[symbol: time_stamp, index: _295, step: 8, offset: 480B]
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L139	#,
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp287
	imulq	%r13, %rax	# x, tmp287
	leaq	(%rax,%rax,4), %rax	#, tmp290
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp293
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:200:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L140	#,
.L139:
# test_combine1-7.c:212:   printf("testing option %d\n", OPTION);
	movl	$4, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L143:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:215:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp424
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_404
.L141:
# test_combine1-7.c:217:       combine5_unroll5(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll5	#
# test_combine1-7.c:218:       final_answer += *result;
	movsd	8(%rsp), %xmm5	# %sfp, final_answer
	addsd	(%rbx), %xmm5	# *result_144, final_answer
	movsd	%xmm5, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:216:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_404
	jne	.L141	#,
# test_combine1-7.c:220:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp426
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:221:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:221:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 656(%rsp,%r13,8)	# _26, MEM[symbol: time_stamp, index: _126, step: 8, offset: 640B]
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L142	#,
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp302
	imulq	%r13, %rax	# x, tmp302
	leaq	(%rax,%rax,4), %rax	#, tmp305
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp308
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:213:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L143	#,
.L142:
# test_combine1-7.c:225:   printf("testing option %d\n", OPTION);
	movl	$5, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L146:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:228:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp428
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_408
.L144:
# test_combine1-7.c:230:       combine5_unroll6(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll6	#
# test_combine1-7.c:231:       final_answer += *result;
	movsd	8(%rsp), %xmm6	# %sfp, final_answer
	addsd	(%rbx), %xmm6	# *result_144, final_answer
	movsd	%xmm6, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:229:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_408
	jne	.L144	#,
# test_combine1-7.c:233:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp430
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:234:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:234:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 816(%rsp,%r13,8)	# _32, MEM[symbol: time_stamp, index: _127, step: 8, offset: 800B]
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L145	#,
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp317
	imulq	%r13, %rax	# x, tmp317
	leaq	(%rax,%rax,4), %rax	#, tmp320
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp323
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:226:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L146	#,
.L145:
# test_combine1-7.c:238:   printf("testing option %d\n", OPTION);
	movl	$6, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L149:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:241:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp432
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_412
.L147:
# test_combine1-7.c:243:       combine5_unroll7(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll7	#
# test_combine1-7.c:244:       final_answer += *result;
	movsd	8(%rsp), %xmm7	# %sfp, final_answer
	addsd	(%rbx), %xmm7	# *result_144, final_answer
	movsd	%xmm7, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:242:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_412
	jne	.L147	#,
# test_combine1-7.c:246:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp434
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:247:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:247:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 976(%rsp,%r13,8)	# _38, MEM[symbol: time_stamp, index: _169, step: 8, offset: 960B]
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L148	#,
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp332
	imulq	%r13, %rax	# x, tmp332
	leaq	(%rax,%rax,4), %rax	#, tmp335
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp338
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:239:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L149	#,
.L148:
# test_combine1-7.c:251:   printf("testing option %d\n", OPTION);
	movl	$7, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L152:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:254:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp436
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_476
.L150:
# test_combine1-7.c:256:       combine5_unroll8(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll8	#
# test_combine1-7.c:257:       final_answer += *result;
	movsd	8(%rsp), %xmm0	# %sfp, final_answer
	addsd	(%rbx), %xmm0	# *result_144, final_answer
	movsd	%xmm0, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:255:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_476
	jne	.L150	#,
# test_combine1-7.c:259:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp438
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:260:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:260:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 1136(%rsp,%r13,8)	# _44, MEM[symbol: time_stamp, index: _284, step: 8, offset: 1120B]
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L151	#,
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp347
	imulq	%r13, %rax	# x, tmp347
	leaq	(%rax,%rax,4), %rax	#, tmp350
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp353
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:252:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L152	#,
.L151:
# test_combine1-7.c:264:   printf("testing option %d\n", OPTION);
	movl	$8, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L155:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:267:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp440
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_276
.L153:
# test_combine1-7.c:269:       combine5_unroll9(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll9	#
# test_combine1-7.c:270:       final_answer += *result;
	movsd	8(%rsp), %xmm1	# %sfp, final_answer
	addsd	(%rbx), %xmm1	# *result_144, final_answer
	movsd	%xmm1, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:268:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_276
	jne	.L153	#,
# test_combine1-7.c:272:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp442
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:273:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:273:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 1296(%rsp,%r13,8)	# _50, MEM[symbol: time_stamp, index: _128, step: 8, offset: 1280B]
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L154	#,
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp362
	imulq	%r13, %rax	# x, tmp362
	leaq	(%rax,%rax,4), %rax	#, tmp365
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp368
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:265:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L155	#,
.L154:
# test_combine1-7.c:277:   printf("testing option %d\n", OPTION);
	movl	$9, %esi	#,
	movl	$.LC7, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$10, %eax	#, n
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movl	$0, %r13d	#, x
.L158:
# test_combine1-7.c:449:   v->len = index;
	movq	%rax, 0(%rbp)	# n, v0_141->len
# test_combine1-7.c:280:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_start);
	leaq	1632(%rsp), %rsi	#, tmp444
	movl	$2, %edi	#,
	call	clock_gettime	#
	movl	$2000, %r12d	#, ivtmp_279
.L156:
# test_combine1-7.c:282:       combine5_unroll10(v0, result);
	movq	%rbx, %rsi	# result,
	movq	%rbp, %rdi	# v0,
	call	combine5_unroll10	#
# test_combine1-7.c:283:       final_answer += *result;
	movsd	8(%rsp), %xmm2	# %sfp, final_answer
	addsd	(%rbx), %xmm2	# *result_144, final_answer
	movsd	%xmm2, 8(%rsp)	# final_answer, %sfp
# test_combine1-7.c:281:     for(k=0; k<OUTER_LOOPS; k++) {
	subq	$1, %r12	#, ivtmp_279
	jne	.L156	#,
# test_combine1-7.c:285:     clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &time_stop);
	leaq	1616(%rsp), %rsi	#, tmp446
	movl	$2, %edi	#,
	call	clock_gettime	#
# test_combine1-7.c:286:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movq	1616(%rsp), %rdx	# time_stop,
	movq	1624(%rsp), %rcx	# time_stop,
	movq	1632(%rsp), %rdi	# time_start,
	movq	1640(%rsp), %rsi	# time_start,
	call	interval	#
# test_combine1-7.c:286:     time_stamp[OPTION][x] = interval(time_start, time_stop);
	movsd	%xmm0, 1456(%rsp,%r13,8)	# _56, MEM[symbol: time_stamp, index: _129, step: 8, offset: 1440B]
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	addq	$1, %r13	#, x
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$20, %r13	#, x
	je	.L157	#,
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	movq	%r13, %rax	# x, tmp377
	imulq	%r13, %rax	# x, tmp377
	leaq	(%rax,%rax,4), %rax	#, tmp380
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	0(%r13,%r13,4), %rdx	#, tmp383
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	leaq	10(%rax,%rdx,2), %rax	#, n
# test_combine1-7.c:278:   for (x=0; x<NUM_TESTS && (n = A*x*x + B*x + C, n<=alloc_size); x++) {
	cmpq	$2005, %rax	#, n
	jle	.L158	#,
.L157:
# test_combine1-7.c:382:   printf("%s", "size, unroll_1, unroll_2, unroll_3, unroll_4, unroll_5, unroll_6, unroll_7, unroll_8, unroll_9, unroll_10\n");
	movl	$.LC8, %edi	#,
	call	puts	#
	leaq	16(%rsp), %r13	#, ivtmp.204
# test_combine1-7.c:385:     for (i = 0; i < NUM_TESTS; i++) {
	movl	$0, %r12d	#, i
	jmp	.L162	#
.L188:
# test_combine1-7.c:389:           printf(", ");
	movl	$.LC10, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:391:         printf("%ld", (long int)((double)(CPNS) * 1.0e9 * time_stamp[j][i]));
	movsd	.LC11(%rip), %xmm0	#, tmp399
	mulsd	0(%rbp), %xmm0	# MEM[base: _99, offset: 0B], tmp397
# test_combine1-7.c:391:         printf("%ld", (long int)((double)(CPNS) * 1.0e9 * time_stamp[j][i]));
	cvttsd2siq	%xmm0, %rsi	# tmp397, tmp400
	movl	$.LC12, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
# test_combine1-7.c:387:       for (j = 0; j < OPTIONS; j++) {
	leal	1(%rbx), %eax	#, tmp401
	cmpl	$9, %eax	#, tmp401
	jg	.L160	#,
.L163:
	addl	$1, %ebx	#, ivtmp.193
	addq	$160, %rbp	#, ivtmp.196
.L161:
# test_combine1-7.c:388:         if (j != 0) {
	testl	%ebx, %ebx	# ivtmp.193
	jne	.L188	#,
# test_combine1-7.c:391:         printf("%ld", (long int)((double)(CPNS) * 1.0e9 * time_stamp[j][i]));
	movsd	0(%rbp), %xmm0	# MEM[base: _89, offset: 0B], tmp403
	mulsd	.LC11(%rip), %xmm0	#, tmp403
# test_combine1-7.c:391:         printf("%ld", (long int)((double)(CPNS) * 1.0e9 * time_stamp[j][i]));
	cvttsd2siq	%xmm0, %rsi	# tmp403, tmp406
	movl	$.LC12, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
	jmp	.L163	#
.L160:
# test_combine1-7.c:393:       printf("\n");
	movl	$10, %edi	#,
	call	putchar	#
# test_combine1-7.c:385:     for (i = 0; i < NUM_TESTS; i++) {
	addl	$1, %r12d	#, i
	addq	$8, %r13	#, ivtmp.204
# test_combine1-7.c:385:     for (i = 0; i < NUM_TESTS; i++) {
	cmpl	$20, %r12d	#, i
	je	.L189	#,
.L162:
# test_combine1-7.c:386:       printf("%d,  ", (A*i*i + B*i + C) * OUTER_LOOPS );
	movl	%r12d, %eax	# i, tmp386
	imull	%r12d, %eax	# i, tmp386
	leal	(%rax,%rax,4), %eax	#, tmp389
# test_combine1-7.c:386:       printf("%d,  ", (A*i*i + B*i + C) * OUTER_LOOPS );
	leal	(%r12,%r12,4), %edx	#, tmp392
# test_combine1-7.c:386:       printf("%d,  ", (A*i*i + B*i + C) * OUTER_LOOPS );
	leal	10(%rax,%rdx,2), %esi	#, tmp395
# test_combine1-7.c:386:       printf("%d,  ", (A*i*i + B*i + C) * OUTER_LOOPS );
	imull	$2000, %esi, %esi	#, tmp395, tmp396
	movl	$.LC9, %edi	#,
	movl	$0, %eax	#,
	call	printf	#
	movq	%r13, %rbp	# ivtmp.204, ivtmp.196
	movl	$0, %ebx	#, ivtmp.193
	jmp	.L161	#
.L189:
# test_combine1-7.c:397:   printf("\n");
	movl	$10, %edi	#,
	call	putchar	#
# test_combine1-7.c:398:   printf("Sum of all results: %g\n", final_answer);
	movsd	8(%rsp), %xmm0	# %sfp,
	movl	$.LC13, %edi	#,
	movl	$1, %eax	#,
	call	printf	#
# test_combine1-7.c:401: } /* end main */
	movl	$0, %eax	#,
	addq	$1656, %rsp	#,
	.cfi_def_cfa_offset 40
	popq	%rbx	#
	.cfi_def_cfa_offset 32
	popq	%rbp	#
	.cfi_def_cfa_offset 24
	popq	%r12	#
	.cfi_def_cfa_offset 16
	popq	%r13	#
	.cfi_def_cfa_offset 8
	ret	
	.cfi_endproc
.LFE24:
	.size	main, .-main
	.globl	combine6
	.type	combine6, @function
combine6:
.LFB44:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rcx	# v_20(D)->len, _32
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %r8	# v_20(D)->data, _31
# test_combine1-7.c:720:   for (i = 0; i < limit; i+=2) {
	cmpq	$1, %rcx	#, _32
	jle	.L195	#,
	movq	%r8, %rax	# _31, ivtmp.382
	leaq	-2(%rcx), %rdi	#, tmp109
	shrq	%rdi	# _51
	movq	%rdi, %rdx	# _51, tmp111
	salq	$4, %rdx	#, tmp111
	leaq	16(%r8,%rdx), %rdx	#, _55
# test_combine1-7.c:717:   data_t acc1 = IDENT;
	movsd	.LC3(%rip), %xmm1	#, acc1
# test_combine1-7.c:716:   data_t acc0 = IDENT;
	movapd	%xmm1, %xmm0	# acc1, acc0
.L192:
# test_combine1-7.c:721:     acc0 = acc0 OP data[i];
	addsd	(%rax), %xmm0	# MEM[base: _48, offset: 0B], acc0
# test_combine1-7.c:722:     acc1 = acc1 OP data[i+1];
	addsd	8(%rax), %xmm1	# MEM[base: _48, offset: 8B], acc1
	addq	$16, %rax	#, ivtmp.382
# test_combine1-7.c:720:   for (i = 0; i < limit; i+=2) {
	cmpq	%rdx, %rax	# _55, ivtmp.382
	jne	.L192	#,
	leaq	2(%rdi,%rdi), %rax	#, i
.L191:
# test_combine1-7.c:726:   for (; i < length; i++) {
	cmpq	%rax, %rcx	# i, _32
	jle	.L193	#,
.L194:
# test_combine1-7.c:727:     acc0 = acc0 OP data[i];
	addsd	(%r8,%rax,8), %xmm0	# MEM[base: _31, index: _34, step: 8, offset: 0B], acc0
# test_combine1-7.c:726:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:726:   for (; i < length; i++) {
	cmpq	%rcx, %rax	# _32, i
	jne	.L194	#,
.L193:
# test_combine1-7.c:729:   *dest = acc0 OP acc1;
	addsd	%xmm1, %xmm0	# acc1, tmp113
# test_combine1-7.c:729:   *dest = acc0 OP acc1;
	movsd	%xmm0, (%rsi)	# tmp113, *dest_29(D)
# test_combine1-7.c:730: }
	ret	
.L195:
# test_combine1-7.c:717:   data_t acc1 = IDENT;
	movsd	.LC3(%rip), %xmm1	#, acc1
# test_combine1-7.c:716:   data_t acc0 = IDENT;
	movapd	%xmm1, %xmm0	# acc1, acc0
# test_combine1-7.c:720:   for (i = 0; i < limit; i+=2) {
	movl	$0, %eax	#, i
	jmp	.L191	#
	.cfi_endproc
.LFE44:
	.size	combine6, .-combine6
	.globl	combine7
	.type	combine7, @function
combine7:
.LFB45:
	.cfi_startproc
# test_combine1-7.c:443:   return v->len;
	movq	(%rdi), %rcx	# v_19(D)->len, _30
# test_combine1-7.c:470:   return v->data;
	movq	8(%rdi), %r8	# v_19(D)->data, _29
# test_combine1-7.c:743:   for (i = 0; i < limit; i+=2) {
	cmpq	$1, %rcx	#, _30
	jle	.L203	#,
	movq	%r8, %rax	# _29, ivtmp.394
	leaq	-2(%rcx), %rdi	#, tmp108
	shrq	%rdi	# _47
	movq	%rdi, %rdx	# _47, tmp110
	salq	$4, %rdx	#, tmp110
	leaq	16(%r8,%rdx), %rdx	#, _51
# test_combine1-7.c:740:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm1	#, acc
.L200:
# test_combine1-7.c:744:     acc = acc OP (data[i] OP data[i+1]);
	movsd	(%rax), %xmm0	# MEM[base: _44, offset: 0B], MEM[base: _44, offset: 0B]
	addsd	8(%rax), %xmm0	# MEM[base: _44, offset: 8B], tmp111
# test_combine1-7.c:744:     acc = acc OP (data[i] OP data[i+1]);
	addsd	%xmm0, %xmm1	# tmp111, acc
	addq	$16, %rax	#, ivtmp.394
# test_combine1-7.c:743:   for (i = 0; i < limit; i+=2) {
	cmpq	%rdx, %rax	# _51, ivtmp.394
	jne	.L200	#,
	leaq	2(%rdi,%rdi), %rax	#, i
.L199:
# test_combine1-7.c:748:   for (; i < length; i++) {
	cmpq	%rax, %rcx	# i, _30
	jle	.L201	#,
.L202:
# test_combine1-7.c:749:     acc = acc OP data[i];
	addsd	(%r8,%rax,8), %xmm1	# MEM[base: _29, index: _40, step: 8, offset: 0B], acc
# test_combine1-7.c:748:   for (; i < length; i++) {
	addq	$1, %rax	#, i
# test_combine1-7.c:748:   for (; i < length; i++) {
	cmpq	%rcx, %rax	# _30, i
	jne	.L202	#,
.L201:
# test_combine1-7.c:751:   *dest = acc;
	movsd	%xmm1, (%rsi)	# acc, *dest_27(D)
# test_combine1-7.c:752: }
	ret	
.L203:
# test_combine1-7.c:740:   data_t acc = IDENT;
	movsd	.LC3(%rip), %xmm1	#, acc
# test_combine1-7.c:743:   for (i = 0; i < limit; i+=2) {
	movl	$0, %eax	#, i
	jmp	.L199	#
	.cfi_endproc
.LFE45:
	.size	combine7, .-combine7
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	3894859413
	.long	1041313291
	.align 8
.LC2:
	.long	2717992744
	.long	1073661536
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC11:
	.long	0
	.long	1105055077
	.ident	"GCC: (GNU) 8.5.0 20210514 (Red Hat 8.5.0-22)"
	.section	.note.GNU-stack,"",@progbits
