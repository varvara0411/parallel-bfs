	.file	"bfs_parallel.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -mprefer-vector-width=512 -masm=intel -O2 -std=c++17 -ftree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0,"axG",@progbits,_Z12bfs_parallelRK12AlignedGraphiPi,comdat
	.p2align 4
	.type	_Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0, @function
_Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0:
.LFB6368:
	.cfi_startproc
	endbr64	
	push	rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp	#,
	.cfi_def_cfa_register 6
	push	r15	#
	push	r14	#
	push	r13	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	mov	r13, rdi	# .omp_data_i, tmp169
	push	r12	#
	push	rbx	#
	and	rsp, -64	#,
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# src/bfs_parallel.hpp:43:         #pragma omp parallel
	mov	r14, QWORD PTR 40[rdi]	# blocks, *.omp_data_i_8(D).blocks
	mov	r12, QWORD PTR 16[rdi]	# cand, *.omp_data_i_8(D).cand
	mov	r15, QWORD PTR 8[rdi]	# used_threads, *.omp_data_i_8(D).used_threads
# src/bfs_parallel.hpp:45:             int tid = omp_get_thread_num();
	call	omp_get_thread_num@PLT	#
	mov	ebx, eax	# tid, tmp170
# src/bfs_parallel.hpp:46:             int threads = omp_get_num_threads();
	call	omp_get_num_threads@PLT	#
# src/bfs_parallel.hpp:48:             if (tid == 0 && used_threads != nullptr) {
	test	ebx, ebx	# tid
	jne	.L14	#,
	test	r15, r15	# used_threads
	je	.L14	#,
# src/bfs_parallel.hpp:49:                 *used_threads = threads;
	mov	DWORD PTR [r15], eax	# *used_threads_11, threads
.L14:
# src/bfs_parallel.hpp:53:                 (blocks * tid / threads) * BFS_ALIGNMENT;
	movsx	rcx, ebx	# tid, tid
# src/bfs_parallel.hpp:53:                 (blocks * tid / threads) * BFS_ALIGNMENT;
	movsx	rsi, eax	# _20, threads
# src/bfs_parallel.hpp:53:                 (blocks * tid / threads) * BFS_ALIGNMENT;
	xor	edx, edx	# tmp145
# src/bfs_parallel.hpp:53:                 (blocks * tid / threads) * BFS_ALIGNMENT;
	imul	rcx, r14	# _19, blocks
# src/bfs_parallel.hpp:53:                 (blocks * tid / threads) * BFS_ALIGNMENT;
	mov	rax, rcx	# tmp144, _19
	div	rsi	# _20
# src/bfs_parallel.hpp:57:                 (blocks * (tid + 1) / threads) * BFS_ALIGNMENT
	xor	edx, edx	# tmp149
# src/bfs_parallel.hpp:52:             std::size_t begin =
	sal	rax, 6	# tmp144,
	mov	r11, rax	# begin, tmp144
# src/bfs_parallel.hpp:57:                 (blocks * (tid + 1) / threads) * BFS_ALIGNMENT
	lea	rax, [r14+rcx]	# tmp146,
# src/bfs_parallel.hpp:57:                 (blocks * (tid + 1) / threads) * BFS_ALIGNMENT
	div	rsi	# _20
# /usr/include/c++/13/bits/stl_algobase.h:238:       if (__b < __a)
	mov	rdx, QWORD PTR 32[r13]	# *.omp_data_i_8(D).n, *.omp_data_i_8(D).n
# /usr/include/c++/13/bits/stl_algobase.h:238:       if (__b < __a)
	mov	rdx, QWORD PTR [rdx]	# tmp173, MEM[(const long unsigned int &)_29]
# src/bfs_parallel.hpp:57:                 (blocks * (tid + 1) / threads) * BFS_ALIGNMENT
	sal	rax, 6	# tmp150,
# /usr/include/c++/13/bits/stl_algobase.h:238:       if (__b < __a)
	cmp	rax, rdx	# tmp150, tmp173
	cmovbe	rdx, rax	# tmp150,, tmp173
	mov	r8, rdx	# _23, tmp173
# src/bfs_parallel.hpp:60:             if (begin < end) {
	cmp	r11, rdx	# begin, _23
	jnb	.L26	#,
# src/bfs_parallel.hpp:65:                 for (int u : frontier) {
	mov	rax, QWORD PTR 24[r13]	# _36, *.omp_data_i_8(D).frontier
# src/bfs_parallel.hpp:61:                 std::uint8_t* segment = cand + begin;
	lea	rcx, [r12+r11]	# segment,
# src/bfs_parallel.hpp:63:                 std::size_t count = end - begin;
	sub	r8, r11	# count, begin
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r10, QWORD PTR [rax]	# _52, MEM[(int * const &)_36]
	mov	rbx, QWORD PTR 8[rax]	# _30, MEM[(int * const &)_36 + 8]
# src/bfs_parallel.hpp:65:                 for (int u : frontier) {
	cmp	rbx, r10	# _30, _52
	je	.L26	#,
	mov	r9, r8	# _45, count
# src/bfs_parallel.hpp:66:                     const std::uint8_t* row = graph.row(u) + begin;
	mov	rax, QWORD PTR 0[r13]	# _40, *.omp_data_i_8(D).graph
	lea	r12, -1[r8]	# tmp167,
	and	r9, -64	# _45,
	.p2align 4,,10
	.p2align 3
.L8:
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	movsx	rsi, DWORD PTR [r10]	# MEM[(int &)_101], MEM[(int &)_101]
# src/bfs_parallel.hpp:69:                         #pragma omp simd aligned(segment, row : 64)
	xor	edx, edx	# ivtmp.434
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	imul	rsi, QWORD PTR 8[rax]	# tmp155, *_40.stride
# src/bfs_parallel.hpp:66:                     const std::uint8_t* row = graph.row(u) + begin;
	add	rsi, r11	# tmp156, begin
	add	rsi, QWORD PTR 24[rax]	# row, MEM[(unsigned char * const &)_40 + 24]
	cmp	r12, 62	# tmp167,
	jbe	.L6	#,
	.p2align 4,,10
	.p2align 3
.L7:
# src/bfs_parallel.hpp:73:                         segment[j] |= row[j];
	vmovdqa64	zmm1, ZMMWORD PTR [rcx+rdx]	# tmp182, MEM <vector(64) unsigned char> [(uint8_t *)segment_43 + ivtmp.434_71 * 1]
	vporq	zmm0, zmm1, ZMMWORD PTR [rsi+rdx]	# vect__49.405, tmp182, MEM <const vector(64) unsigned char> [(const uint8_t *)row_42 + ivtmp.434_71 * 1]
	vmovdqa64	ZMMWORD PTR [rcx+rdx], zmm0	# MEM <vector(64) unsigned char> [(uint8_t *)segment_43 + ivtmp.434_71 * 1], vect__49.405
	add	rdx, 64	# ivtmp.434,
	cmp	r9, rdx	# _45, ivtmp.434
	jne	.L7	#,
	cmp	r8, r9	# count, _45
	je	.L9	#,
	mov	rdx, r9	# tmp.411, _45
.L6:
	mov	rdi, r8	# niters.408, count
	sub	rdi, rdx	# niters.408, tmp.411
	lea	r13, -1[rdi]	# tmp159,
	cmp	r13, 30	# tmp159,
	jbe	.L12	#,
	lea	r13, [rcx+rdx]	# vectp_segment.413,
	vmovdqa	ymm2, YMMWORD PTR 0[r13]	# tmp180, MEM <vector(32) unsigned char> [(uint8_t *)vectp_segment.413_109]
	vpor	ymm0, ymm2, YMMWORD PTR [rsi+rdx]	# vect__81.418, tmp180, MEM <const vector(32) unsigned char> [(const uint8_t *)vectp_row.416_113]
	vmovdqa	YMMWORD PTR 0[r13], ymm0	# MEM <vector(32) unsigned char> [(uint8_t *)vectp_segment.413_109], vect__81.418
	mov	r13, rdi	# niters_vector_mult_vf.410, niters.408
	and	r13, -32	# niters_vector_mult_vf.410,
	add	rdx, r13	# tmp.411, niters_vector_mult_vf.410
	and	edi, 31	# niters.408,
	je	.L9	#,
.L12:
	movzx	edi, BYTE PTR [rsi+rdx]	# MEM[(const uint8_t *)row_42 + j_91 * 1], MEM[(const uint8_t *)row_42 + j_91 * 1]
	or	BYTE PTR [rcx+rdx], dil	# MEM[(uint8_t *)segment_43 + j_91 * 1], MEM[(const uint8_t *)row_42 + j_91 * 1]
	inc	rdx	# tmp.411
	cmp	rdx, r8	# tmp.411, count
	jb	.L12	#,
.L9:
# src/bfs_parallel.hpp:65:                 for (int u : frontier) {
	add	r10, 4	# ivtmp.443,
	cmp	r10, rbx	# ivtmp.443, _30
	jne	.L8	#,
	vzeroupper
.L26:
# src/bfs_parallel.hpp:43:         #pragma omp parallel
	lea	rsp, -40[rbp]	#,
	pop	rbx	#
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	r15	#
	pop	rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE6368:
	.size	_Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0, .-_Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0
	.section	.text.unlikely,"ax",@progbits
	.type	_Z22allocate_aligned_bytesm.part.0, @function
_Z22allocate_aligned_bytesm.part.0:
.LFB6376:
	.cfi_startproc
	push	rax	#
	.cfi_def_cfa_offset 16
	pop	rax	#
	.cfi_def_cfa_offset 8
# src/aligned_graph.hpp:19:         throw std::bad_alloc();
	mov	edi, 8	#,
# src/aligned_graph.hpp:15: inline AlignedBytes allocate_aligned_bytes(std::size_t size) {
	push	rax	#
	.cfi_def_cfa_offset 16
# src/aligned_graph.hpp:19:         throw std::bad_alloc();
	call	__cxa_allocate_exception@PLT	#
# src/aligned_graph.hpp:19:         throw std::bad_alloc();
	mov	rdx, QWORD PTR _ZNSt9bad_allocD1Ev@GOTPCREL[rip]	#,
	lea	rsi, _ZTISt9bad_alloc[rip]	# tmp87,
# src/aligned_graph.hpp:19:         throw std::bad_alloc();
	mov	rdi, rax	# tmp83, tmp88
# /usr/include/c++/13/new:58:     bad_alloc() throw() { }
	lea	rax, _ZTVSt9bad_alloc[rip+16]	# tmp90,
	mov	QWORD PTR [rdi], rax	# MEM[(struct bad_alloc *)_1].D.27934._vptr.exception, tmp90
# src/aligned_graph.hpp:19:         throw std::bad_alloc();
	call	__cxa_throw@PLT	#
	.cfi_endproc
.LFE6376:
	.size	_Z22allocate_aligned_bytesm.part.0, .-_Z22allocate_aligned_bytesm.part.0
	.text
	.p2align 4
	.type	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, @function
_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0:
.LFB6379:
	.cfi_startproc
	sub	rsp, 24	#,
	.cfi_def_cfa_offset 32
# /usr/include/c++/13/ostream:572:       if (__out.width() != 0)
	mov	rax, QWORD PTR [rdi]	# __out_1(D)->_vptr.basic_ostream, __out_1(D)->_vptr.basic_ostream
# /usr/include/c++/13/ostream:570:     operator<<(basic_ostream<char, _Traits>& __out, char __c)
	mov	BYTE PTR 12[rsp], sil	# __c, tmp97
# /usr/include/c++/13/bits/ios_base.h:756:     { return _M_width; }
	mov	rax, QWORD PTR -24[rax]	# MEM[(long int *)_2 + -24B], MEM[(long int *)_2 + -24B]
# /usr/include/c++/13/ostream:572:       if (__out.width() != 0)
	cmp	QWORD PTR 16[rdi+rax], 0	# MEM[(const struct ios_base *)_5]._M_width,
	je	.L32	#,
# /usr/include/c++/13/ostream:573: 	return __ostream_insert(__out, &__c, 1);
	lea	rsi, 12[rsp]	# tmp94,
	mov	edx, 1	#,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.L34:
# /usr/include/c++/13/ostream:576:     }
	add	rsp, 24	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret	
.L32:
	.cfi_restore_state
# /usr/include/c++/13/ostream:574:       __out.put(__c);
	movsx	esi, BYTE PTR 12[rsp]	# __c, __c
	call	_ZNSo3putEc@PLT	#
# /usr/include/c++/13/ostream:575:       return __out;
	jmp	.L34	#
	.cfi_endproc
.LFE6379:
	.size	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, .-_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0
	.section	.text._ZNSt6vectorIhSaIhEED2Ev,"axG",@progbits,_ZNSt6vectorIhSaIhEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIhSaIhEED2Ev
	.type	_ZNSt6vectorIhSaIhEED2Ev, @function
_ZNSt6vectorIhSaIhEED2Ev:
.LFB5692:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rax, QWORD PTR [rdi]	# _10, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _10
	je	.L38	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	jmp	_ZdlPvm@PLT	#
	.p2align 4,,10
	.p2align 3
.L38:
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	ret	
	.cfi_endproc
.LFE5692:
	.size	_ZNSt6vectorIhSaIhEED2Ev, .-_ZNSt6vectorIhSaIhEED2Ev
	.weak	_ZNSt6vectorIhSaIhEED1Ev
	.set	_ZNSt6vectorIhSaIhEED1Ev,_ZNSt6vectorIhSaIhEED2Ev
	.section	.text._ZNSt6vectorIiSaIiEED2Ev,"axG",@progbits,_ZNSt6vectorIiSaIiEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEED2Ev
	.type	_ZNSt6vectorIiSaIiEED2Ev, @function
_ZNSt6vectorIiSaIiEED2Ev:
.LFB5735:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rax, QWORD PTR [rdi]	# _10, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.83349._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _10
	je	.L41	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.83349._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.83349._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	jmp	_ZdlPvm@PLT	#
	.p2align 4,,10
	.p2align 3
.L41:
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	ret	
	.cfi_endproc
.LFE5735:
	.size	_ZNSt6vectorIiSaIiEED2Ev, .-_ZNSt6vectorIiSaIiEED2Ev
	.weak	_ZNSt6vectorIiSaIiEED1Ev
	.set	_ZNSt6vectorIiSaIiEED1Ev,_ZNSt6vectorIiSaIiEED2Ev
	.section	.rodata._ZNSt6vectorIiSaIiEE7reserveEm.str1.1,"aMS",@progbits,1
.LC0:
	.string	"vector::reserve"
	.section	.text._ZNSt6vectorIiSaIiEE7reserveEm,"axG",@progbits,_ZNSt6vectorIiSaIiEE7reserveEm,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEE7reserveEm
	.type	_ZNSt6vectorIiSaIiEE7reserveEm, @function
_ZNSt6vectorIiSaIiEE7reserveEm:
.LFB5744:
	.cfi_startproc
	endbr64	
	push	r14	#
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
# /usr/include/c++/13/bits/vector.tcc:70:       if (__n > this->max_size())
	mov	rax, rsi	# tmp124, __n
	shr	rax, 61	# tmp124,
# /usr/include/c++/13/bits/vector.tcc:67:     vector<_Tp, _Alloc>::
	push	r13	#
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12	#
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp	#
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx	#
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
# /usr/include/c++/13/bits/vector.tcc:70:       if (__n > this->max_size())
	jne	.L53	#,
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rdx, QWORD PTR [rdi]	# _19, MEM[(const struct vector *)this_15(D)].D.84010._M_impl.D.83349._M_start
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rax, QWORD PTR 16[rdi]	# tmp109, MEM[(const struct vector *)this_15(D)].D.84010._M_impl.D.83349._M_end_of_storage
	mov	rbx, rdi	# this, tmp121
	sub	rax, rdx	# tmp109, _19
	sar	rax, 2	# tmp112,
# /usr/include/c++/13/bits/vector.tcc:72:       if (this->capacity() < __n)
	cmp	rax, rsi	# tmp112, __n
	jb	.L54	#,
# /usr/include/c++/13/bits/vector.tcc:100:     }
	pop	rbx	#
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbp	#
	.cfi_def_cfa_offset 32
	pop	r12	#
	.cfi_def_cfa_offset 24
	pop	r13	#
	.cfi_def_cfa_offset 16
	pop	r14	#
	.cfi_def_cfa_offset 8
	ret	
	.p2align 4,,10
	.p2align 3
.L54:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	r13, QWORD PTR 8[rdi]	# _31, MEM[(const struct vector *)this_15(D)].D.84010._M_impl.D.83349._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbp, 0[0+rsi*4]	# _42,
	mov	rdi, rbp	#, _42
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	sub	r13, rdx	# _31, _19
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/vector.tcc:80: 	      _S_relocate(this->_M_impl._M_start, this->_M_impl._M_finish,
	mov	r14, QWORD PTR [rbx]	# _3, this_15(D)->D.84010._M_impl.D.83349._M_start
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rdx, QWORD PTR 8[rbx]	# _27, this_15(D)->D.84010._M_impl.D.83349._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	r12, rax	# _43, tmp123
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	rdx, r14	# _27, _3
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _27
	jg	.L55	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _3
	jne	.L56	#,
.L47:
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp119, _43
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vmovq	xmm1, r12	# _43, _43
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp120, _42
	mov	QWORD PTR 16[rbx], r12	# this_15(D)->D.84010._M_impl.D.83349._M_end_of_storage, tmp120
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vpinsrq	xmm0, xmm1, r13, 1	# tmp118, _43, tmp119
	vmovdqu	XMMWORD PTR [rbx], xmm0	# MEM <vector(2) long unsigned int> [(int * *)this_15(D)], tmp118
# /usr/include/c++/13/bits/vector.tcc:100:     }
	pop	rbx	#
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	pop	rbp	#
	.cfi_def_cfa_offset 32
	pop	r12	#
	.cfi_def_cfa_offset 24
	pop	r13	#
	.cfi_def_cfa_offset 16
	pop	r14	#
	.cfi_def_cfa_offset 8
	ret	
	.p2align 4,,10
	.p2align 3
.L55:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, r14	#, _3
	mov	rdi, rax	#, _43
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.84010._M_impl.D.83349._M_end_of_storage
	sub	rsi, r14	# _11, _3
.L46:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r14	#, _3
	call	_ZdlPvm@PLT	#
	jmp	.L47	#
	.p2align 4,,10
	.p2align 3
.L56:
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.84010._M_impl.D.83349._M_end_of_storage
	sub	rsi, r14	# _11, _3
	jmp	.L46	#
.L53:
# /usr/include/c++/13/bits/vector.tcc:71: 	__throw_length_error(__N("vector::reserve"));
	lea	rdi, .LC0[rip]	# tmp108,
	call	_ZSt20__throw_length_errorPKc@PLT	#
	.cfi_endproc
.LFE5744:
	.size	_ZNSt6vectorIiSaIiEE7reserveEm, .-_ZNSt6vectorIiSaIiEE7reserveEm
	.section	.rodata._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_.str1.1,"aMS",@progbits,1
.LC1:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,"axG",@progbits,_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.type	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, @function
_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_:
.LFB6012:
	.cfi_startproc
	endbr64	
	push	r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	movabs	rcx, 2305843009213693951	# tmp126,
# /usr/include/c++/13/bits/vector.tcc:445:       vector<_Tp, _Alloc>::
	push	r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 40	#,
	.cfi_def_cfa_offset 96
	mov	r12, QWORD PTR 8[rdi]	# _49, MEM[(int * *)this_19(D) + 8B]
	mov	r13, QWORD PTR [rdi]	# _48, MEM[(int * *)this_19(D)]
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	rax, r12	# tmp124, _49
	sub	rax, r13	# tmp124, _48
	sar	rax, 2	# tmp125,
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	cmp	rax, rcx	# tmp125, tmp126
	je	.L80	#,
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, rsi	# _97, __position
	mov	rbp, rdi	# this, tmp150
	mov	r14, rsi	# __position, tmp151
	sub	r15, r13	# _97, _48
# /usr/include/c++/13/bits/stl_algobase.h:262:       if (__a < __b)
	cmp	r13, r12	# _48, _49
	je	.L81	#,
# /usr/include/c++/13/bits/stl_vector.h:1901: 	const size_type __len = size() + (std::max)(size(), __n);
	lea	rcx, [rax+rax]	# __len,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	cmp	rcx, rax	# __len, tmp125
	jb	.L72	#,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rcx, rcx	# __len
	jne	.L82	#,
	xor	ebx, ebx	# _83
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	edi, edi	# iftmp.47_26
.L63:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	eax, DWORD PTR [rdx]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	rcx, 4[rdi+r15]	# _91,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	r12, r14	# _92, __position
	vmovq	xmm1, rdi	# iftmp.47_26, iftmp.47_26
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rdi+r15], eax	# *_3, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	lea	rax, [rcx+r12]	# tmp135,
	vpinsrq	xmm0, xmm1, rax, 1	# _55, iftmp.47_26, tmp135
	vmovdqa	XMMWORD PTR [rsp], xmm0	# %sfp, _55
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r15, r15	# _97
	jg	.L83	#,
	test	r12, r12	# _92
	jle	.L67	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r12	#, _92
	mov	rsi, r14	#, __position
	mov	rdi, rcx	#, _91
	call	memcpy@PLT	#
.L67:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _48
	jne	.L66	#,
.L69:
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	mov	QWORD PTR 16[rbp], rbx	# this_19(D)->D.84010._M_impl.D.83349._M_end_of_storage, _83
# /usr/include/c++/13/bits/vector.tcc:521:       this->_M_impl._M_start = __new_start;
	vmovdqa	xmm2, XMMWORD PTR [rsp]	# _55, %sfp
	vmovdqu	XMMWORD PTR 0[rbp], xmm2	# MEM <vector(2) long unsigned int> [(int * *)this_19(D)], _55
# /usr/include/c++/13/bits/vector.tcc:524:     }
	add	rsp, 40	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx	#
	.cfi_def_cfa_offset 48
	pop	rbp	#
	.cfi_def_cfa_offset 40
	pop	r12	#
	.cfi_def_cfa_offset 32
	pop	r13	#
	.cfi_def_cfa_offset 24
	pop	r14	#
	.cfi_def_cfa_offset 16
	pop	r15	#
	.cfi_def_cfa_offset 8
	ret	
	.p2align 4,,10
	.p2align 3
.L72:
	.cfi_restore_state
	movabs	rbx, 9223372036854775804	# prephitmp_61,
.L62:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rbx	#, prephitmp_61
	mov	QWORD PTR [rsp], rdx	# %sfp, __args#0
	call	_Znwm@PLT	#
	mov	rdx, QWORD PTR [rsp]	# __args#0, %sfp
	mov	rdi, rax	# iftmp.47_26, tmp153
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	add	rbx, rax	# _83, iftmp.47_26
	jmp	.L63	#
	.p2align 4,,10
	.p2align 3
.L83:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r15	#, _97
	mov	rsi, r13	#, _48
	mov	QWORD PTR 24[rsp], rcx	# %sfp, _91
	call	memmove@PLT	#
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r12, r12	# _92
	jg	.L84	#,
.L66:
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.84010._M_impl.D.83349._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L69	#
	.p2align 4,,10
	.p2align 3
.L81:
	add	rax, 1	# tmp128,
	jc	.L72	#,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rcx, 2305843009213693951	# tmp157,
	cmp	rax, rcx	# tmp128, tmp157
	mov	rbx, rcx	# tmp157, tmp157
	cmovbe	rbx, rax	# tmp128,, tmp157
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# prephitmp_61,
	jmp	.L62	#
	.p2align 4,,10
	.p2align 3
.L84:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	mov	rsi, r14	#, __position
	mov	rdx, r12	#, _92
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.84010._M_impl.D.83349._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L69	#
.L82:
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rax, 2305843009213693951	# tmp156,
	cmp	rcx, rax	# __len, tmp156
	cmova	rcx, rax	# __len,, tmp130, tmp156
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rcx*4]	# prephitmp_61,
	jmp	.L62	#
.L80:
# /usr/include/c++/13/bits/stl_vector.h:1899: 	  __throw_length_error(__N(__s));
	lea	rdi, .LC1[rip]	# tmp127,
	call	_ZSt20__throw_length_errorPKc@PLT	#
	.cfi_endproc
.LFE6012:
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata._Z12bfs_parallelRK12AlignedGraphiPi.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._Z12bfs_parallelRK12AlignedGraphiPi,"axG",@progbits,_Z12bfs_parallelRK12AlignedGraphiPi,comdat
	.p2align 4
	.weak	_Z12bfs_parallelRK12AlignedGraphiPi
	.type	_Z12bfs_parallelRK12AlignedGraphiPi, @function
_Z12bfs_parallelRK12AlignedGraphiPi:
.LFB4552:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4552
	endbr64	
	push	r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	vmovq	xmm5, rsi	# graph, graph
	vpinsrq	xmm4, xmm5, rcx, 1	# _215, graph, tmp214
	push	r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	mov	r14, rdi	# <retval>, tmp212
	push	r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 232	#,
	.cfi_def_cfa_offset 288
# src/bfs_parallel.hpp:13: ) {
	mov	DWORD PTR 76[rsp], edx	# start, start
# src/bfs_parallel.hpp:14:     std::vector<int> distance(graph.n, -1);
	movsx	rdx, DWORD PTR [rsi]	# prephitmp_128, graph_33(D)->n
# src/bfs_parallel.hpp:13: ) {
	mov	rax, QWORD PTR fs:40	# tmp219, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 216[rsp], rax	# D.117742, tmp219
	xor	eax, eax	# tmp219
	lea	rax, 96[rsp]	# tmp209,
	vmovdqa	XMMWORD PTR 32[rsp], xmm4	# %sfp, _215
	mov	rdi, rax	# tmp209, tmp209
	mov	QWORD PTR 64[rsp], rax	# %sfp, tmp209
	lea	rax, 88[rsp]	# tmp151,
	vmovq	xmm3, rdi	# tmp209, tmp209
	vpinsrq	xmm2, xmm3, rax, 1	# _202, tmp209, tmp151
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rdx	# tmp220, prephitmp_128
	shr	rax, 61	# tmp220,
	vmovdqa	XMMWORD PTR 16[rsp], xmm2	# %sfp, _202
	jne	.L134	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp157
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[r14], 0	# MEM[(struct _Vector_impl_data *)distance_34(D)]._M_end_of_storage,
	mov	r12, rsi	# graph, tmp213
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR [r14], xmm0	# MEM <vector(2) long unsigned int> [(int * *)distance_34(D)], tmp157
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rdx, rdx	# prephitmp_128
	je	.L135	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rdx*4]	# _135,
	mov	rdi, rbx	#, _135
.LEHB0:
	call	_Znwm@PLT	#
.LEHE0:
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, rbx	#, _135
	mov	esi, 255	#,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	rbp, [rax+rbx]	# _92,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r14], rax	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.83349._M_start, tmp158
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp158, tmp215
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r14], rbp	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.83349._M_end_of_storage, _92
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	call	memset@PLT	#
# src/bfs_parallel.hpp:17:         allocate_aligned_bytes(graph.n);
	movsx	rdx, DWORD PTR [r12]	# prephitmp_128, graph_33(D)->n
.L89:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[r14], rbp	# distance_34(D)->D.84010._M_impl.D.83349._M_finish, _92
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	lea	rax, 160[rsp]	# tmp208,
	mov	esi, 64	#,
	mov	rdi, rax	#, tmp208
# src/aligned_graph.hpp:16:     void* memory = nullptr;
	mov	QWORD PTR 160[rsp], 0	# MEM[(void * *)_68],
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	mov	QWORD PTR 8[rsp], rax	# %sfp, tmp208
	call	posix_memalign@PLT	#
	mov	DWORD PTR 72[rsp], eax	# %sfp, level
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	test	eax, eax	# level
	jne	.L136	#,
# src/bfs_parallel.hpp:21:     std::fill_n(cand, graph.n, 0);
	mov	eax, DWORD PTR [r12]	# pretmp_127, graph_33(D)->n
# src/aligned_graph.hpp:25:     );
	mov	r13, QWORD PTR 160[rsp]	# memory.25_120, MEM[(void * *)_68]
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	eax, eax	# pretmp_127
	jle	.L92	#,
# /usr/include/c++/13/bits/stl_algobase.h:1128:       std::__fill_a(__first, __first + __n, __value);
	movsx	rdx, eax	# pretmp_127, pretmp_127
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	xor	esi, esi	#
	mov	rdi, r13	#, memory.25_120
	call	memset@PLT	#
# src/bfs_parallel.hpp:26:     frontier.reserve(graph.n);
	mov	eax, DWORD PTR [r12]	# pretmp_127, graph_33(D)->n
.L92:
# src/bfs_parallel.hpp:26:     frontier.reserve(graph.n);
	mov	rdi, QWORD PTR 64[rsp]	#, %sfp
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp167
# src/bfs_parallel.hpp:26:     frontier.reserve(graph.n);
	movsx	rsi, eax	# pretmp_127, pretmp_127
	lea	rax, 128[rsp]	# tmp210,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 112[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
	mov	QWORD PTR 144[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage,
	mov	QWORD PTR 56[rsp], rax	# %sfp, tmp210
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 96[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp167
	vmovdqa	XMMWORD PTR 128[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&next], tmp167
.LEHB1:
# src/bfs_parallel.hpp:26:     frontier.reserve(graph.n);
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_parallel.hpp:27:     next.reserve(graph.n);
	lea	rax, 128[rsp]	# tmp210,
	movsx	rsi, DWORD PTR [r12]	# graph_33(D)->n, graph_33(D)->n
	mov	rdi, rax	#, tmp210
	mov	QWORD PTR 56[rsp], rax	# %sfp, tmp210
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_parallel.hpp:29:     distance[start] = 0;
	movsx	rcx, DWORD PTR 76[rsp]	#, start
# src/bfs_parallel.hpp:29:     distance[start] = 0;
	mov	rdx, QWORD PTR [r14]	# distance_34(D)->D.84010._M_impl.D.83349._M_start, distance_34(D)->D.84010._M_impl.D.83349._M_start
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 104[rsp]	# _143, frontier.D.84010._M_impl.D.83349._M_finish
# src/bfs_parallel.hpp:29:     distance[start] = 0;
	mov	DWORD PTR [rdx+rcx*4], 0	# *_79,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 112[rsp]	# _143, frontier.D.84010._M_impl.D.83349._M_end_of_storage
	je	.L93	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ecx	# *_143, start.31_10
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# _146,
	mov	QWORD PTR 104[rsp], rsi	# frontier.D.84010._M_impl.D.83349._M_finish, _146
.L94:
# src/bfs_parallel.hpp:34:     const std::size_t n = graph.n;
	movsx	rdx, DWORD PTR [r12]	# prephitmp_130, graph_33(D)->n
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r15, QWORD PTR 144[rsp]	# prephitmp_54, MEM[(struct _Vector_base *)&next]._M_impl.D.83349._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rbp, QWORD PTR 128[rsp]	# _83, MEM[(struct _Vector_base *)&next]._M_impl.D.83349._M_start
# src/bfs_parallel.hpp:37:         (n + BFS_ALIGNMENT - 1) / BFS_ALIGNMENT;
	lea	rax, 63[rdx]	# tmp179,
# src/bfs_parallel.hpp:34:     const std::size_t n = graph.n;
	mov	QWORD PTR 88[rsp], rdx	# n, prephitmp_130
# src/bfs_parallel.hpp:36:     const std::size_t blocks =
	shr	rax, 6	# tmp179,
	mov	QWORD PTR 48[rsp], rax	# %sfp, tmp179
# src/bfs_parallel.hpp:39:     while (!frontier.empty()) {
	cmp	QWORD PTR 96[rsp], rsi	# MEM[(const int * const &)&frontier], _146
	je	.L95	#,
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	mov	rbx, QWORD PTR 136[rsp]	# _84, next.D.84010._M_impl.D.83349._M_finish
	.p2align 4,,10
	.p2align 3
.L104:
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	rdx, rdx	# prephitmp_130
	je	.L99	#,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	xor	esi, esi	#
	mov	rdi, r13	#, memory.25_120
	call	memset@PLT	#
.L99:
# src/bfs_parallel.hpp:43:         #pragma omp parallel
	mov	rax, QWORD PTR 48[rsp]	# blocks, %sfp
	vmovdqa	xmm6, XMMWORD PTR 32[rsp]	# _215, %sfp
	xor	ecx, ecx	#
	xor	edx, edx	#
	vmovdqa	xmm7, XMMWORD PTR 16[rsp]	# _202, %sfp
	mov	rsi, QWORD PTR 8[rsp]	#, %sfp
	lea	rdi, _Z12bfs_parallelRK12AlignedGraphiPi._omp_fn.0[rip]	#,
	mov	QWORD PTR 176[rsp], r13	# MEM[(struct .omp_data_s.43 *)_68].cand, memory.25_120
	mov	QWORD PTR 200[rsp], rax	# MEM[(struct .omp_data_s.43 *)_68].blocks, blocks
	vmovdqa	XMMWORD PTR 160[rsp], xmm6	# MEM <vector(2) long unsigned int> [(void *)_68], _215
	vmovdqu	XMMWORD PTR 184[rsp], xmm7	# MEM <vector(2) long unsigned int> [(void *)_68], _202
	call	GOMP_parallel@PLT	#
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	rbp, rbx	# _83, _84
	je	.L131	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 136[rsp], rbp	# next.D.84010._M_impl.D.83349._M_finish, _83
.L131:
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	mov	eax, DWORD PTR [r12]	#, graph_33(D)->n
# src/bfs_parallel.hpp:90:         ++level;
	inc	DWORD PTR 72[rsp]	# %sfp
	mov	rsi, rbp	# prephitmp_164, _83
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 160[rsp], 0	# MEM[(int *)_68],
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	test	eax, eax	#
	jle	.L113	#,
	xor	ebx, ebx	# ivtmp.492
	.p2align 4,,10
	.p2align 3
.L103:
# src/bfs_parallel.hpp:83:             if (cand[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR 0[r13+rbx], 0	# MEM[(uint8_t *)memory.25_120 + ivtmp.492_109 * 1],
	mov	ebp, ebx	# _59, ivtmp.492
	je	.L101	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR [r14]	# distance_34(D)->D.84010._M_impl.D.83349._M_start, distance_34(D)->D.84010._M_impl.D.83349._M_start
	lea	rax, [rax+rbx*4]	# _82,
# src/bfs_parallel.hpp:83:             if (cand[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_82,
	je	.L137	#,
.L101:
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	inc	ebp	# tmp190
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	inc	rbx	# ivtmp.492
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 160[rsp], ebp	# MEM[(int *)_68], tmp190
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	cmp	DWORD PTR [r12], ebx	# graph_33(D)->n, ivtmp.492
	jg	.L103	#,
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	rax, QWORD PTR 128[rsp]	# pretmp_32, MEM[(const struct _Vector_impl_data &)&next]._M_start
	mov	rdx, r15	# prephitmp_48, prephitmp_54
.L100:
	mov	rbp, QWORD PTR 96[rsp]	# _83, MEM[(const struct _Vector_impl_data &)&frontier]._M_start
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	rbx, QWORD PTR 104[rsp]	# _84, MEM[(const struct _Vector_impl_data &)&frontier]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovq	xmm1, rax	# pretmp_32, pretmp_32
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r15, QWORD PTR 112[rsp]	# prephitmp_54, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vpinsrq	xmm0, xmm1, rsi, 1	# tmp191, pretmp_32, prephitmp_164
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 112[rsp], rdx	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_48
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	QWORD PTR 128[rsp], rbp	# MEM[(struct _Vector_impl_data *)&next]._M_start, _83
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	QWORD PTR 136[rsp], rbx	# MEM[(struct _Vector_impl_data *)&next]._M_finish, _84
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 144[rsp], r15	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, prephitmp_54
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	XMMWORD PTR 96[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp191
# src/bfs_parallel.hpp:39:     while (!frontier.empty()) {
	cmp	rsi, rax	# prephitmp_164, pretmp_32
	je	.L95	#,
# src/bfs_parallel.hpp:40:         std::fill_n(cand, n, 0);
	mov	rdx, QWORD PTR 88[rsp]	# prephitmp_130, n
	jmp	.L104	#
	.p2align 4,,10
	.p2align 3
.L137:
# src/bfs_parallel.hpp:84:                 distance[v] = level + 1;
	mov	ecx, DWORD PTR 72[rsp]	# level, %sfp
	mov	DWORD PTR [rax], ecx	# *_82, level
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, r15	# prephitmp_164, prephitmp_54
	je	.L102	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ebx	# *prephitmp_164, ivtmp.492
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# prephitmp_164,
	mov	QWORD PTR 136[rsp], rsi	# next.D.84010._M_impl.D.83349._M_finish, prephitmp_164
	jmp	.L101	#
	.p2align 4,,10
	.p2align 3
.L102:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdx, QWORD PTR 8[rsp]	#, %sfp
	mov	rdi, QWORD PTR 56[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	rsi, QWORD PTR 136[rsp]	# prephitmp_164, MEM[(const struct _Vector_impl_data &)&next]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r15, QWORD PTR 144[rsp]	# prephitmp_54, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
	jmp	.L101	#
	.p2align 4,,10
	.p2align 3
.L95:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbp, rbp	# _83
	je	.L105	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, r15	# prephitmp_54, prephitmp_54
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rbp	#, _83
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rbp	# prephitmp_54, _83
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L105:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rdi, QWORD PTR 96[rsp]	# _173, MEM[(struct _Vector_base *)&frontier]._M_impl.D.83349._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rdi, rdi	# _173
	je	.L106	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 112[rsp]	# tmp193, MEM[(struct _Vector_base *)&frontier]._M_impl.D.83349._M_end_of_storage
	sub	rsi, rdi	# tmp193, _173
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L106:
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	r13, r13	# memory.25_120
	je	.L85	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, r13	#, memory.25_120
	call	free@PLT	#
.L85:
# src/bfs_parallel.hpp:94: }
	mov	rax, QWORD PTR 216[rsp]	# tmp224, D.117742
	sub	rax, QWORD PTR fs:40	# tmp224, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L133	#,
	add	rsp, 232	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, r14	#, <retval>
	pop	rbx	#
	.cfi_def_cfa_offset 48
	pop	rbp	#
	.cfi_def_cfa_offset 40
	pop	r12	#
	.cfi_def_cfa_offset 32
	pop	r13	#
	.cfi_def_cfa_offset 24
	pop	r14	#
	.cfi_def_cfa_offset 16
	pop	r15	#
	.cfi_def_cfa_offset 8
	ret	
	.p2align 4,,10
	.p2align 3
.L113:
	.cfi_restore_state
# src/bfs_parallel.hpp:82:         for (int v = 0; v < graph.n; ++v) {
	mov	rdx, r15	# prephitmp_48, prephitmp_54
	mov	rax, rbp	# pretmp_32, _83
	jmp	.L100	#
.L135:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r14], 0	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.83349._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	ebp, ebp	# _92
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r14], 0	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.83349._M_end_of_storage,
	jmp	.L89	#
.L93:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 64[rsp]	#, %sfp
	lea	rdx, 76[rsp]	# tmp176,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE1:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rsi, QWORD PTR 104[rsp]	# _146, MEM[(const int * const &)&frontier + 8]
	jmp	.L94	#
.L136:
	mov	rax, QWORD PTR 216[rsp]	# tmp222, D.117742
	sub	rax, QWORD PTR fs:40	# tmp222, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L91	#,
.L133:
# src/bfs_parallel.hpp:94: }
	call	__stack_chk_fail@PLT	#
.L134:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 216[rsp]	# tmp221, D.117742
	sub	rax, QWORD PTR fs:40	# tmp221, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L133	#,
	lea	rdi, .LC2[rip]	# tmp156,
.LEHB2:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.L115:
	endbr64	
# src/bfs_parallel.hpp:94: }
	mov	rbx, rax	# tmp198, tmp217
.L108:
	mov	rdi, QWORD PTR 56[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rdi, QWORD PTR 64[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	r13, r13	# memory.25_120
	je	.L110	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, r13	#, memory.25_120
	call	free@PLT	#
.L110:
# src/bfs_parallel.hpp:94: }
	mov	rdi, r14	#, <retval>
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 216[rsp]	# tmp223, D.117742
	sub	rax, QWORD PTR fs:40	# tmp223, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L133	#,
	mov	rdi, rbx	#, tmp204
	call	_Unwind_Resume@PLT	#
.LEHE2:
.L91:
.LEHB3:
	call	_Z22allocate_aligned_bytesm.part.0	#
.LEHE3:
.L114:
	endbr64	
	mov	rbx, rax	# tmp204, tmp218
	jmp	.L110	#
	.cfi_endproc
.LFE4552:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._Z12bfs_parallelRK12AlignedGraphiPi,"aG",@progbits,_Z12bfs_parallelRK12AlignedGraphiPi,comdat
.LLSDA4552:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE4552-.LLSDACSB4552
.LLSDACSB4552:
	.uleb128 .LEHB0-.LFB4552
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB4552
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L115-.LFB4552
	.uleb128 0
	.uleb128 .LEHB2-.LFB4552
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB4552
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L114-.LFB4552
	.uleb128 0
.LLSDACSE4552:
	.section	.text._Z12bfs_parallelRK12AlignedGraphiPi,"axG",@progbits,_Z12bfs_parallelRK12AlignedGraphiPi,comdat
	.size	_Z12bfs_parallelRK12AlignedGraphiPi, .-_Z12bfs_parallelRK12AlignedGraphiPi
	.section	.text._ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv,"axG",@progbits,_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv
	.type	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv, @function
_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv:
.LFB6344:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, -2147483648	# tmp158,
# /usr/include/c++/13/bits/random.tcc:397:     mersenne_twister_engine<_UIntType, __w, __n, __m, __r, __a, __u, __d,
	mov	r8, rdi	# this, tmp245
	lea	rdx, 1792[rdi]	# ivtmp.596,
	mov	rcx, rdi	# ivtmp.601, this
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	zmm5, rax	# tmp157, tmp158
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp163,
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpxor	xmm6, xmm6, xmm6	# tmp172
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	zmm4, rax	# tmp162, tmp163
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	eax, 1	# tmp170,
	vpbroadcastq	zmm3, rax	# tmp169, tmp170
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	mov	eax, 2567483615	# tmp176,
	vpbroadcastq	zmm2, rax	# tmp175, tmp176
	.p2align 4,,10
	.p2align 3
.L139:
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm4, ZMMWORD PTR 8[rcx]	# vect__5.561, tmp162, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 8B]
	add	rcx, 64	# ivtmp.601,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm5, ZMMWORD PTR -64[rcx], 248	# vect___y_46.562, tmp157, MEM <vector(8) long unsigned int> [(long unsigned int *)_8],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__8.566, vect___y_46.562,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm3	# vect__10.568, vect___y_46.562, tmp169
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsubq	zmm0, zmm6, zmm0	# vect__98.569, tmp172, vect__10.568
	vpandq	zmm0, zmm0, zmm2	# vect__99.570, vect__98.569, tmp175
	vpternlogq	zmm0, zmm1, ZMMWORD PTR 3112[rcx], 150	# vect_prephitmp_85.571, vect__8.566, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 3176B],
	vmovdqu64	ZMMWORD PTR -64[rcx], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_8], vect_prephitmp_85.571
	cmp	rcx, rdx	# ivtmp.601, ivtmp.596
	jne	.L139	#,
	mov	rsi, QWORD PTR 1792[r8]	# this___M_x_I_lsm0.577, MEM[(long unsigned int *)this_40(D) + 1792B]
	lea	rdi, 1816[r8]	# ivtmp.581,
	.p2align 4,,10
	.p2align 3
.L140:
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rsi, -2147483648	# this___M_x_I_lsm0.577,
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	add	rcx, 8	# ivtmp.596,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rdx, rsi	# _183, this___M_x_I_lsm0.577
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rsi, QWORD PTR [rcx]	# this___M_x_I_lsm0.577, MEM[(long unsigned int *)_2 + 8B]
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rax, rsi	# tmp178, this___M_x_I_lsm0.577
	and	eax, 2147483647	# tmp178,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	or	rdx, rax	# __y, tmp178
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp179,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp180
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	shr	rdx	# tmp182
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	xor	rdx, QWORD PTR 3168[rcx]	# tmp183, MEM[(long unsigned int *)_2 + 3176B]
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp181,
	xor	rax, rdx	# tmp184, tmp183
	mov	QWORD PTR -8[rcx], rax	# MEM[(long unsigned int *)_2], tmp184
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	cmp	rdi, rcx	# ivtmp.581, ivtmp.596
	jne	.L140	#,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	r9, -2147483648	# tmp189,
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp194,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	esi, 1	# tmp201,
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	mov	ecx, 2567483615	# tmp207,
	lea	rdx, 4952[r8]	# _172,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	zmm6, r9	# tmp188, tmp189
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	zmm5, rax	# tmp193, tmp194
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	zmm4, rsi	# tmp200, tmp201
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpxor	xmm3, xmm3, xmm3	# tmp203
	vpbroadcastq	zmm2, rcx	# tmp206, tmp207
	.p2align 4,,10
	.p2align 3
.L141:
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm5, ZMMWORD PTR 8[rdi]	# vect__16.519, tmp193, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + 8B]
	add	rdi, 64	# ivtmp.581,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm6, ZMMWORD PTR -64[rdi], 248	# vect___y_44.520, tmp188, MEM <vector(8) long unsigned int> [(long unsigned int *)_176],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__19.524, vect___y_44.520,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm4	# vect__21.526, vect___y_44.520, tmp200
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsubq	zmm0, zmm3, zmm0	# vect__59.527, tmp203, vect__21.526
	vpandq	zmm0, zmm0, zmm2	# vect__58.528, vect__59.527, tmp206
	vpternlogq	zmm0, zmm1, ZMMWORD PTR -1880[rdi], 150	# vect_prephitmp_87.529, vect__19.524, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + -1816B],
	vmovdqu64	ZMMWORD PTR -64[rdi], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_176], vect_prephitmp_87.529
	cmp	rdi, rdx	# ivtmp.581, _172
	jne	.L141	#,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rdx, QWORD PTR [r8]	# tmp235, this_40(D)->_M_x[0]
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	ymm0, rax	# tmp217, tmp194
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rax, QWORD PTR 4984[r8]	# tmp233, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	ymm1, r9	# tmp212, tmp189
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm0, YMMWORD PTR 4960[r8]	# vect__103.539, tmp217, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4960B]
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[r8], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	and	edx, 2147483647	# tmp235,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	and	rax, -2147483648	# tmp233,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rax, rdx	# __y, tmp235
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm1, YMMWORD PTR 4952[r8], 248	# vect___y_104.540, tmp212, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B],
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	ymm1, rsi	# tmp224, tmp201
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	mov	rdx, rax	# tmp237, __y
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	ymm2, ymm0, 1	# vect__107.544, vect___y_104.540,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm1	# vect__109.546, vect___y_104.540, tmp224
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp239,
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	shr	rdx	# tmp237
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp240
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpxor	xmm1, xmm1, xmm1	# tmp227
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	xor	rdx, QWORD PTR 3168[r8]	# tmp238, this_40(D)->_M_x[396]
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp241,
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsubq	ymm0, ymm1, ymm0	# vect__110.547, tmp227, vect__109.546
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rax, rdx	# tmp242, tmp238
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpbroadcastq	ymm1, rcx	# tmp230, tmp207
	vpand	ymm0, ymm0, ymm1	# vect__111.548, vect__110.547, tmp230
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	QWORD PTR 4984[r8], rax	# this_40(D)->_M_x[623], tmp242
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpternlogq	ymm0, ymm2, YMMWORD PTR 3136[r8], 150	# vect_prephitmp_112.549, vect__107.544, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 3136B],
	vmovdqu	YMMWORD PTR 4952[r8], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B], vect_prephitmp_112.549
	vzeroupper
# /usr/include/c++/13/bits/random.tcc:425:     }
	ret	
	.cfi_endproc
.LFE6344:
	.size	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv, .-_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv
	.section	.text._Z14generate_graphidj,"axG",@progbits,_Z14generate_graphidj,comdat
	.p2align 4
	.weak	_Z14generate_graphidj
	.type	_Z14generate_graphidj, @function
_Z14generate_graphidj:
.LFB3647:
	.cfi_startproc
	endbr64	
	push	r15	#
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14	#
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13	#
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12	#
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp	#
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx	#
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 4096	#,
	.cfi_def_cfa_offset 4152
	or	QWORD PTR [rsp], 0	#,
	sub	rsp, 968	#,
	.cfi_def_cfa_offset 5120
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	movsx	r13, esi	#, tmp184
	vmovsd	QWORD PTR 24[rsp], xmm0	# %sfp, tmp185
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp137
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	rbx, rdi	# <retval>, tmp183
	mov	rax, QWORD PTR fs:40	# tmp190, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 5048[rsp], rax	# D.117965, tmp190
	xor	eax, eax	# tmp190
	mov	rbp, r13	#,
# src/graph.hpp:13:         : n(vertices),
	mov	DWORD PTR [rdi], r13d	# *graph_8(D).n, n
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	imul	r13, r13	# powmult_85, _48
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_end_of_storage,
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	r12d, edx	# seed, tmp186
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR 8[rdi], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)graph_8(D) + 8B], tmp137
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	r13, r13	# powmult_85
	je	.L167	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, r13	#, powmult_85
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdx, r13	#, powmult_85
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r14, [rax+r13]	# _55,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rbx], rax	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start, tmp138
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp138, tmp187
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rbx], r14	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage, _55
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
.L147:
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	ecx, r12d	# generator__M_x_I_lsm0.619, seed
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[rbx], r14	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _55
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	edx, 1	# __i,
	lea	r14, 48[rsp]	# tmp172,
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 48[rsp], rcx	# generator._M_x[0], generator__M_x_I_lsm0.619
	.p2align 4,,10
	.p2align 3
.L148:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rax, rcx	# tmp143, generator__M_x_I_lsm0.619
	shr	rax, 30	# tmp143,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rax, rcx	# __x, generator__M_x_I_lsm0.619
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rax, rax, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	lea	ecx, [rax+rdx]	# generator__M_x_I_lsm0.619,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR [r14+rdx*8], rcx	# MEM[(long unsigned int *)&generator + __i_117 * 8], generator__M_x_I_lsm0.619
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rdx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rdx, 624	# __i,
	jne	.L148	#,
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5040[rsp], 624	# generator._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	test	ebp, ebp	# n
	jle	.L145	#,
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	ebp, 1	# n,
	je	.L145	#,
	mov	eax, ebp	# _52, n
	mov	QWORD PTR 32[rsp], 1	# %sfp,
	fld	DWORD PTR .LC14[rip]	#
	vxorps	xmm3, xmm3, xmm3	# tmp188
	mov	QWORD PTR 40[rsp], rax	# %sfp, _52
	vmovsd	xmm2, QWORD PTR .LC12[rip]	# __tmp,
	xor	r12d, r12d	# ivtmp.633
	.p2align 4,,10
	.p2align 3
.L157:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	mov	rdx, QWORD PTR 5040[rsp]	# _90, generator._M_p
	mov	r13, QWORD PTR 32[rsp]	# ivtmp.631, %sfp
	.p2align 4,,10
	.p2align 3
.L151:
	mov	rax, rdx	# prephitmp_142, _90
	mov	r15d, 2	# ivtmp_123,
# /usr/include/c++/13/bits/random.tcc:3363:       _RealType __sum = _RealType(0);
	vxorpd	xmm0, xmm0, xmm0	# __sum
# /usr/include/c++/13/bits/random.tcc:3364:       _RealType __tmp = _RealType(1);
	vmovsd	QWORD PTR 8[rsp], xmm2	# %sfp, __tmp
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	ja	.L171	#,
.L152:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rdx, 1[rax]	# _90,
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 48[rsp+rax*8]	# __z, generator._M_x[prephitmp_144]
# /usr/include/c++/13/bits/random.tcc:3368: 	  __tmp *= __r;
	fld	st(0)	#
	fmul	QWORD PTR 8[rsp]	# %sfp
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	QWORD PTR 5040[rsp], rdx	# generator._M_p, _90
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rdi, rax	# tmp147, __z
	shr	rdi, 11	# tmp147,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	edi, edi	# _93, tmp147
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rax, rdi	# __z, _93
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rdi, rax	# tmp148, __z
	sal	rdi, 7	# tmp148,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	edi, 2636928640	# _96,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rdi	# __z, _96
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rdi, rax	# tmp149, __z
	sal	rdi, 15	# tmp149,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	and	edi, 4022730752	# _99,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	xor	rax, rdi	# __z, _99
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	mov	rdi, rax	# _101, __z
	shr	rdi, 18	# _101,
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	xor	rax, rdi	# __z, _101
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vcvtusi2sd	xmm1, xmm3, rax	# tmp189, tmp188, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vfmadd231sd	xmm0, xmm1, QWORD PTR 8[rsp]	# __sum, tmp151, %sfp
# /usr/include/c++/13/bits/random.tcc:3368: 	  __tmp *= __r;
	fstp	QWORD PTR 8[rsp]	# %sfp
# /usr/include/c++/13/bits/random.tcc:3365:       for (size_t __k = __m; __k != 0; --__k)
	cmp	r15d, 1	# ivtmp_123,
	je	.L169	#,
	mov	r15d, 1	# ivtmp_123,
	mov	rax, rdx	# prephitmp_142, _90
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	jbe	.L152	#,
	fstp	st(0)		#
	jmp	.L168	#
	.p2align 4,,10
	.p2align 3
.L171:
	fstp	st(0)		#
.L168:
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	mov	rdi, r14	#, tmp172
	vmovsd	QWORD PTR 16[rsp], xmm0	# %sfp, __sum
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 5040[rsp]	# prephitmp_142, generator._M_p
	vmovsd	xmm2, QWORD PTR .LC12[rip]	# __tmp,
	vxorps	xmm3, xmm3, xmm3	# tmp188
	fld	DWORD PTR .LC14[rip]	#
	vmovsd	xmm0, QWORD PTR 16[rsp]	# __sum, %sfp
	jmp	.L152	#
	.p2align 4,,10
	.p2align 3
.L169:
# /usr/include/c++/13/bits/random.tcc:3370:       __ret = __sum / __tmp;
	vdivsd	xmm0, xmm0, QWORD PTR 8[rsp]	# __ret, __sum, %sfp
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vcmplesd	xmm1, xmm2, xmm0	#, tmp175, __tmp, __ret
	vmovsd	xmm4, QWORD PTR .LC13[rip]	# tmp202,
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vmovsd	xmm7, QWORD PTR 24[rsp]	# probability, %sfp
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vblendvpd	xmm0, xmm0, xmm4, xmm1	# __ret, __ret, tmp202, tmp175
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vcomisd	xmm7, xmm0	# probability, __ret
	jbe	.L155	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp160, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, r12	# tmp158, ivtmp.633
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	add	rdi, r13	# tmp160, ivtmp.631
	mov	BYTE PTR [rdi+rax], 1	# *_24,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp166, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r13	# tmp164, ivtmp.631
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	add	rdi, r12	# tmp166, ivtmp.633
	mov	BYTE PTR [rdi+rax], 1	# *_30,
.L155:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r13	# ivtmp.631
	cmp	ebp, r13d	# n, ivtmp.631
	jg	.L151	#,
	inc	QWORD PTR 32[rsp]	# %sfp
	inc	r12	# ivtmp.633
	mov	rax, QWORD PTR 32[rsp]	# ivtmp.636, %sfp
	cmp	QWORD PTR 40[rsp], rax	# %sfp, ivtmp.636
	jne	.L157	#,
	fstp	st(0)		#
.L145:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5048[rsp]	# tmp191, D.117965
	sub	rax, QWORD PTR fs:40	# tmp191, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L170	#,
	add	rsp, 5064	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	mov	rax, rbx	#, <retval>
	pop	rbx	#
	.cfi_def_cfa_offset 48
	pop	rbp	#
	.cfi_def_cfa_offset 40
	pop	r12	#
	.cfi_def_cfa_offset 32
	pop	r13	#
	.cfi_def_cfa_offset 24
	pop	r14	#
	.cfi_def_cfa_offset 16
	pop	r15	#
	.cfi_def_cfa_offset 8
	ret	
.L167:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r14d, r14d	# _55
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
	jmp	.L147	#
.L170:
# src/graph.hpp:41: }
	call	__stack_chk_fail@PLT	#
	.cfi_endproc
.LFE3647:
	.size	_Z14generate_graphidj, .-_Z14generate_graphidj
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC17:
	.string	"\320\224\320\260"
.LC18:
	.string	"\320\235\320\265\321\202"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC19:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1
.LC20:
	.string	"stoi"
	.section	.rodata.str1.8
	.align 8
.LC21:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275 \320\264\320\276\320\273\320\266\320\275\320\276 \320\261\321\213\321\202\321\214 \320\277\320\276\320\273\320\276\320\266\320\270\321\202\320\265\320\273\321\214\320\275\321\213\320\274\n"
	.align 8
.LC23:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC24:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\277\320\276\321\202\320\276\320\272\320\276\320\262: "
	.align 8
.LC25:
	.string	"\320\237\320\276\321\201\320\265\321\211\320\265\320\275\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC26:
	.string	"\320\234\320\260\320\272\321\201\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \321\200\320\260\321\201\321\201\321\202\320\276\321\217\320\275\320\270\320\265: "
	.section	.rodata.str1.1
.LC27:
	.string	"\320\222\321\200\320\265\320\274\321\217 \320\276\320\261\321\205\320\276\320\264\320\260: "
.LC28:
	.string	" \321\201\n"
.LC29:
	.string	"\320\250\320\260\320\263 \321\201\321\202\321\200\320\276\320\272\320\270: "
.LC30:
	.string	" \320\261\320\260\320\271\321\202\n"
	.section	.rodata.str1.8
	.align 8
.LC31:
	.string	"\320\222\321\213\321\200\320\260\320\262\320\275\320\270\320\262\320\260\320\275\320\270\320\265 \320\262\321\201\320\265\321\205 \321\201\321\202\321\200\320\276\320\272: "
	.align 8
.LC32:
	.string	"\320\235\320\265\320\272\320\276\321\200\321\200\320\265\320\272\321\202\320\275\320\276\320\265 \320\272\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275\n"
	.section	.text.unlikely
.LCOLDB33:
	.section	.text.startup,"ax",@progbits
.LHOTB33:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5365:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5365
	endbr64	
	lea	r10, 8[rsp]	#,
	.cfi_def_cfa 10, 0
	and	rsp, -64	#,
	push	QWORD PTR -8[r10]	#
	push	rbp	#
	mov	rbp, rsp	#,
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r15	#
	push	r14	#
	push	r13	#
	push	r12	#
	push	r10	#
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	push	rbx	#
	sub	rsp, 192	#,
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
# src/bfs_parallel.cpp:10: int main(int argc, char* argv[]) {
	mov	rax, QWORD PTR fs:40	# tmp426, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.118164, tmp426
	xor	eax, eax	# tmp426
# src/bfs_parallel.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp390,
	jle	.L231	#,
# src/bfs_parallel.cpp:15:             n = std::stoi(argv[1]);
	mov	r14, QWORD PTR 8[rsi]	# _2, MEM[(char * *)argv_25(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	r15, -80[rbp]	# _142,
	lea	r12, -96[rbp]	# tmp382,
	mov	QWORD PTR -96[rbp], r15	# MEM[(struct _Alloc_hider *)&D.106051]._M_p, _142
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	r14, r14	# _2
	je	.L277	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, r14	#, _2
	call	strlen@PLT	#
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR -128[rbp], rax	# MEM[(long unsigned int *)_297], tmp244
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rbx, rax	# tmp244, tmp392
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp244,
	ja	.L278	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp244,
	jne	.L178	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR [r14]	# _150, MEM[(const char_type &)_2]
	lea	r13, -128[rbp]	# tmp379,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR -80[rbp], al	# MEM[(char_type &)&D.106051 + 16], _150
.L179:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR -128[rbp]	# __dnew.5_145, MEM[(long unsigned int *)_297]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR -96[rbp]	# D.106051._M_dataplus._M_p, D.106051._M_dataplus._M_p
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR -88[rbp], rax	# D.106051._M_string_length, __dnew.5_145
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_147],
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	xor	edx, edx	#
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	r14, QWORD PTR -96[rbp]	# _74, D.106051._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rsi, r13	#, tmp379
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r15d, DWORD PTR [rax]	# _152, *_151
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	DWORD PTR [rax], edx	# *_151,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	edx, 10	#,
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	rbx, rax	# _151, tmp394
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rdi, r14	#, _74
	call	__isoc23_strtol@PLT	#
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	r14, QWORD PTR -128[rbp]	# _74, MEM[(char * *)_297]
	je	.L279	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	ecx, DWORD PTR [rbx]	# _155, *_151
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	ecx, 34	# _155,
	je	.L182	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	edx, 2147483648	# tmp259,
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	esi, 4294967295	# tmp260,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	add	rdx, rax	# tmp258, _153
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	rsi, rdx	# tmp260, tmp258
	jb	.L182	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	DWORD PTR -180[rbp], eax	# %sfp, _153
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	ecx, ecx	# _155
	jne	.L185	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_151, _152
.L185:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r12	#, tmp382
	mov	QWORD PTR -192[rbp], rax	# %sfp, _153
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_parallel.cpp:22:     if (n <= 0) {
	mov	rax, QWORD PTR -192[rbp]	# _153, %sfp
	test	eax, eax	# _153
	jle	.L280	#,
.L173:
# src/bfs_parallel.cpp:31:     AlignedGraph graph(generate_graph(n, probability, seed));
	vmovsd	xmm0, QWORD PTR .LC22[rip]	#,
	mov	esi, DWORD PTR -180[rbp]	#, %sfp
	mov	edx, 42	#,
	mov	rdi, r13	#, tmp379
.LEHB4:
	call	_Z14generate_graphidj	#
.LEHE4:
# src/aligned_graph.hpp:34:         : n(graph.n),
	movsx	r12, DWORD PTR -128[rbp]	#, MEM[(const struct Graph &)_297].n
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	lea	rax, -168[rbp]	# tmp378,
	mov	esi, 64	#,
	mov	rdi, rax	#, tmp378
# src/aligned_graph.hpp:16:     void* memory = nullptr;
	mov	QWORD PTR -168[rbp], 0	# MEM[(void * *)_298],
# src/aligned_graph.hpp:36:               (static_cast<std::size_t>(n) + BFS_ALIGNMENT - 1)
	lea	rdx, 63[r12]	# tmp275,
# src/aligned_graph.hpp:34:         : n(graph.n),
	mov	DWORD PTR -160[rbp], r12d	# graph.n, _167
# src/aligned_graph.hpp:37:               / BFS_ALIGNMENT * BFS_ALIGNMENT
	and	rdx, -64	# _170,
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	mov	QWORD PTR -192[rbp], rax	# %sfp, tmp378
# src/aligned_graph.hpp:35:           stride(
	mov	QWORD PTR -152[rbp], rdx	# graph.stride, _170
# src/aligned_graph.hpp:39:           adjacency(
	imul	rdx, r12	# tmp276, _168
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	call	posix_memalign@PLT	#
	mov	ebx, eax	# u, tmp398
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	test	eax, eax	# u
	jne	.L269	#,
# /usr/include/c++/13/tuple:201: 	: _M_head_impl(std::forward<_UHead>(__h)) { }
	mov	rax, QWORD PTR free@GOTPCREL[rip]	# tmp280,
# src/aligned_graph.hpp:42:         std::fill_n(adjacency.get(), stride * n, 0);
	movsx	rdx, DWORD PTR -160[rbp]	#, graph.n
# src/aligned_graph.hpp:25:     );
	mov	rdi, QWORD PTR -168[rbp]	# memory.25_192, MEM[(void * *)_298]
# /usr/include/c++/13/tuple:201: 	: _M_head_impl(std::forward<_UHead>(__h)) { }
	mov	QWORD PTR -144[rbp], rax	# MEM[(struct _Head_base *)&graph + 16B]._M_head_impl, tmp280
# src/aligned_graph.hpp:42:         std::fill_n(adjacency.get(), stride * n, 0);
	mov	rax, rdx	#,
# src/aligned_graph.hpp:42:         std::fill_n(adjacency.get(), stride * n, 0);
	imul	rdx, QWORD PTR -152[rbp]	# _175, graph.stride
# /usr/include/c++/13/tuple:201: 	: _M_head_impl(std::forward<_UHead>(__h)) { }
	mov	QWORD PTR -136[rbp], rdi	# MEM[(struct _Head_base *)&graph + 24B]._M_head_impl, memory.25_192
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	rdx, rdx	# _175
	je	.L193	#,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	xor	esi, esi	#
	call	memset@PLT	#
	mov	eax, DWORD PTR -160[rbp]	# _188, graph.n
.L193:
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	test	eax, eax	# _188
	jle	.L199	#,
	mov	r15, QWORD PTR -120[rbp]	# ivtmp.713, MEM[(const struct vector *)_297].D.66764._M_impl.D.66103._M_start
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	xor	r14d, r14d	# ivtmp.710
	.p2align 4,,10
	.p2align 3
.L196:
# src/aligned_graph.hpp:48:                 adjacency.get() + static_cast<std::size_t>(u) * stride
	mov	rdi, QWORD PTR -152[rbp]	# tmp287, graph.stride
# /usr/include/c++/13/bits/stl_algo.h:731:     { return std::copy(__first, __first + __n, __result); }
	movsx	rdx, eax	# _199, _188
# src/aligned_graph.hpp:48:                 adjacency.get() + static_cast<std::size_t>(u) * stride
	imul	rdi, r14	# tmp287, ivtmp.710
# src/aligned_graph.hpp:45:             std::copy_n(
	add	rdi, QWORD PTR -136[rbp]	# _182, MEM[(unsigned char * const &)&graph + 24]
# /usr/include/c++/13/bits/stl_algobase.h:436: 	  if (__builtin_expect(_Num > 1, true))
	cmp	eax, 1	# _188,
	je	.L194	#,
# /usr/include/c++/13/bits/stl_algobase.h:437: 	    __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
	mov	rsi, r15	#, ivtmp.713
	call	memmove@PLT	#
.L195:
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	mov	eax, DWORD PTR -160[rbp]	# _188, graph.n
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	inc	r14	# ivtmp.710
	add	r15, r12	# ivtmp.713, _168
	cmp	eax, r14d	# _188, ivtmp.710
	jg	.L196	#,
.L199:
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp290,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_parallel.cpp:33:     omp_set_dynamic(0);
	xor	edi, edi	#
	call	omp_set_dynamic@PLT	#
# src/bfs_parallel.cpp:35:     int actual_threads = 0;
	mov	DWORD PTR -168[rbp], 0	# MEM[(int *)_298],
# src/bfs_parallel.cpp:37:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
# src/bfs_parallel.cpp:39:     std::vector<int> distance = bfs_parallel(graph, start, &actual_threads);
	mov	rcx, QWORD PTR -192[rbp]	#, %sfp
	lea	rsi, -160[rbp]	# tmp293,
	xor	edx, edx	#
	mov	rdi, r13	#, tmp379
# src/bfs_parallel.cpp:37:     double start_time = omp_get_wtime();
	vmovq	r12, xmm0	# start_time, tmp399
.LEHB5:
# src/bfs_parallel.cpp:39:     std::vector<int> distance = bfs_parallel(graph, start, &actual_threads);
	call	_Z12bfs_parallelRK12AlignedGraphiPi	#
.LEHE5:
# src/bfs_parallel.cpp:41:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_parallel.cpp:41:     double elapsed_time = omp_get_wtime() - start_time;
	vmovq	xmm6, r12	# start_time, start_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rcx, QWORD PTR -120[rbp]	# _101, MEM[(int * const &)_297]
	mov	rsi, QWORD PTR -128[rbp]	# SR.224, MEM[(int * const &)_297]
# src/bfs_parallel.cpp:41:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm5, xmm0, xmm6	# elapsed_time, tmp400, start_time
	vmovq	r14, xmm5	# elapsed_time, elapsed_time
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rsi, rcx	# SR.224, _101
	je	.L232	#,
	lea	rax, -4[rcx]	# tmp294,
	mov	rdx, rsi	# ivtmp.705, SR.224
	sub	rax, rsi	# _273, SR.224
	mov	rdi, rax	# _274, _273
	shr	rdi, 2	# _274,
	lea	r8, 1[rdi]	# niters.658,
	cmp	rax, 56	# _273,
	jbe	.L233	#,
	vpxor	xmm0, xmm0, xmm0	# vect___n_206.662
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm3, xmm3, xmm3	# tmp298
	vpternlogd	zmm1, zmm1, zmm1, 0xFF	# tmp300
	mov	rax, r8	# bnd.659, niters.658
	shr	rax, 4	# bnd.659,
	sal	rax, 6	# tmp296,
	add	rax, rsi	# _378, SR.224
	.p2align 4,,10
	.p2align 3
.L202:
	vmovdqu32	zmm4, ZMMWORD PTR [rdx]	# tmp443, MEM <vector(16) int> [(int &)_340]
	add	rdx, 64	# ivtmp.705,
	vpcmpd	k1, zmm4, zmm3, 5	# mask__183.666, tmp443, tmp298,
	vmovdqa64	zmm2{k1}{z}, zmm1	# _26, mask__183.666,, tmp300
	kshiftrw	k1, k1, 8	# mask_patt_108.667, mask__183.666,
	vpsubq	zmm0, zmm0, zmm2	# vect__27.669, vect___n_206.662, _26
	vmovdqa64	zmm2{k1}{z}, zmm1	# _179, mask_patt_108.667,, tmp300
	vpsubq	zmm0, zmm0, zmm2	# vect___n_206.662, vect__27.669, _179
	cmp	rdx, rax	# ivtmp.705, _378
	jne	.L202	#,
	vmovdqa	ymm1, ymm0	# tmp303, vect___n_206.662
	vextracti64x4	ymm0, zmm0, 0x1	# tmp304, vect___n_206.662
	mov	r9, r8	# niters_vector_mult_vf.660, niters.658
	vpaddq	ymm0, ymm1, ymm0	# _313, tmp303, tmp304
	and	r9, -16	# niters_vector_mult_vf.660,
	and	r8d, 15	# niters.658,
	vextracti64x2	xmm2, ymm0, 0x1	# tmp306, _313
	lea	rax, [rsi+r9*4]	# tmp.674,
	vpaddq	xmm1, xmm0, xmm2	# _316, tmp305, tmp306
	vpsrldq	xmm2, xmm1, 8	# tmp308, _316,
	vpaddq	xmm1, xmm1, xmm2	# tmp309, _316, tmp308
	vmovq	rdx, xmm1	# stmp__280.683, tmp309
	je	.L203	#,
.L201:
	sub	rdi, r9	# _329, niters_vector_mult_vf.660
	lea	r8, 1[rdi]	# niters.671,
	cmp	rdi, 6	# _329,
	jbe	.L207	#,
# /usr/include/c++/13/bits/predefined_ops.h:318: 	{ return bool(_M_pred(*__it)); }
	vmovdqu	ymm1, YMMWORD PTR [rsi+r9*4]	# vect__277.678, MEM <vector(8) int> [(int &)vectp.677_355]
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm2, xmm2, xmm2	# tmp313
	mov	rdi, r8	# niters_vector_mult_vf.673, niters.671
	and	rdi, -8	# niters_vector_mult_vf.673,
	and	r8d, 7	# niters.671,
	vpcmpd	k1, ymm1, ymm2, 5	# mask__278.679, vect__277.678, tmp313,
	vpcmpeqd	ymm1, ymm1, ymm1	# tmp315
	lea	rax, [rax+rdi*4]	# tmp.674,
	vmovdqa64	ymm2{k1}{z}, ymm1	# _183, mask__278.679,, tmp315
	kshiftrb	k1, k1, 4	# mask_patt_159.680, mask__278.679,
	vpsubq	ymm0, ymm0, ymm2	# vect__280.682, _313, _183
	vmovdqa64	ymm2{k1}{z}, ymm1	# _339, mask_patt_159.680,, tmp315
	vpsubq	ymm0, ymm0, ymm2	# vect__280.682, vect__280.682, _339
	vmovdqa	xmm1, xmm0	# tmp318, vect__280.682
	vextracti64x2	xmm0, ymm0, 0x1	# tmp319, vect__280.682
	vpaddq	xmm0, xmm1, xmm0	# _373, tmp318, tmp319
	vpsrldq	xmm1, xmm0, 8	# tmp321, _373,
	vpaddq	xmm0, xmm0, xmm1	# tmp322, _373, tmp321
	vmovq	rdx, xmm0	# stmp__280.683, tmp322
	je	.L203	#,
	.p2align 4,,10
	.p2align 3
.L207:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# MEM[(int &)_327],
	adc	rdx, 0	# stmp__280.683,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	add	rax, 4	# ivtmp.700,
	cmp	rcx, rax	# _101, ivtmp.700
	jne	.L207	#,
.L203:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rsi]	# _163,
# src/bfs_parallel.cpp:47:     );
	mov	DWORD PTR -192[rbp], edx	# %sfp, stmp__280.683
# src/bfs_parallel.cpp:52:     );
	mov	edi, DWORD PTR [rsi]	# prephitmp_137, *_100
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rcx, rax	# _101, _163
	je	.L271	#,
	.p2align 4,,10
	.p2align 3
.L210:
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edx, DWORD PTR [rax]	# _162, MEM[(int &)_266]
# /usr/include/c++/13/bits/stl_algo.h:5715: 	if (__comp(__result, __first))
	cmp	edx, edi	# _162, prephitmp_137
	jle	.L209	#,
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edi, edx	# prephitmp_137, _162
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	rsi, rax	# SR.224, ivtmp.695
.L209:
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.695,
	cmp	rcx, rax	# _101, ivtmp.695
	jne	.L210	#,
.L271:
	vzeroupper
.L200:
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	lea	r12, _ZSt4cout[rip]	# tmp380,
# src/bfs_parallel.cpp:52:     );
	mov	r15d, DWORD PTR [rsi]	# max_distance, *SR.224_93
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	lea	rsi, .LC23[rip]	# tmp326,
	mov	rdi, r12	#, tmp380
.LEHB6:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, DWORD PTR -180[rbp]	#, %sfp
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	mov	rdi, rax	# _49, tmp401
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _51, tmp402
# src/bfs_parallel.cpp:54:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_parallel.cpp:55:     std::cout << "Количество потоков: " << actual_threads << '\n';
	lea	rsi, .LC24[rip]	# tmp328,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_parallel.cpp:55:     std::cout << "Количество потоков: " << actual_threads << '\n';
	mov	esi, DWORD PTR -168[rbp]	#, MEM[(int *)_298]
# src/bfs_parallel.cpp:55:     std::cout << "Количество потоков: " << actual_threads << '\n';
	mov	rdi, rax	# _54, tmp403
# src/bfs_parallel.cpp:55:     std::cout << "Количество потоков: " << actual_threads << '\n';
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _56, tmp404
# src/bfs_parallel.cpp:55:     std::cout << "Количество потоков: " << actual_threads << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_parallel.cpp:56:     std::cout << "Посещено вершин: " << visited_count << '\n';
	lea	rsi, .LC25[rip]	# tmp331,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_parallel.cpp:56:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, DWORD PTR -192[rbp]	#, %sfp
# src/bfs_parallel.cpp:56:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	rdi, rax	# _59, tmp405
# src/bfs_parallel.cpp:56:     std::cout << "Посещено вершин: " << visited_count << '\n';
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _61, tmp406
# src/bfs_parallel.cpp:56:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_parallel.cpp:57:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	lea	rsi, .LC26[rip]	# tmp333,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _64, tmp407
# src/bfs_parallel.cpp:57:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, r15d	#, max_distance
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _66, tmp408
# src/bfs_parallel.cpp:57:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rax, QWORD PTR _ZSt4cout[rip]	# cout._vptr.basic_ostream, cout._vptr.basic_ostream
# src/bfs_parallel.cpp:60:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC27[rip]	# tmp342,
	mov	rdi, r12	#, tmp380
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rdx, QWORD PTR -24[rax]	# _105, MEM[(long int *)_102 + -24B]
	add	rdx, r12	# _105, tmp380
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rdx]	# tmp339, _105->_M_flags
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	QWORD PTR 8[rdx], 9	# _105->_M_precision,
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	and	eax, -261	# tmp339,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp341,
	mov	DWORD PTR 24[rdx], eax	# MEM[(_Ios_Fmtflags &)_105 + 24], tmp341
# src/bfs_parallel.cpp:60:               << "Время обхода: " << elapsed_time << " с\n";
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _69, tmp409
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovq	xmm0, r14	#, elapsed_time
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _106, tmp410
# src/bfs_parallel.cpp:60:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC28[rip]	# tmp344,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_parallel.cpp:62:     std::cout << "Шаг строки: " << graph.stride << " байт\n";
	lea	rsi, .LC29[rip]	# tmp345,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# /usr/include/c++/13/ostream:173:       { return _M_insert(__n); }
	mov	rsi, QWORD PTR -152[rbp]	#, graph.stride
# src/bfs_parallel.cpp:62:     std::cout << "Шаг строки: " << graph.stride << " байт\n";
	mov	rdi, rax	# _72, tmp411
# /usr/include/c++/13/ostream:173:       { return _M_insert(__n); }
	call	_ZNSo9_M_insertImEERSoT_@PLT	#
	mov	rdi, rax	# _107, tmp412
# src/bfs_parallel.cpp:62:     std::cout << "Шаг строки: " << graph.stride << " байт\n";
	lea	rsi, .LC30[rip]	# tmp348,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_parallel.cpp:66:     for (int u = 0; u < graph.n; ++u) {
	mov	ecx, DWORD PTR -160[rbp]	# _245, graph.n
# src/bfs_parallel.cpp:66:     for (int u = 0; u < graph.n; ++u) {
	test	ecx, ecx	# _245
	jle	.L281	#,
# /usr/include/c++/13/bits/unique_ptr.h:199:       pointer    _M_ptr() const noexcept { return std::get<0>(_M_t); }
	mov	rax, QWORD PTR -136[rbp]	# _243, MEM[(unsigned char * const &)&graph + 24]
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	mov	rsi, QWORD PTR -152[rbp]	# _238, graph.stride
# src/bfs_parallel.cpp:67:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	test	al, 63	# _243,
	jne	.L213	#,
	add	rax, rsi	# ivtmp.690, _238
	jmp	.L214	#
	.p2align 4,,10
	.p2align 3
.L217:
# src/bfs_parallel.cpp:67:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	mov	rdx, rax	# _9, ivtmp.690
# src/bfs_parallel.cpp:67:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	add	rax, rsi	# ivtmp.690, _238
# src/bfs_parallel.cpp:67:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	and	edx, 63	# _9,
# src/bfs_parallel.cpp:67:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	test	rdx, rdx	# _9
	jne	.L236	#,
.L214:
# src/bfs_parallel.cpp:66:     for (int u = 0; u < graph.n; ++u) {
	inc	ebx	# u
# src/bfs_parallel.cpp:66:     for (int u = 0; u < graph.n; ++u) {
	cmp	ebx, ecx	# u, _245
	jne	.L217	#,
# src/bfs_parallel.cpp:64:     bool rows_aligned = true;
	mov	ebx, 1	# rows_aligned,
.L216:
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC31[rip]	# tmp354,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _78, tmp415
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC17[rip]	# iftmp.2_16,
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	test	bl, bl	# rows_aligned
	jne	.L212	#,
.L215:
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	xor	ebx, ebx	# rows_aligned
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC18[rip]	# iftmp.2_16,
.L212:
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _80, tmp416
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
.LEHE6:
# src/bfs_parallel.cpp:81: }
	mov	rdi, r13	#, tmp379
# src/bfs_parallel.cpp:76:     if (!rows_aligned) {
	xor	ebx, 1	# tmp356,
# src/bfs_parallel.cpp:81: }
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	mov	rdi, QWORD PTR -136[rbp]	# _113, MEM[(unsigned char * &)&graph + 24]
# src/bfs_parallel.cpp:76:     if (!rows_aligned) {
	movzx	ebx, bl	# <retval>, tmp356
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	rdi, rdi	# _113
	je	.L172	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	call	[QWORD PTR -144[rbp]]	# MEM[(void (*deleter_type) (void *) &)&graph + 16]
.L172:
# src/bfs_parallel.cpp:81: }
	mov	rax, QWORD PTR -56[rbp]	# tmp435, D.118164
	sub	rax, QWORD PTR fs:40	# tmp435, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L274	#,
	add	rsp, 192	#,
	mov	eax, ebx	#, <retval>
	pop	rbx	#
	pop	r10	#
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	r15	#
	pop	rbp	#
	lea	rsp, -8[r10]	#,
	.cfi_def_cfa 7, 8
	ret	
.L231:
	.cfi_restore_state
# src/bfs_parallel.cpp:11:     int n = 5000;
	mov	DWORD PTR -180[rbp], 5000	# %sfp,
	lea	r13, -128[rbp]	# tmp379,
	jmp	.L173	#
.L236:
# src/bfs_parallel.cpp:68:             rows_aligned = false;
	xor	ebx, ebx	# rows_aligned
	jmp	.L216	#
.L194:
# /usr/include/c++/13/bits/stl_algobase.h:398: 	{ *__to = *__from; }
	movzx	eax, BYTE PTR [r15]	# _208, MEM[(const unsigned char *)_187]
	mov	BYTE PTR [rdi], al	# *_182, _208
# /usr/include/c++/13/bits/stl_algobase.h:398: 	{ *__to = *__from; }
	jmp	.L195	#
.L278:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	r13, -128[rbp]	# tmp379,
	xor	edx, edx	#
	mov	rdi, r12	#, tmp382
	mov	rsi, r13	#, tmp379
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE7:
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR -96[rbp], rax	# D.106051._M_dataplus._M_p, _142
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	rdi, rax	# _142, tmp393
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR -128[rbp]	# MEM[(long unsigned int *)_297], MEM[(long unsigned int *)_297]
	mov	QWORD PTR -80[rbp], rax	# D.106051.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_297]
.L177:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp244
	mov	rsi, r14	#, _2
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L179	#
.L178:
	lea	r13, -128[rbp]	# tmp379,
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rax, rax	# tmp244
	je	.L179	#,
	mov	rdi, r15	# _142, _142
	jmp	.L177	#
.L232:
# src/bfs_parallel.cpp:47:     );
	xor	eax, eax	#
	mov	DWORD PTR -192[rbp], eax	# %sfp,
	jmp	.L200	#
.L280:
# src/bfs_parallel.cpp:23:         std::cerr << "Количество вершин должно быть положительным\n";
	lea	rsi, .LC21[rip]	# tmp271,
	lea	rdi, _ZSt4cerr[rip]	# tmp272,
.LEHB8:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE8:
.L190:
# src/bfs_parallel.cpp:24:         return 1;
	mov	ebx, 1	# <retval>,
	jmp	.L172	#
.L233:
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	mov	rax, rsi	# tmp.674, SR.224
	vpxor	xmm0, xmm0, xmm0	# _313
	xor	r9d, r9d	# niters_vector_mult_vf.660
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	xor	edx, edx	# stmp__280.683
	jmp	.L201	#
.L281:
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC31[rip]	# tmp349,
	mov	rdi, r12	#, tmp380
.LEHB9:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _78, tmp413
# src/bfs_parallel.cpp:64:     bool rows_aligned = true;
	mov	ebx, 1	# rows_aligned,
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC17[rip]	# iftmp.2_16,
	jmp	.L212	#
.L213:
# src/bfs_parallel.cpp:74:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC31[rip]	# tmp352,
	mov	rdi, r12	#, tmp380
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE9:
	mov	rdi, rax	# _78, tmp414
	jmp	.L215	#
.L182:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp429, D.118164
	sub	rax, QWORD PTR fs:40	# tmp429, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L274	#,
	lea	rdi, .LC20[rip]	# tmp262,
.LEHB10:
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE10:
.L277:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR -56[rbp]	# tmp427, D.118164
	sub	rax, QWORD PTR fs:40	# tmp427, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L274	#,
	lea	rdi, .LC19[rip]	# tmp242,
.LEHB11:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.LEHE11:
.L274:
# src/bfs_parallel.cpp:81: }
	call	__stack_chk_fail@PLT	#
.L279:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp428, D.118164
	sub	rax, QWORD PTR fs:40	# tmp428, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L274	#,
	lea	rdi, .LC20[rip]	# tmp257,
.LEHB12:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.LEHE12:
.L243:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	r14, rax	# tmp265, tmp396
	mov	r13, rdx	# tmp267, tmp397
	jmp	.L187	#
.L238:
	endbr64	
# src/bfs_parallel.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp269, tmp417
	mov	r13, rdx	# tmp270, tmp418
	vzeroupper
	jmp	.L189	#
.L241:
	endbr64	
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	mov	rbx, rax	# tmp370, tmp422
	vzeroupper
	jmp	.L227	#
.L242:
	endbr64	
# src/bfs_parallel.cpp:81: }
	mov	rbx, rax	# tmp371, tmp421
	jmp	.L226	#
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA5365:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5365-.LLSDATTD5365
.LLSDATTD5365:
	.byte	0x1
	.uleb128 .LLSDACSE5365-.LLSDACSB5365
.LLSDACSB5365:
	.uleb128 .LEHB4-.LFB5365
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB5-.LFB5365
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L241-.LFB5365
	.uleb128 0
	.uleb128 .LEHB6-.LFB5365
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L242-.LFB5365
	.uleb128 0
	.uleb128 .LEHB7-.LFB5365
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L238-.LFB5365
	.uleb128 0x1
	.uleb128 .LEHB8-.LFB5365
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB5365
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L242-.LFB5365
	.uleb128 0
	.uleb128 .LEHB10-.LFB5365
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L243-.LFB5365
	.uleb128 0x3
	.uleb128 .LEHB11-.LFB5365
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L238-.LFB5365
	.uleb128 0x1
	.uleb128 .LEHB12-.LFB5365
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L243-.LFB5365
	.uleb128 0x3
.LLSDACSE5365:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATT5365:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5365
	.type	main.cold, @function
main.cold:
.LFSB5365:
.L269:
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	.cfi_escape 0x10,0x6,0x2,0x76,0
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	mov	rax, QWORD PTR -56[rbp]	# tmp430, D.118164
	sub	rax, QWORD PTR fs:40	# tmp430, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L275	#,
.LEHB13:
	call	_Z22allocate_aligned_bytesm.part.0	#
.LEHE13:
.L187:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	cmp	DWORD PTR [rbx], 0	# *_151,
	je	.L282	#,
.L188:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r12	#, tmp382
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, r14	# tmp269, tmp265
.L189:
# src/bfs_parallel.cpp:16:         } catch (const std::exception&) {
	dec	r13	# tmp270
	jne	.L283	#,
# src/bfs_parallel.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# src/bfs_parallel.cpp:17:             std::cerr << "Некорректное количество вершин\n";
	lea	rsi, .LC32[rip]	# tmp361,
	lea	rdi, _ZSt4cerr[rip]	# tmp362,
.LEHB14:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE14:
# src/bfs_parallel.cpp:19:         }
	call	__cxa_end_catch@PLT	#
	jmp	.L190	#
.L226:
# src/bfs_parallel.cpp:81: }
	mov	rdi, r13	#, tmp379
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L227:
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	mov	rdi, QWORD PTR -136[rbp]	# _115, MEM[(unsigned char * &)&graph + 24]
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	rdi, rdi	# _115
	je	.L228	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	call	[QWORD PTR -144[rbp]]	# MEM[(void (*deleter_type) (void *) &)&graph + 16]
.L228:
	mov	rax, QWORD PTR -56[rbp]	# tmp434, D.118164
	sub	rax, QWORD PTR fs:40	# tmp434, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L275	#,
.L229:
	mov	rdi, rbx	#, tmp370
.L276:
.LEHB15:
	call	_Unwind_Resume@PLT	#
.LEHE15:
.L283:
	mov	rax, QWORD PTR -56[rbp]	# tmp431, D.118164
	sub	rax, QWORD PTR fs:40	# tmp431, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L276	#,
.L275:
	call	__stack_chk_fail@PLT	#
.L239:
	endbr64	
# src/bfs_parallel.cpp:19:         }
	mov	rbx, rax	# tmp363, tmp419
	vzeroupper
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR -56[rbp]	# tmp432, D.118164
	sub	rax, QWORD PTR fs:40	# tmp432, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L229	#,
	jmp	.L275	#
.L282:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_151, _152
	jmp	.L188	#
.L240:
	endbr64	
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp366,
	mov	rbx, rax	# tmp367, tmp420
	vzeroupper
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR -56[rbp]	# tmp433, D.118164
	sub	rax, QWORD PTR fs:40	# tmp433, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L229	#,
	jmp	.L275	#
	.cfi_endproc
.LFE5365:
	.section	.gcc_except_table
	.align 4
.LLSDAC5365:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC5365-.LLSDATTDC5365
.LLSDATTDC5365:
	.byte	0x1
	.uleb128 .LLSDACSEC5365-.LLSDACSBC5365
.LLSDACSBC5365:
	.uleb128 .LEHB13-.LCOLDB33
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L240-.LCOLDB33
	.uleb128 0
	.uleb128 .LEHB14-.LCOLDB33
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L239-.LCOLDB33
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB33
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
.LLSDACSEC5365:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATTC5365:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE33:
	.section	.text.startup
.LHOTE33:
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC12:
	.long	0
	.long	1072693248
	.align 8
.LC13:
	.long	-1
	.long	1072693247
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC14:
	.long	1333788672
	.section	.rodata.cst8
	.align 8
.LC22:
	.long	1202590843
	.long	1065646817
	.hidden	DW.ref._ZTISt9exception
	.weak	DW.ref._ZTISt9exception
	.section	.data.rel.local.DW.ref._ZTISt9exception,"awG",@progbits,DW.ref._ZTISt9exception,comdat
	.align 8
	.type	DW.ref._ZTISt9exception, @object
	.size	DW.ref._ZTISt9exception, 8
DW.ref._ZTISt9exception:
	.quad	_ZTISt9exception
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
