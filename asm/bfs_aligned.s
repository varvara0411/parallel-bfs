	.file	"bfs_levels_aligned.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -mprefer-vector-width=512 -masm=intel -O2 -std=c++17 -ftree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text.unlikely,"ax",@progbits
	.type	_Z22allocate_aligned_bytesm.part.0, @function
_Z22allocate_aligned_bytesm.part.0:
.LFB6375:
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
.LFE6375:
	.size	_Z22allocate_aligned_bytesm.part.0, .-_Z22allocate_aligned_bytesm.part.0
	.text
	.p2align 4
	.type	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, @function
_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0:
.LFB6378:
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
	je	.L4	#,
# /usr/include/c++/13/ostream:573: 	return __ostream_insert(__out, &__c, 1);
	lea	rsi, 12[rsp]	# tmp94,
	mov	edx, 1	#,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.L6:
# /usr/include/c++/13/ostream:576:     }
	add	rsp, 24	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret	
.L4:
	.cfi_restore_state
# /usr/include/c++/13/ostream:574:       __out.put(__c);
	movsx	esi, BYTE PTR 12[rsp]	# __c, __c
	call	_ZNSo3putEc@PLT	#
# /usr/include/c++/13/ostream:575:       return __out;
	jmp	.L6	#
	.cfi_endproc
.LFE6378:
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
	je	.L11	#,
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
.L11:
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
	mov	rax, QWORD PTR [rdi]	# _10, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.82944._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _10
	je	.L14	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.82944._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.82944._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	jmp	_ZdlPvm@PLT	#
	.p2align 4,,10
	.p2align 3
.L14:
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
	jne	.L26	#,
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rdx, QWORD PTR [rdi]	# _19, MEM[(const struct vector *)this_15(D)].D.83605._M_impl.D.82944._M_start
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rax, QWORD PTR 16[rdi]	# tmp109, MEM[(const struct vector *)this_15(D)].D.83605._M_impl.D.82944._M_end_of_storage
	mov	rbx, rdi	# this, tmp121
	sub	rax, rdx	# tmp109, _19
	sar	rax, 2	# tmp112,
# /usr/include/c++/13/bits/vector.tcc:72:       if (this->capacity() < __n)
	cmp	rax, rsi	# tmp112, __n
	jb	.L27	#,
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
.L27:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	r13, QWORD PTR 8[rdi]	# _31, MEM[(const struct vector *)this_15(D)].D.83605._M_impl.D.82944._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbp, 0[0+rsi*4]	# _42,
	mov	rdi, rbp	#, _42
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	sub	r13, rdx	# _31, _19
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/vector.tcc:80: 	      _S_relocate(this->_M_impl._M_start, this->_M_impl._M_finish,
	mov	r14, QWORD PTR [rbx]	# _3, this_15(D)->D.83605._M_impl.D.82944._M_start
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rdx, QWORD PTR 8[rbx]	# _27, this_15(D)->D.83605._M_impl.D.82944._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	r12, rax	# _43, tmp123
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	rdx, r14	# _27, _3
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _27
	jg	.L28	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _3
	jne	.L29	#,
.L20:
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp119, _43
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vmovq	xmm1, r12	# _43, _43
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp120, _42
	mov	QWORD PTR 16[rbx], r12	# this_15(D)->D.83605._M_impl.D.82944._M_end_of_storage, tmp120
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
.L28:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, r14	#, _3
	mov	rdi, rax	#, _43
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.83605._M_impl.D.82944._M_end_of_storage
	sub	rsi, r14	# _11, _3
.L19:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r14	#, _3
	call	_ZdlPvm@PLT	#
	jmp	.L20	#
	.p2align 4,,10
	.p2align 3
.L29:
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.83605._M_impl.D.82944._M_end_of_storage
	sub	rsi, r14	# _11, _3
	jmp	.L19	#
.L26:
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
.LFB6011:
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
	je	.L53	#,
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, rsi	# _97, __position
	mov	rbp, rdi	# this, tmp150
	mov	r14, rsi	# __position, tmp151
	sub	r15, r13	# _97, _48
# /usr/include/c++/13/bits/stl_algobase.h:262:       if (__a < __b)
	cmp	r13, r12	# _48, _49
	je	.L54	#,
# /usr/include/c++/13/bits/stl_vector.h:1901: 	const size_type __len = size() + (std::max)(size(), __n);
	lea	rcx, [rax+rax]	# __len,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	cmp	rcx, rax	# __len, tmp125
	jb	.L45	#,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rcx, rcx	# __len
	jne	.L55	#,
	xor	ebx, ebx	# _83
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	edi, edi	# iftmp.41_26
.L36:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	eax, DWORD PTR [rdx]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	rcx, 4[rdi+r15]	# _91,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	r12, r14	# _92, __position
	vmovq	xmm1, rdi	# iftmp.41_26, iftmp.41_26
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rdi+r15], eax	# *_3, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	lea	rax, [rcx+r12]	# tmp135,
	vpinsrq	xmm0, xmm1, rax, 1	# _55, iftmp.41_26, tmp135
	vmovdqa	XMMWORD PTR [rsp], xmm0	# %sfp, _55
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r15, r15	# _97
	jg	.L56	#,
	test	r12, r12	# _92
	jle	.L40	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r12	#, _92
	mov	rsi, r14	#, __position
	mov	rdi, rcx	#, _91
	call	memcpy@PLT	#
.L40:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _48
	jne	.L39	#,
.L42:
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	mov	QWORD PTR 16[rbp], rbx	# this_19(D)->D.83605._M_impl.D.82944._M_end_of_storage, _83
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
.L45:
	.cfi_restore_state
	movabs	rbx, 9223372036854775804	# prephitmp_61,
.L35:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rbx	#, prephitmp_61
	mov	QWORD PTR [rsp], rdx	# %sfp, __args#0
	call	_Znwm@PLT	#
	mov	rdx, QWORD PTR [rsp]	# __args#0, %sfp
	mov	rdi, rax	# iftmp.41_26, tmp153
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	add	rbx, rax	# _83, iftmp.41_26
	jmp	.L36	#
	.p2align 4,,10
	.p2align 3
.L56:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r15	#, _97
	mov	rsi, r13	#, _48
	mov	QWORD PTR 24[rsp], rcx	# %sfp, _91
	call	memmove@PLT	#
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r12, r12	# _92
	jg	.L57	#,
.L39:
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.83605._M_impl.D.82944._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L42	#
	.p2align 4,,10
	.p2align 3
.L54:
	add	rax, 1	# tmp128,
	jc	.L45	#,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rcx, 2305843009213693951	# tmp157,
	cmp	rax, rcx	# tmp128, tmp157
	mov	rbx, rcx	# tmp157, tmp157
	cmovbe	rbx, rax	# tmp128,, tmp157
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# prephitmp_61,
	jmp	.L35	#
	.p2align 4,,10
	.p2align 3
.L57:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	mov	rsi, r14	#, __position
	mov	rdx, r12	#, _92
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.83605._M_impl.D.82944._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L42	#
.L55:
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rax, 2305843009213693951	# tmp156,
	cmp	rcx, rax	# __len, tmp156
	cmova	rcx, rax	# __len,, tmp130, tmp156
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rcx*4]	# prephitmp_61,
	jmp	.L35	#
.L53:
# /usr/include/c++/13/bits/stl_vector.h:1899: 	  __throw_length_error(__N(__s));
	lea	rdi, .LC1[rip]	# tmp127,
	call	_ZSt20__throw_length_errorPKc@PLT	#
	.cfi_endproc
.LFE6011:
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata._Z18bfs_levels_alignedRK12AlignedGraphi.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._Z18bfs_levels_alignedRK12AlignedGraphi,"axG",@progbits,_Z18bfs_levels_alignedRK12AlignedGraphi,comdat
	.p2align 4
	.weak	_Z18bfs_levels_alignedRK12AlignedGraphi
	.type	_Z18bfs_levels_alignedRK12AlignedGraphi, @function
_Z18bfs_levels_alignedRK12AlignedGraphi:
.LFB4552:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4552
	endbr64	
	push	rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp	#,
	.cfi_def_cfa_register 6
	push	r15	#
	push	r14	#
	push	r13	#
	push	r12	#
	push	rbx	#
	and	rsp, -64	#,
	sub	rsp, 192	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# src/bfs_levels_aligned.hpp:10: ) {
	mov	DWORD PTR 108[rsp], edx	# start, start
# src/bfs_levels_aligned.hpp:11:     std::vector<int> distance(graph.n, -1);
	movsx	rdx, DWORD PTR [rsi]	# _141, graph_33(D)->n
# src/bfs_levels_aligned.hpp:10: ) {
	mov	QWORD PTR 96[rsp], rdi	# %sfp, tmp253
	mov	rax, QWORD PTR fs:40	# tmp260, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 184[rsp], rax	# D.117592, tmp260
	xor	eax, eax	# tmp260
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rdx	# tmp261, _141
	shr	rax, 61	# tmp261,
	jne	.L128	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	rax, QWORD PTR 96[rsp]	# <retval>, %sfp
	vpxor	xmm0, xmm0, xmm0	# tmp183
	mov	r13, rsi	# graph, tmp254
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rax], 0	# MEM[(struct _Vector_impl_data *)distance_34(D)]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR [rax], xmm0	# MEM <vector(2) long unsigned int> [(int * *)distance_34(D)], tmp183
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rdx, rdx	# _141
	je	.L129	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rdx*4]	# _146,
	mov	rdi, rbx	#, _146
.LEHB0:
	call	_Znwm@PLT	#
.LEHE0:
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, rbx	#, _146
	mov	esi, 255	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp184, tmp255
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	rax, QWORD PTR 96[rsp]	# <retval>, %sfp
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r12, [rdi+rbx]	# _78,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rax], rdi	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.82944._M_start, tmp184
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rax], r12	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.82944._M_end_of_storage, _78
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	call	memset@PLT	#
# src/bfs_levels_aligned.hpp:14:         allocate_aligned_bytes(graph.n);
	movsx	rdx, DWORD PTR 0[r13]	# _141, graph_33(D)->n
.L62:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	rax, QWORD PTR 96[rsp]	# <retval>, %sfp
# src/aligned_graph.hpp:16:     void* memory = nullptr;
	mov	QWORD PTR 160[rsp], 0	# MEM[(void * *)_102],
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	mov	esi, 64	#,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[rax], r12	# distance_34(D)->D.83605._M_impl.D.82944._M_finish, _78
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	lea	rax, 160[rsp]	# tmp249,
	mov	rdi, rax	#, tmp249
	mov	QWORD PTR 48[rsp], rax	# %sfp, tmp249
	call	posix_memalign@PLT	#
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	test	eax, eax	# tmp256
	jne	.L130	#,
# src/bfs_levels_aligned.hpp:18:     std::fill_n(cand, graph.n, 0);
	mov	eax, DWORD PTR 0[r13]	# prephitmp_133, graph_33(D)->n
# src/aligned_graph.hpp:25:     );
	mov	rbx, QWORD PTR 160[rsp]	# memory.24_131, MEM[(void * *)_102]
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	eax, eax	# prephitmp_133
	jle	.L65	#,
# /usr/include/c++/13/bits/stl_algobase.h:1128:       std::__fill_a(__first, __first + __n, __value);
	movsx	rdx, eax	# prephitmp_133, prephitmp_133
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	xor	esi, esi	#
	mov	rdi, rbx	#, memory.24_131
	call	memset@PLT	#
# src/bfs_levels_aligned.hpp:23:     frontier.reserve(graph.n);
	mov	eax, DWORD PTR 0[r13]	# prephitmp_133, graph_33(D)->n
.L65:
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 176[rsp], 0	# MEM[(struct _Vector_impl_data *)_102]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp193
# src/bfs_levels_aligned.hpp:23:     frontier.reserve(graph.n);
	movsx	rsi, eax	# prephitmp_133, prephitmp_133
	lea	rax, 128[rsp]	# tmp251,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 160[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)_102], tmp193
# src/bfs_levels_aligned.hpp:23:     frontier.reserve(graph.n);
	mov	rdi, rax	#, tmp251
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 144[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
# src/bfs_levels_aligned.hpp:23:     frontier.reserve(graph.n);
	mov	QWORD PTR 40[rsp], rax	# %sfp, tmp251
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 128[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp193
.LEHB1:
# src/bfs_levels_aligned.hpp:23:     frontier.reserve(graph.n);
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels_aligned.hpp:24:     next.reserve(graph.n);
	movsx	rsi, DWORD PTR 0[r13]	# graph_33(D)->n, graph_33(D)->n
	mov	rdi, QWORD PTR 48[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels_aligned.hpp:26:     distance[start] = 0;
	mov	rdi, QWORD PTR 96[rsp]	# <retval>, %sfp
# src/bfs_levels_aligned.hpp:26:     distance[start] = 0;
	movsx	rcx, DWORD PTR 108[rsp]	#, start
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 136[rsp]	# _154, frontier.D.83605._M_impl.D.82944._M_finish
# src/bfs_levels_aligned.hpp:26:     distance[start] = 0;
	mov	rdx, QWORD PTR [rdi]	# distance_34(D)->D.83605._M_impl.D.82944._M_start, distance_34(D)->D.83605._M_impl.D.82944._M_start
	mov	DWORD PTR [rdx+rcx*4], 0	# *_76,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 144[rsp]	# _154, frontier.D.83605._M_impl.D.82944._M_end_of_storage
	je	.L66	#,
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	lea	r15, 4[rsi]	# _93,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ecx	# *_154, start.30_10
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	mov	QWORD PTR 136[rsp], r15	# frontier.D.83605._M_impl.D.82944._M_finish, _93
.L69:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rax, QWORD PTR 128[rsp]	# _162, MEM[(const int * const &)&frontier]
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r8, QWORD PTR 176[rsp]	# prephitmp_38, MEM[(struct _Vector_base *)_102]._M_impl.D.82944._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r12, QWORD PTR 160[rsp]	# prephitmp_81, MEM[(struct _Vector_base *)_102]._M_impl.D.82944._M_start
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	QWORD PTR 88[rsp], rax	# %sfp, _162
# src/bfs_levels_aligned.hpp:31:     while (!frontier.empty()) {
	cmp	rax, r15	# _162, _93
	je	.L131	#,
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	lea	rax, 124[rsp]	# tmp252,
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	mov	DWORD PTR 84[rsp], 0	# %sfp,
	mov	r14, QWORD PTR 168[rsp]	# prephitmp_104, MEM[(struct vector *)_102].D.83605._M_impl.D.82944._M_finish
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	QWORD PTR 32[rsp], rax	# %sfp, tmp252
	.p2align 4,,10
	.p2align 3
.L87:
	vmovq	xmm4, QWORD PTR 88[rsp]	# _162, %sfp
# src/bfs_levels_aligned.hpp:32:         std::fill_n(cand, graph.n, 0);
	mov	ecx, DWORD PTR 0[r13]	# prephitmp_32, graph_33(D)->n
	vpinsrq	xmm3, xmm4, r15, 1	# _276, _162, _93
	vmovdqa	XMMWORD PTR 64[rsp], xmm3	# %sfp, _276
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	ecx, ecx	# prephitmp_32
	jle	.L73	#,
	mov	QWORD PTR 56[rsp], r8	# %sfp, prephitmp_38
# /usr/include/c++/13/bits/stl_algobase.h:1128:       std::__fill_a(__first, __first + __n, __value);
	movsx	rdx, ecx	# prephitmp_32, prephitmp_32
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	xor	esi, esi	#
	mov	rdi, rbx	#, memory.24_131
	vzeroupper
	call	memset@PLT	#
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR 0[r13]	# prephitmp_32, graph_33(D)->n
	mov	r8, QWORD PTR 56[rsp]	# prephitmp_38, %sfp
.L73:
	mov	rax, QWORD PTR 88[rsp]	# _162, %sfp
	mov	r9, rax	# ivtmp.486, _162
# src/bfs_levels_aligned.hpp:35:         for (int u : frontier) {
	cmp	r15, rax	# _93, _162
	je	.L72	#,
	.p2align 4,,10
	.p2align 3
.L81:
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	movsx	rax, DWORD PTR [r9]	# MEM[(int &)_134], MEM[(int &)_134]
# /usr/include/c++/13/bits/unique_ptr.h:199:       pointer    _M_ptr() const noexcept { return std::get<0>(_M_t); }
	mov	rdx, QWORD PTR 24[r13]	# _84, MEM[(unsigned char * const &)graph_33(D) + 24]
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	imul	rax, QWORD PTR 8[r13]	# MEM[(int &)_134], graph_33(D)->stride
	mov	rdi, rax	# _87, MEM[(int &)_134]
	test	ecx, ecx	# prephitmp_32
	jle	.L74	#,
	lea	eax, -1[rcx]	# tmp212,
	cmp	eax, 62	# tmp212,
	jbe	.L97	#,
	mov	esi, ecx	# bnd.421, prephitmp_32
	add	rdx, rdi	# tmp250, _87
	xor	eax, eax	# ivtmp.477
	shr	esi, 6	#,
	sal	rsi, 6	# _67,
	.p2align 4,,10
	.p2align 3
.L76:
# src/bfs_levels_aligned.hpp:44:                 cand[v] |= row[v];
	vmovdqu8	zmm1, ZMMWORD PTR [rdx+rax]	# tmp315, MEM <const vector(64) unsigned char> [(const uint8_t *)vectp.428_250 + ivtmp.477_65 * 1]
	vporq	zmm0, zmm1, ZMMWORD PTR [rbx+rax]	# vect__69.430, tmp315, MEM <vector(64) unsigned char> [(uint8_t *)memory.24_131 + ivtmp.477_65 * 1]
	vmovdqu8	ZMMWORD PTR [rbx+rax], zmm0	# MEM <vector(64) unsigned char> [(uint8_t *)memory.24_131 + ivtmp.477_65 * 1], vect__69.430
	add	rax, 64	# ivtmp.477,
	cmp	rax, rsi	# ivtmp.477, _67
	jne	.L76	#,
	mov	eax, ecx	# tmp.436, prephitmp_32
	and	eax, -64	# tmp.436,
	mov	esi, eax	#, tmp.436
	cmp	eax, ecx	# tmp.436, prephitmp_32
	je	.L77	#,
.L75:
	mov	edi, ecx	# niters.433, prephitmp_32
	sub	edi, esi	# niters.433, niters_vector_mult_vf.422
	lea	r10d, -1[rdi]	# tmp218,
	cmp	r10d, 30	# tmp218,
	jbe	.L78	#,
	vmovdqu8	ymm2, YMMWORD PTR [rdx+rsi]	# tmp318, MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.441_273]
	lea	r10, [rbx+rsi]	# vectp_memory.438,
	mov	esi, edi	# niters_vector_mult_vf.435, niters.433
	and	esi, -32	# niters_vector_mult_vf.435,
	vpor	ymm0, ymm2, YMMWORD PTR [r10]	# vect__92.443, tmp318, MEM <vector(32) unsigned char> [(uint8_t *)vectp_memory.438_268]
	add	eax, esi	# tmp.436, niters_vector_mult_vf.435
	and	edi, 31	# niters.433,
	vmovdqu8	YMMWORD PTR [r10], ymm0	# MEM <vector(32) unsigned char> [(uint8_t *)vectp_memory.438_268], vect__92.443
	je	.L77	#,
.L78:
	cdqe
	.p2align 4,,10
	.p2align 3
.L80:
	movzx	esi, BYTE PTR [rdx+rax]	# MEM[(const uint8_t *)_285 + ivtmp.469_111 * 1], MEM[(const uint8_t *)_285 + ivtmp.469_111 * 1]
	or	BYTE PTR [rbx+rax], sil	# MEM[(uint8_t *)memory.24_131 + ivtmp.469_111 * 1], MEM[(const uint8_t *)_285 + ivtmp.469_111 * 1]
	inc	rax	# ivtmp.469
	cmp	ecx, eax	# prephitmp_32, ivtmp.469
	jg	.L80	#,
.L77:
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR 0[r13]	# prephitmp_32, graph_33(D)->n
.L74:
# src/bfs_levels_aligned.hpp:35:         for (int u : frontier) {
	add	r9, 4	# ivtmp.486,
	cmp	r9, r15	# ivtmp.486, _93
	jne	.L81	#,
.L72:
	mov	rdx, r12	# prephitmp_43, prephitmp_81
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	r12, r14	# prephitmp_81, prephitmp_104
	je	.L82	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 168[rsp], r12	# MEM[(struct vector *)_102].D.83605._M_impl.D.82944._M_finish, prephitmp_81
.L82:
# src/bfs_levels_aligned.hpp:59:         ++level;
	inc	DWORD PTR 84[rsp]	# %sfp
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 124[rsp], 0	# v,
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# prephitmp_32
	jle	.L99	#,
	xor	r12d, r12d	# ivtmp.460
	.p2align 4,,10
	.p2align 3
.L86:
# src/bfs_levels_aligned.hpp:52:             if (cand[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR [rbx+r12], 0	# MEM[(uint8_t *)memory.24_131 + ivtmp.460_123 * 1],
	mov	r14d, r12d	# _115, ivtmp.460
	je	.L84	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR 96[rsp]	# <retval>, %sfp
	mov	rax, QWORD PTR [rax]	# distance_34(D)->D.83605._M_impl.D.82944._M_start, distance_34(D)->D.83605._M_impl.D.82944._M_start
	lea	rax, [rax+r12*4]	# _91,
# src/bfs_levels_aligned.hpp:52:             if (cand[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_91,
	je	.L132	#,
.L84:
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	inc	r14d	# tmp232
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	inc	r12	# ivtmp.460
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 124[rsp], r14d	# v, tmp232
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	cmp	DWORD PTR 0[r13], r12d	# graph_33(D)->n, ivtmp.460
	jg	.L86	#,
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	rax, QWORD PTR 160[rsp]	# pretmp_244, MEM[(const struct _Vector_impl_data &)_102]._M_start
	mov	rcx, r8	# prephitmp_247, prephitmp_38
.L83:
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r8, QWORD PTR 144[rsp]	# prephitmp_38, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	xmm6, XMMWORD PTR 64[rsp]	# _276, %sfp
	vmovq	xmm5, rax	# pretmp_244, pretmp_244
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 144[rsp], rcx	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_247
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vpinsrq	xmm0, xmm5, rdx, 1	# tmp233, pretmp_244, prephitmp_43
	mov	r12, QWORD PTR 88[rsp]	# prephitmp_81, %sfp
	mov	r14, r15	# prephitmp_104, _93
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 176[rsp], r8	# MEM[(struct _Vector_impl_data *)_102]._M_end_of_storage, prephitmp_38
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	XMMWORD PTR 128[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp233
	vmovdqa	XMMWORD PTR 160[rsp], xmm6	# MEM <vector(2) long unsigned int> [(int * *)_102], _276
# src/bfs_levels_aligned.hpp:31:     while (!frontier.empty()) {
	cmp	rax, rdx	# pretmp_244, prephitmp_43
	je	.L133	#,
	mov	QWORD PTR 88[rsp], rax	# %sfp, pretmp_244
	mov	r15, rdx	# _93, prephitmp_43
	jmp	.L87	#
	.p2align 4,,10
	.p2align 3
.L132:
# src/bfs_levels_aligned.hpp:53:                 distance[v] = level + 1;
	mov	edi, DWORD PTR 84[rsp]	# level, %sfp
	mov	DWORD PTR [rax], edi	# *_91, level
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	r8, rdx	# prephitmp_38, prephitmp_43
	je	.L85	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rdx], r12d	# *prephitmp_43, ivtmp.460
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rdx, 4	# prephitmp_43,
	mov	QWORD PTR 168[rsp], rdx	# MEM[(struct vector *)_102].D.83605._M_impl.D.82944._M_finish, prephitmp_43
	jmp	.L84	#
	.p2align 4,,10
	.p2align 3
.L97:
# src/aligned_graph.hpp:55:                + static_cast<std::size_t>(u) * stride;
	xor	eax, eax	# tmp.436
	xor	esi, esi	#
	add	rdx, rdi	# tmp250, _87
	jmp	.L75	#
.L85:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdx, QWORD PTR 32[rsp]	#, %sfp
	mov	rdi, QWORD PTR 48[rsp]	#, %sfp
	mov	rsi, r8	#, prephitmp_38
	vzeroupper
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	rdx, QWORD PTR 168[rsp]	# prephitmp_43, MEM[(const struct _Vector_impl_data &)_102]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r8, QWORD PTR 176[rsp]	# prephitmp_38, MEM[(const struct _Vector_impl_data &)_102]._M_end_of_storage
	jmp	.L84	#
.L99:
# src/bfs_levels_aligned.hpp:51:         for (int v = 0; v < graph.n; ++v) {
	mov	rcx, r8	# prephitmp_247, prephitmp_38
	mov	rax, r12	# pretmp_244, prephitmp_81
	jmp	.L83	#
.L133:
	vzeroupper
.L88:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	mov	rax, QWORD PTR 88[rsp]	# _162, %sfp
	test	rax, rax	# _162
	je	.L89	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, r8	# prephitmp_38, prephitmp_38
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _162
	mov	QWORD PTR 64[rsp], rcx	# %sfp, prephitmp_247
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# prephitmp_38, _162
	mov	QWORD PTR 88[rsp], rdx	# %sfp, prephitmp_43
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	mov	rcx, QWORD PTR 64[rsp]	# prephitmp_247, %sfp
	mov	rdx, QWORD PTR 88[rsp]	# prephitmp_43, %sfp
.L89:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rdx, rdx	# prephitmp_43
	je	.L90	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rcx, rdx	# prephitmp_247, prephitmp_43
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rdx	#, prephitmp_43
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, rcx	# tmp235, prephitmp_247
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L90:
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	rbx, rbx	# memory.24_131
	je	.L58	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, rbx	#, memory.24_131
	call	free@PLT	#
.L58:
# src/bfs_levels_aligned.hpp:63: }
	mov	rax, QWORD PTR 184[rsp]	# tmp265, D.117592
	sub	rax, QWORD PTR fs:40	# tmp265, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L127	#,
	mov	rax, QWORD PTR 96[rsp]	#, %sfp
	lea	rsp, -40[rbp]	#,
	pop	rbx	#
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	r15	#
	pop	rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
.L129:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rax], 0	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.82944._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r12d, r12d	# _78
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rax], 0	# MEM[(struct _Vector_base *)distance_34(D)]._M_impl.D.82944._M_end_of_storage,
	jmp	.L62	#
.L66:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 40[rsp]	#, %sfp
	lea	rdx, 108[rsp]	# tmp202,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE1:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r15, QWORD PTR 136[rsp]	# _93, MEM[(const int * const &)&frontier + 8]
	jmp	.L69	#
.L131:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	QWORD PTR 88[rsp], r12	# %sfp, prephitmp_81
	mov	rcx, QWORD PTR 144[rsp]	# prephitmp_247, MEM[(struct _Vector_base *)&frontier]._M_impl.D.82944._M_end_of_storage
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rdx, r15	# prephitmp_43, _93
	jmp	.L88	#
.L128:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 184[rsp]	# tmp262, D.117592
	sub	rax, QWORD PTR fs:40	# tmp262, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L127	#,
	lea	rdi, .LC2[rip]	# tmp182,
.LEHB2:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.L130:
	mov	rax, QWORD PTR 184[rsp]	# tmp263, D.117592
	sub	rax, QWORD PTR fs:40	# tmp263, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L64	#,
.L127:
# src/bfs_levels_aligned.hpp:63: }
	call	__stack_chk_fail@PLT	#
.L102:
	endbr64	
	mov	r12, rax	# tmp239, tmp257
.L92:
	mov	rdi, QWORD PTR 48[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rdi, QWORD PTR 40[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	test	rbx, rbx	# memory.24_131
	je	.L94	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, rbx	#, memory.24_131
	call	free@PLT	#
.L94:
# src/bfs_levels_aligned.hpp:63: }
	mov	rdi, QWORD PTR 96[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 184[rsp]	# tmp264, D.117592
	sub	rax, QWORD PTR fs:40	# tmp264, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L127	#,
	mov	rdi, r12	#, tmp245
	call	_Unwind_Resume@PLT	#
.LEHE2:
.L64:
.LEHB3:
	call	_Z22allocate_aligned_bytesm.part.0	#
.LEHE3:
.L101:
	endbr64	
	mov	r12, rax	# tmp245, tmp258
	jmp	.L94	#
	.cfi_endproc
.LFE4552:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._Z18bfs_levels_alignedRK12AlignedGraphi,"aG",@progbits,_Z18bfs_levels_alignedRK12AlignedGraphi,comdat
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
	.uleb128 .L102-.LFB4552
	.uleb128 0
	.uleb128 .LEHB2-.LFB4552
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB4552
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L101-.LFB4552
	.uleb128 0
.LLSDACSE4552:
	.section	.text._Z18bfs_levels_alignedRK12AlignedGraphi,"axG",@progbits,_Z18bfs_levels_alignedRK12AlignedGraphi,comdat
	.size	_Z18bfs_levels_alignedRK12AlignedGraphi, .-_Z18bfs_levels_alignedRK12AlignedGraphi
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
	lea	rdx, 1792[rdi]	# ivtmp.583,
	mov	rcx, rdi	# ivtmp.588, this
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
.L135:
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm4, ZMMWORD PTR 8[rcx]	# vect__5.548, tmp162, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 8B]
	add	rcx, 64	# ivtmp.588,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm5, ZMMWORD PTR -64[rcx], 248	# vect___y_46.549, tmp157, MEM <vector(8) long unsigned int> [(long unsigned int *)_8],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__8.553, vect___y_46.549,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm3	# vect__10.555, vect___y_46.549, tmp169
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsubq	zmm0, zmm6, zmm0	# vect__98.556, tmp172, vect__10.555
	vpandq	zmm0, zmm0, zmm2	# vect__99.557, vect__98.556, tmp175
	vpternlogq	zmm0, zmm1, ZMMWORD PTR 3112[rcx], 150	# vect_prephitmp_85.558, vect__8.553, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 3176B],
	vmovdqu64	ZMMWORD PTR -64[rcx], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_8], vect_prephitmp_85.558
	cmp	rcx, rdx	# ivtmp.588, ivtmp.583
	jne	.L135	#,
	mov	rsi, QWORD PTR 1792[r8]	# this___M_x_I_lsm0.564, MEM[(long unsigned int *)this_40(D) + 1792B]
	lea	rdi, 1816[r8]	# ivtmp.568,
	.p2align 4,,10
	.p2align 3
.L136:
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rsi, -2147483648	# this___M_x_I_lsm0.564,
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	add	rcx, 8	# ivtmp.583,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rdx, rsi	# _183, this___M_x_I_lsm0.564
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rsi, QWORD PTR [rcx]	# this___M_x_I_lsm0.564, MEM[(long unsigned int *)_2 + 8B]
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rax, rsi	# tmp178, this___M_x_I_lsm0.564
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
	cmp	rdi, rcx	# ivtmp.568, ivtmp.583
	jne	.L136	#,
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
.L137:
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm5, ZMMWORD PTR 8[rdi]	# vect__16.506, tmp193, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + 8B]
	add	rdi, 64	# ivtmp.568,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm6, ZMMWORD PTR -64[rdi], 248	# vect___y_44.507, tmp188, MEM <vector(8) long unsigned int> [(long unsigned int *)_176],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__19.511, vect___y_44.507,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm4	# vect__21.513, vect___y_44.507, tmp200
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsubq	zmm0, zmm3, zmm0	# vect__59.514, tmp203, vect__21.513
	vpandq	zmm0, zmm0, zmm2	# vect__58.515, vect__59.514, tmp206
	vpternlogq	zmm0, zmm1, ZMMWORD PTR -1880[rdi], 150	# vect_prephitmp_87.516, vect__19.511, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + -1816B],
	vmovdqu64	ZMMWORD PTR -64[rdi], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_176], vect_prephitmp_87.516
	cmp	rdi, rdx	# ivtmp.568, _172
	jne	.L137	#,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rdx, QWORD PTR [r8]	# tmp235, this_40(D)->_M_x[0]
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	ymm0, rax	# tmp217, tmp194
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rax, QWORD PTR 4984[r8]	# tmp233, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	ymm1, r9	# tmp212, tmp189
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm0, YMMWORD PTR 4960[r8]	# vect__103.526, tmp217, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4960B]
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[r8], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	and	edx, 2147483647	# tmp235,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	and	rax, -2147483648	# tmp233,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rax, rdx	# __y, tmp235
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm1, YMMWORD PTR 4952[r8], 248	# vect___y_104.527, tmp212, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B],
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	ymm1, rsi	# tmp224, tmp201
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	mov	rdx, rax	# tmp237, __y
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	ymm2, ymm0, 1	# vect__107.531, vect___y_104.527,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm1	# vect__109.533, vect___y_104.527, tmp224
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
	vpsubq	ymm0, ymm1, ymm0	# vect__110.534, tmp227, vect__109.533
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rax, rdx	# tmp242, tmp238
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpbroadcastq	ymm1, rcx	# tmp230, tmp207
	vpand	ymm0, ymm0, ymm1	# vect__111.535, vect__110.534, tmp230
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	QWORD PTR 4984[r8], rax	# this_40(D)->_M_x[623], tmp242
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpternlogq	ymm0, ymm2, YMMWORD PTR 3136[r8], 150	# vect_prephitmp_112.536, vect__107.531, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 3136B],
	vmovdqu	YMMWORD PTR 4952[r8], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B], vect_prephitmp_112.536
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
	mov	QWORD PTR 5048[rsp], rax	# D.117815, tmp190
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
	je	.L163	#,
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
.L143:
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	ecx, r12d	# generator__M_x_I_lsm0.606, seed
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[rbx], r14	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _55
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	edx, 1	# __i,
	lea	r14, 48[rsp]	# tmp172,
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 48[rsp], rcx	# generator._M_x[0], generator__M_x_I_lsm0.606
	.p2align 4,,10
	.p2align 3
.L144:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rax, rcx	# tmp143, generator__M_x_I_lsm0.606
	shr	rax, 30	# tmp143,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rax, rcx	# __x, generator__M_x_I_lsm0.606
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rax, rax, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	lea	ecx, [rax+rdx]	# generator__M_x_I_lsm0.606,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR [r14+rdx*8], rcx	# MEM[(long unsigned int *)&generator + __i_117 * 8], generator__M_x_I_lsm0.606
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rdx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rdx, 624	# __i,
	jne	.L144	#,
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5040[rsp], 624	# generator._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	test	ebp, ebp	# n
	jle	.L141	#,
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	ebp, 1	# n,
	je	.L141	#,
	mov	eax, ebp	# _52, n
	mov	QWORD PTR 32[rsp], 1	# %sfp,
	fld	DWORD PTR .LC14[rip]	#
	vxorps	xmm3, xmm3, xmm3	# tmp188
	mov	QWORD PTR 40[rsp], rax	# %sfp, _52
	vmovsd	xmm2, QWORD PTR .LC12[rip]	# __tmp,
	xor	r12d, r12d	# ivtmp.620
	.p2align 4,,10
	.p2align 3
.L153:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	mov	rdx, QWORD PTR 5040[rsp]	# _90, generator._M_p
	mov	r13, QWORD PTR 32[rsp]	# ivtmp.618, %sfp
	.p2align 4,,10
	.p2align 3
.L147:
	mov	rax, rdx	# prephitmp_142, _90
	mov	r15d, 2	# ivtmp_123,
# /usr/include/c++/13/bits/random.tcc:3363:       _RealType __sum = _RealType(0);
	vxorpd	xmm0, xmm0, xmm0	# __sum
# /usr/include/c++/13/bits/random.tcc:3364:       _RealType __tmp = _RealType(1);
	vmovsd	QWORD PTR 8[rsp], xmm2	# %sfp, __tmp
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	ja	.L167	#,
.L148:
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
	je	.L165	#,
	mov	r15d, 1	# ivtmp_123,
	mov	rax, rdx	# prephitmp_142, _90
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	jbe	.L148	#,
	fstp	st(0)		#
	jmp	.L164	#
	.p2align 4,,10
	.p2align 3
.L167:
	fstp	st(0)		#
.L164:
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
	jmp	.L148	#
	.p2align 4,,10
	.p2align 3
.L165:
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
	jbe	.L151	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp160, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, r12	# tmp158, ivtmp.620
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	add	rdi, r13	# tmp160, ivtmp.618
	mov	BYTE PTR [rdi+rax], 1	# *_24,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp166, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r13	# tmp164, ivtmp.618
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	add	rdi, r12	# tmp166, ivtmp.620
	mov	BYTE PTR [rdi+rax], 1	# *_30,
.L151:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r13	# ivtmp.618
	cmp	ebp, r13d	# n, ivtmp.618
	jg	.L147	#,
	inc	QWORD PTR 32[rsp]	# %sfp
	inc	r12	# ivtmp.620
	mov	rax, QWORD PTR 32[rsp]	# ivtmp.623, %sfp
	cmp	QWORD PTR 40[rsp], rax	# %sfp, ivtmp.623
	jne	.L153	#,
	fstp	st(0)		#
.L141:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5048[rsp]	# tmp191, D.117815
	sub	rax, QWORD PTR fs:40	# tmp191, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L166	#,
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
.L163:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r14d, r14d	# _55
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
	jmp	.L143	#
.L166:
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
	.string	"\320\237\320\276\321\201\320\265\321\211\320\265\320\275\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC25:
	.string	"\320\234\320\260\320\272\321\201\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \321\200\320\260\321\201\321\201\321\202\320\276\321\217\320\275\320\270\320\265: "
	.section	.rodata.str1.1
.LC26:
	.string	"\320\222\321\200\320\265\320\274\321\217 \320\276\320\261\321\205\320\276\320\264\320\260: "
.LC27:
	.string	" \321\201\n"
.LC28:
	.string	"\320\250\320\260\320\263 \321\201\321\202\321\200\320\276\320\272\320\270: "
.LC29:
	.string	" \320\261\320\260\320\271\321\202\n"
	.section	.rodata.str1.8
	.align 8
.LC30:
	.string	"\320\222\321\213\321\200\320\260\320\262\320\275\320\270\320\262\320\260\320\275\320\270\320\265 \320\262\321\201\320\265\321\205 \321\201\321\202\321\200\320\276\320\272: "
	.align 8
.LC31:
	.string	"\320\235\320\265\320\272\320\276\321\200\321\200\320\265\320\272\321\202\320\275\320\276\320\265 \320\272\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275\n"
	.section	.text.unlikely
.LCOLDB32:
	.section	.text.startup,"ax",@progbits
.LHOTB32:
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
# src/bfs_levels_aligned.cpp:10: int main(int argc, char* argv[]) {
	mov	rax, QWORD PTR fs:40	# tmp385, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.118023, tmp385
	xor	eax, eax	# tmp385
# src/bfs_levels_aligned.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp351,
	jle	.L222	#,
# src/bfs_levels_aligned.cpp:15:             n = std::stoi(argv[1]);
	mov	r13, QWORD PTR 8[rsi]	# _2, MEM[(char * *)argv_24(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	r14, -80[rbp]	# _132,
	lea	r12, -96[rbp]	# tmp344,
	mov	QWORD PTR -96[rbp], r14	# MEM[(struct _Alloc_hider *)&D.106041]._M_p, _132
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	r13, r13	# _2
	je	.L267	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, r13	#, _2
	call	strlen@PLT	#
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR -128[rbp], rax	# MEM[(long unsigned int *)_300], tmp219
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rbx, rax	# tmp219, tmp353
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp219,
	ja	.L268	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp219,
	jne	.L174	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR 0[r13]	# _140, MEM[(const char_type &)_2]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR -80[rbp], al	# MEM[(char_type &)&D.106041 + 16], _140
	lea	rax, -128[rbp]	# tmp343,
	mov	QWORD PTR -192[rbp], rax	# %sfp, tmp343
.L175:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR -128[rbp]	# __dnew.4_135, MEM[(long unsigned int *)_300]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR -96[rbp]	# D.106041._M_dataplus._M_p, D.106041._M_dataplus._M_p
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR -88[rbp], rax	# D.106041._M_string_length, __dnew.4_135
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_137],
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	xor	ecx, ecx	#
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	r14, QWORD PTR -96[rbp]	# _66, D.106041._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rsi, QWORD PTR -192[rbp]	#, %sfp
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r13d, DWORD PTR [rax]	# _142, *_141
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	DWORD PTR [rax], ecx	# *_141,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	edx, 10	#,
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	rbx, rax	# _141, tmp355
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rdi, r14	#, _66
	call	__isoc23_strtol@PLT	#
	mov	r15, rax	# _143, tmp356
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	r14, QWORD PTR -128[rbp]	# _66, MEM[(char * *)_300]
	je	.L269	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	edx, DWORD PTR [rbx]	# _145, *_141
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	edx, 34	# _145,
	je	.L178	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	eax, 2147483648	# tmp234,
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	ecx, 4294967295	# tmp235,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	add	rax, r15	# tmp233, _143
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	rcx, rax	# tmp235, tmp233
	jb	.L178	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	DWORD PTR -184[rbp], r15d	# %sfp, _143
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	edx, edx	# _145
	jne	.L181	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r13d	# *_141, _142
.L181:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r12	#, tmp344
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_levels_aligned.cpp:22:     if (n <= 0) {
	test	r15d, r15d	# _143
	jle	.L270	#,
.L169:
# src/bfs_levels_aligned.cpp:31:     AlignedGraph graph(generate_graph(n, probability, seed));
	vmovsd	xmm0, QWORD PTR .LC22[rip]	#,
	mov	esi, DWORD PTR -184[rbp]	#, %sfp
	mov	edx, 42	#,
	mov	rdi, QWORD PTR -192[rbp]	#, %sfp
.LEHB4:
	call	_Z14generate_graphidj	#
.LEHE4:
# src/aligned_graph.hpp:34:         : n(graph.n),
	movsx	r12, DWORD PTR -128[rbp]	#, MEM[(const struct Graph &)_300].n
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	lea	rdi, -168[rbp]	# tmp251,
	mov	esi, 64	#,
# src/aligned_graph.hpp:16:     void* memory = nullptr;
	mov	QWORD PTR -168[rbp], 0	# memory,
# src/aligned_graph.hpp:36:               (static_cast<std::size_t>(n) + BFS_ALIGNMENT - 1)
	lea	r13, 63[r12]	# tmp250,
# src/aligned_graph.hpp:39:           adjacency(
	mov	rbx, r12	# _161, _158
# src/aligned_graph.hpp:34:         : n(graph.n),
	mov	DWORD PTR -180[rbp], r12d	# %sfp, _157
# src/aligned_graph.hpp:37:               / BFS_ALIGNMENT * BFS_ALIGNMENT
	and	r13, -64	# _160,
# src/aligned_graph.hpp:34:         : n(graph.n),
	mov	DWORD PTR -160[rbp], r12d	# graph.n, _157
# src/aligned_graph.hpp:39:           adjacency(
	imul	rbx, r13	# _161, _160
# src/aligned_graph.hpp:35:           stride(
	mov	QWORD PTR -152[rbp], r13	# graph.stride, _160
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	mov	rdx, rbx	#, _161
	call	posix_memalign@PLT	#
	mov	DWORD PTR -204[rbp], eax	# %sfp, visited_count
# src/aligned_graph.hpp:18:     if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
	test	eax, eax	# visited_count
	jne	.L258	#,
# src/aligned_graph.hpp:25:     );
	mov	rcx, QWORD PTR -168[rbp]	# memory.24_182, memory
# /usr/include/c++/13/tuple:201: 	: _M_head_impl(std::forward<_UHead>(__h)) { }
	mov	rax, QWORD PTR free@GOTPCREL[rip]	# tmp254,
# src/aligned_graph.hpp:25:     );
	mov	QWORD PTR -200[rbp], rcx	# %sfp, memory.24_182
# /usr/include/c++/13/tuple:201: 	: _M_head_impl(std::forward<_UHead>(__h)) { }
	mov	QWORD PTR -144[rbp], rax	# MEM[(struct _Head_base *)&graph + 16B]._M_head_impl, tmp254
	mov	QWORD PTR -136[rbp], rcx	# MEM[(struct _Head_base *)&graph + 24B]._M_head_impl, memory.24_182
# /usr/include/c++/13/bits/stl_algobase.h:1123:       if (__n <= 0)
	test	rbx, rbx	# _161
	je	.L189	#,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, rbx	#, _161
	xor	esi, esi	#
	mov	rdi, rcx	#, memory.24_182
	call	memset@PLT	#
.L189:
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	mov	edx, DWORD PTR -180[rbp]	#, %sfp
	test	edx, edx	#
	jle	.L193	#,
# /usr/include/c++/13/bits/stl_algobase.h:436: 	  if (__builtin_expect(_Num > 1, true))
	cmp	DWORD PTR -180[rbp], 1	# %sfp,
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	rsi, QWORD PTR -120[rbp]	# _154, MEM[(const struct vector *)_300].D.66764._M_impl.D.66103._M_start
# /usr/include/c++/13/bits/stl_algobase.h:436: 	  if (__builtin_expect(_Num > 1, true))
	je	.L190	#,
	mov	rdi, QWORD PTR -200[rbp]	# memory.24_182, %sfp
	mov	r15, rsi	# ivtmp.696, _154
	xor	ebx, ebx	# u
	mov	r14, rdi	# ivtmp.695, memory.24_182
	jmp	.L192	#
	.p2align 4,,10
	.p2align 3
.L271:
# src/aligned_graph.hpp:45:             std::copy_n(
	mov	rdi, r14	# _251, ivtmp.695
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	mov	rsi, r15	# _154, ivtmp.696
.L192:
# /usr/include/c++/13/bits/stl_algobase.h:437: 	    __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
	mov	rdx, r12	#, _158
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	inc	ebx	# u
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	add	r14, r13	# ivtmp.695, _160
	add	r15, r12	# ivtmp.696, _158
# /usr/include/c++/13/bits/stl_algobase.h:437: 	    __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
	call	memmove@PLT	#
# src/aligned_graph.hpp:44:         for (int u = 0; u < n; ++u) {
	cmp	DWORD PTR -180[rbp], ebx	# %sfp, u
	jne	.L271	#,
.L193:
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp260,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_levels_aligned.cpp:33:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
# src/bfs_levels_aligned.cpp:35:     std::vector<int> distance = bfs_levels_aligned(graph, start);
	mov	rdi, QWORD PTR -192[rbp]	#, %sfp
	lea	rsi, -160[rbp]	# tmp262,
	xor	edx, edx	#
# src/bfs_levels_aligned.cpp:33:     double start_time = omp_get_wtime();
	vmovq	r12, xmm0	# start_time, tmp360
.LEHB5:
# src/bfs_levels_aligned.cpp:35:     std::vector<int> distance = bfs_levels_aligned(graph, start);
	call	_Z18bfs_levels_alignedRK12AlignedGraphi	#
.LEHE5:
# src/bfs_levels_aligned.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_levels_aligned.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vmovq	xmm6, r12	# start_time, start_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rdx, QWORD PTR -120[rbp]	# _92, MEM[(int * const &)_300]
	mov	rcx, QWORD PTR -128[rbp]	# SR.218, MEM[(int * const &)_300]
# src/bfs_levels_aligned.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm5, xmm0, xmm6	# elapsed_time, tmp361, start_time
	vmovq	r15, xmm5	# elapsed_time, elapsed_time
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rcx, rdx	# SR.218, _92
	je	.L195	#,
	lea	r8, -4[rdx]	# tmp263,
	mov	rax, rcx	# ivtmp.688, SR.218
	sub	r8, rcx	# _138, SR.218
	mov	rsi, r8	# _139, _138
	shr	rsi, 2	# _139,
	lea	rdi, 1[rsi]	# niters.645,
	cmp	r8, 56	# _138,
	jbe	.L224	#,
	vpxor	xmm0, xmm0, xmm0	# vect___n_5.649
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm3, xmm3, xmm3	# tmp267
	vpternlogd	zmm1, zmm1, zmm1, 0xFF	# tmp269
	mov	r8, rdi	# bnd.646, niters.645
	shr	r8, 4	# bnd.646,
	sal	r8, 6	# tmp265,
	add	r8, rcx	# _305, SR.218
	.p2align 4,,10
	.p2align 3
.L197:
	vmovdqu32	zmm4, ZMMWORD PTR [rax]	# tmp415, MEM <vector(16) int> [(int &)_294]
	add	rax, 64	# ivtmp.688,
	vpcmpd	k1, zmm4, zmm3, 5	# mask__227.653, tmp415, tmp267,
	vmovdqa64	zmm2{k1}{z}, zmm1	# _306, mask__227.653,, tmp269
	kshiftrw	k1, k1, 8	# mask_patt_152.654, mask__227.653,
	vpsubq	zmm0, zmm0, zmm2	# vect__168.656, vect___n_5.649, _306
	vmovdqa64	zmm2{k1}{z}, zmm1	# _104, mask_patt_152.654,, tmp269
	vpsubq	zmm0, zmm0, zmm2	# vect___n_5.649, vect__168.656, _104
	cmp	rax, r8	# ivtmp.688, _305
	jne	.L197	#,
	vmovdqa	ymm1, ymm0	# tmp272, vect___n_5.649
	vextracti64x4	ymm0, zmm0, 0x1	# tmp273, vect___n_5.649
	mov	r8, rdi	# niters_vector_mult_vf.647, niters.645
	vpaddq	ymm0, ymm1, ymm0	# _279, tmp272, tmp273
	and	r8, -16	# niters_vector_mult_vf.647,
	and	edi, 15	# niters.645,
	vextracti64x2	xmm2, ymm0, 0x1	# tmp275, _279
	lea	rax, [rcx+r8*4]	# tmp.661,
	vpaddq	xmm1, xmm0, xmm2	# _282, tmp274, tmp275
	vpsrldq	xmm2, xmm1, 8	# tmp277, _282,
	vpaddq	xmm1, xmm1, xmm2	# tmp278, _282, tmp277
	vmovq	rbx, xmm1	# stmp__188.670, tmp278
	je	.L198	#,
.L196:
	sub	rsi, r8	# _295, niters_vector_mult_vf.647
	lea	rdi, 1[rsi]	# niters.658,
	cmp	rsi, 6	# _295,
	jbe	.L202	#,
# /usr/include/c++/13/bits/predefined_ops.h:318: 	{ return bool(_M_pred(*__it)); }
	vmovdqu	ymm1, YMMWORD PTR [rcx+r8*4]	# vect__180.665, MEM <vector(8) int> [(int &)vectp.664_321]
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm2, xmm2, xmm2	# tmp282
	mov	rsi, rdi	# niters_vector_mult_vf.660, niters.658
	and	rsi, -8	# niters_vector_mult_vf.660,
	and	edi, 7	# niters.658,
	vpcmpd	k1, ymm1, ymm2, 5	# mask__261.666, vect__180.665, tmp282,
	vpcmpeqd	ymm1, ymm1, ymm1	# tmp284
	lea	rax, [rax+rsi*4]	# tmp.661,
	vmovdqa64	ymm2{k1}{z}, ymm1	# _99, mask__261.666,, tmp284
	kshiftrb	k1, k1, 4	# mask_patt_12.667, mask__261.666,
	vpsubq	ymm0, ymm0, ymm2	# vect__188.669, _279, _99
	vmovdqa64	ymm2{k1}{z}, ymm1	# _206, mask_patt_12.667,, tmp284
	vpsubq	ymm0, ymm0, ymm2	# vect__188.669, vect__188.669, _206
	vmovdqa	xmm1, xmm0	# tmp287, vect__188.669
	vextracti64x2	xmm0, ymm0, 0x1	# tmp288, vect__188.669
	vpaddq	xmm0, xmm1, xmm0	# _339, tmp287, tmp288
	vpsrldq	xmm1, xmm0, 8	# tmp290, _339,
	vpaddq	xmm0, xmm0, xmm1	# tmp291, _339, tmp290
	vmovq	rbx, xmm0	# stmp__188.670, tmp291
	je	.L198	#,
	.p2align 4,,10
	.p2align 3
.L202:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# MEM[(int &)_318],
	adc	rbx, 0	# stmp__188.670,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	add	rax, 4	# ivtmp.683,
	cmp	rdx, rax	# _92, ivtmp.683
	jne	.L202	#,
.L198:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rcx]	# _129,
# src/bfs_levels_aligned.cpp:43:     );
	mov	DWORD PTR -204[rbp], ebx	# %sfp, stmp__188.670
# src/bfs_levels_aligned.cpp:48:     );
	mov	edi, DWORD PTR [rcx]	# prephitmp_80, *_91
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rdx, rax	# _92, _129
	je	.L259	#,
	.p2align 4,,10
	.p2align 3
.L205:
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	esi, DWORD PTR [rax]	# _43, MEM[(int &)_256]
# /usr/include/c++/13/bits/stl_algo.h:5715: 	if (__comp(__result, __first))
	cmp	esi, edi	# _43, prephitmp_80
	jle	.L204	#,
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edi, esi	# prephitmp_80, _43
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	rcx, rax	# SR.218, ivtmp.678
.L204:
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.678,
	cmp	rax, rdx	# ivtmp.678, _92
	jne	.L205	#,
.L259:
	vzeroupper
.L195:
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	lea	r12, _ZSt4cout[rip]	# tmp342,
	lea	rsi, .LC23[rip]	# tmp295,
# src/bfs_levels_aligned.cpp:48:     );
	mov	ebx, DWORD PTR [rcx]	# max_distance, *SR.218_84
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	rdi, r12	#, tmp342
.LEHB6:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, DWORD PTR -184[rbp]	#, %sfp
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	rdi, rax	# _46, tmp362
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _48, tmp363
# src/bfs_levels_aligned.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_levels_aligned.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	lea	rsi, .LC24[rip]	# tmp297,
	mov	rdi, r12	#, tmp342
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_levels_aligned.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, DWORD PTR -204[rbp]	#, %sfp
# src/bfs_levels_aligned.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	rdi, rax	# _51, tmp364
# src/bfs_levels_aligned.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _53, tmp365
# src/bfs_levels_aligned.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_levels_aligned.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	lea	rsi, .LC25[rip]	# tmp299,
	mov	rdi, r12	#, tmp342
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _56, tmp366
# src/bfs_levels_aligned.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, ebx	#, max_distance
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _58, tmp367
# src/bfs_levels_aligned.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rax, QWORD PTR _ZSt4cout[rip]	# cout._vptr.basic_ostream, cout._vptr.basic_ostream
# src/bfs_levels_aligned.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC26[rip]	# tmp308,
	mov	rdi, r12	#, tmp342
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rdx, QWORD PTR -24[rax]	# _96, MEM[(long int *)_93 + -24B]
	add	rdx, r12	# _96, tmp342
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rdx]	# tmp305, _96->_M_flags
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	QWORD PTR 8[rdx], 9	# _96->_M_precision,
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	and	eax, -261	# tmp305,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp307,
	mov	DWORD PTR 24[rdx], eax	# MEM[(_Ios_Fmtflags &)_96 + 24], tmp307
# src/bfs_levels_aligned.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _61, tmp368
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovq	xmm0, r15	#, elapsed_time
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _97, tmp369
# src/bfs_levels_aligned.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC27[rip]	# tmp310,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_levels_aligned.cpp:57:     std::cout << "Шаг строки: " << graph.stride << " байт\n";
	lea	rsi, .LC28[rip]	# tmp311,
	mov	rdi, r12	#, tmp342
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _64, tmp370
# /usr/include/c++/13/ostream:173:       { return _M_insert(__n); }
	mov	rsi, r13	#, _160
	call	_ZNSo9_M_insertImEERSoT_@PLT	#
	mov	rdi, rax	# _98, tmp371
# src/bfs_levels_aligned.cpp:57:     std::cout << "Шаг строки: " << graph.stride << " байт\n";
	lea	rsi, .LC29[rip]	# tmp313,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# src/bfs_levels_aligned.cpp:61:     for (int u = 0; u < graph.n; ++u) {
	mov	eax, DWORD PTR -180[rbp]	#, %sfp
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC30[rip]	# tmp317,
	mov	rdi, r12	#, tmp342
# src/bfs_levels_aligned.cpp:61:     for (int u = 0; u < graph.n; ++u) {
	test	eax, eax	#
	jle	.L208	#,
# src/bfs_levels_aligned.cpp:62:         if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
	test	BYTE PTR -200[rbp], 63	# %sfp,
	jne	.L272	#,
.L208:
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _70, tmp374
	mov	ebx, 1	# rows_aligned,
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC17[rip]	# iftmp.1_15,
.L207:
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _72, tmp375
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
.LEHE6:
# src/bfs_levels_aligned.cpp:76: }
	mov	rdi, QWORD PTR -192[rbp]	#, %sfp
# src/bfs_levels_aligned.cpp:71:     if (!rows_aligned) {
	xor	ebx, 1	# tmp321,
	movzx	ebx, bl	# <retval>, tmp321
# src/bfs_levels_aligned.cpp:76: }
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	mov	rax, QWORD PTR -200[rbp]	# memory.24_182, %sfp
	test	rax, rax	# memory.24_182
	je	.L168	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, rax	#, memory.24_182
	call	free@PLT	#
.L168:
# src/bfs_levels_aligned.cpp:76: }
	mov	rax, QWORD PTR -56[rbp]	# tmp394, D.118023
	sub	rax, QWORD PTR fs:40	# tmp394, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L263	#,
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
.L222:
	.cfi_restore_state
	lea	rax, -128[rbp]	# tmp343,
# src/bfs_levels_aligned.cpp:11:     int n = 5000;
	mov	DWORD PTR -184[rbp], 5000	# %sfp,
	mov	QWORD PTR -192[rbp], rax	# %sfp, tmp343
	jmp	.L169	#
.L190:
# /usr/include/c++/13/bits/stl_algobase.h:398: 	{ *__to = *__from; }
	movzx	eax, BYTE PTR [rsi]	# _198, MEM[(const unsigned char *)pretmp_134]
	mov	rcx, QWORD PTR -200[rbp]	# memory.24_182, %sfp
	mov	BYTE PTR [rcx], al	# MEM[(unsigned char *)memory.24_182], _198
	jmp	.L193	#
.L268:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	rax, -128[rbp]	# tmp343,
	xor	edx, edx	#
	mov	rdi, r12	#, tmp344
	mov	rsi, rax	#, tmp343
	mov	QWORD PTR -192[rbp], rax	# %sfp, tmp343
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE7:
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR -96[rbp], rax	# D.106041._M_dataplus._M_p, _132
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	rdi, rax	# _132, tmp354
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR -128[rbp]	# MEM[(long unsigned int *)_300], MEM[(long unsigned int *)_300]
	mov	QWORD PTR -80[rbp], rax	# D.106041.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_300]
.L173:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp219
	mov	rsi, r13	#, _2
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L175	#
.L174:
	lea	rax, -128[rbp]	# tmp343,
	mov	QWORD PTR -192[rbp], rax	# %sfp, tmp343
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rbx, rbx	# tmp219
	je	.L175	#,
	mov	rdi, r14	# _132, _132
	jmp	.L173	#
.L270:
# src/bfs_levels_aligned.cpp:23:         std::cerr << "Количество вершин должно быть положительным\n";
	lea	rsi, .LC21[rip]	# tmp246,
	lea	rdi, _ZSt4cerr[rip]	# tmp247,
.LEHB8:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE8:
.L186:
# src/bfs_levels_aligned.cpp:24:         return 1;
	mov	ebx, 1	# <retval>,
	jmp	.L168	#
.L224:
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	vpxor	xmm0, xmm0, xmm0	# _279
	xor	r8d, r8d	# niters_vector_mult_vf.647
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	xor	ebx, ebx	# stmp__188.670
	jmp	.L196	#
.L272:
.LEHB9:
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE9:
	mov	rdi, rax	# _70, tmp373
	xor	ebx, ebx	# rows_aligned
# src/bfs_levels_aligned.cpp:69:               << (rows_aligned ? "Да" : "Нет") << '\n';
	lea	rsi, .LC18[rip]	# iftmp.1_15,
	jmp	.L207	#
.L178:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp388, D.118023
	sub	rax, QWORD PTR fs:40	# tmp388, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L263	#,
	lea	rdi, .LC20[rip]	# tmp237,
.LEHB10:
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE10:
.L267:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR -56[rbp]	# tmp386, D.118023
	sub	rax, QWORD PTR fs:40	# tmp386, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L263	#,
	lea	rdi, .LC19[rip]	# tmp217,
.LEHB11:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.LEHE11:
.L263:
# src/bfs_levels_aligned.cpp:76: }
	call	__stack_chk_fail@PLT	#
.L269:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp387, D.118023
	sub	rax, QWORD PTR fs:40	# tmp387, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L263	#,
	lea	rdi, .LC20[rip]	# tmp232,
.LEHB12:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.LEHE12:
.L233:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	r15, rax	# tmp240, tmp357
	mov	r14, rdx	# tmp242, tmp358
	jmp	.L183	#
.L228:
	endbr64	
# src/bfs_levels_aligned.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp244, tmp376
	mov	r14, rdx	# tmp245, tmp377
	vzeroupper
	jmp	.L185	#
.L231:
	endbr64	
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	mov	rbx, rax	# tmp334, tmp381
	vzeroupper
	jmp	.L218	#
.L232:
	endbr64	
# src/bfs_levels_aligned.cpp:76: }
	mov	rbx, rax	# tmp335, tmp380
	jmp	.L217	#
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
	.uleb128 .L231-.LFB5365
	.uleb128 0
	.uleb128 .LEHB6-.LFB5365
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L232-.LFB5365
	.uleb128 0
	.uleb128 .LEHB7-.LFB5365
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L228-.LFB5365
	.uleb128 0x1
	.uleb128 .LEHB8-.LFB5365
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB5365
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L232-.LFB5365
	.uleb128 0
	.uleb128 .LEHB10-.LFB5365
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L233-.LFB5365
	.uleb128 0x3
	.uleb128 .LEHB11-.LFB5365
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L228-.LFB5365
	.uleb128 0x1
	.uleb128 .LEHB12-.LFB5365
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L233-.LFB5365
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
.L258:
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	.cfi_escape 0x10,0x6,0x2,0x76,0
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	mov	rax, QWORD PTR -56[rbp]	# tmp389, D.118023
	sub	rax, QWORD PTR fs:40	# tmp389, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L264	#,
.LEHB13:
	call	_Z22allocate_aligned_bytesm.part.0	#
.LEHE13:
.L183:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	cmp	DWORD PTR [rbx], 0	# *_141,
	jne	.L184	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r13d	# *_141, _142
.L184:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r12	#, tmp344
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, r15	# tmp244, tmp240
.L185:
# src/bfs_levels_aligned.cpp:16:         } catch (const std::exception&) {
	dec	r14	# tmp245
	jne	.L273	#,
# src/bfs_levels_aligned.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# src/bfs_levels_aligned.cpp:17:             std::cerr << "Некорректное количество вершин\n";
	lea	rsi, .LC31[rip]	# tmp325,
	lea	rdi, _ZSt4cerr[rip]	# tmp326,
.LEHB14:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE14:
# src/bfs_levels_aligned.cpp:19:         }
	call	__cxa_end_catch@PLT	#
	jmp	.L186	#
.L217:
# src/bfs_levels_aligned.cpp:76: }
	mov	rdi, QWORD PTR -192[rbp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L218:
# /usr/include/c++/13/bits/unique_ptr.h:403: 	if (__ptr != nullptr)
	cmp	QWORD PTR -200[rbp], 0	# %sfp,
	je	.L219	#,
# /usr/include/c++/13/bits/unique_ptr.h:404: 	  get_deleter()(std::move(__ptr));
	mov	rdi, QWORD PTR -200[rbp]	#, %sfp
	call	free@PLT	#
.L219:
	mov	rax, QWORD PTR -56[rbp]	# tmp393, D.118023
	sub	rax, QWORD PTR fs:40	# tmp393, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L264	#,
.L220:
	mov	rdi, rbx	#, tmp334
.L265:
.LEHB15:
	call	_Unwind_Resume@PLT	#
.LEHE15:
.L230:
	endbr64	
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp330,
	mov	rbx, rax	# tmp331, tmp379
	vzeroupper
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR -56[rbp]	# tmp392, D.118023
	sub	rax, QWORD PTR fs:40	# tmp392, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L220	#,
.L264:
	call	__stack_chk_fail@PLT	#
.L273:
	mov	rax, QWORD PTR -56[rbp]	# tmp390, D.118023
	sub	rax, QWORD PTR fs:40	# tmp390, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L265	#,
	jmp	.L264	#
.L229:
	endbr64	
# src/bfs_levels_aligned.cpp:19:         }
	mov	rbx, rax	# tmp327, tmp378
	vzeroupper
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR -56[rbp]	# tmp391, D.118023
	sub	rax, QWORD PTR fs:40	# tmp391, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L220	#,
	jmp	.L264	#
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
	.uleb128 .LEHB13-.LCOLDB32
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L230-.LCOLDB32
	.uleb128 0
	.uleb128 .LEHB14-.LCOLDB32
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L229-.LCOLDB32
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB32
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
.LCOLDE32:
	.section	.text.startup
.LHOTE32:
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
