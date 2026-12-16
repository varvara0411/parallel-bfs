	.file	"bfs_levels.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -mprefer-vector-width=512 -masm=intel -O2 -std=c++17 -ftree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.p2align 4
	.type	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, @function
_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0:
.LFB5712:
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
	je	.L2	#,
# /usr/include/c++/13/ostream:573: 	return __ostream_insert(__out, &__c, 1);
	lea	rsi, 12[rsp]	# tmp94,
	mov	edx, 1	#,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.L4:
# /usr/include/c++/13/ostream:576:     }
	add	rsp, 24	#,
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret	
.L2:
	.cfi_restore_state
# /usr/include/c++/13/ostream:574:       __out.put(__c);
	movsx	esi, BYTE PTR 12[rsp]	# __c, __c
	call	_ZNSo3putEc@PLT	#
# /usr/include/c++/13/ostream:575:       return __out;
	jmp	.L4	#
	.cfi_endproc
.LFE5712:
	.size	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, .-_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0
	.section	.text._ZNSt6vectorIhSaIhEED2Ev,"axG",@progbits,_ZNSt6vectorIhSaIhEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIhSaIhEED2Ev
	.type	_ZNSt6vectorIhSaIhEED2Ev, @function
_ZNSt6vectorIhSaIhEED2Ev:
.LFB5113:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rax, QWORD PTR [rdi]	# _10, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _10
	je	.L9	#,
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
.L9:
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	ret	
	.cfi_endproc
.LFE5113:
	.size	_ZNSt6vectorIhSaIhEED2Ev, .-_ZNSt6vectorIhSaIhEED2Ev
	.weak	_ZNSt6vectorIhSaIhEED1Ev
	.set	_ZNSt6vectorIhSaIhEED1Ev,_ZNSt6vectorIhSaIhEED2Ev
	.section	.text._ZNSt6vectorIiSaIiEED2Ev,"axG",@progbits,_ZNSt6vectorIiSaIiEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEED2Ev
	.type	_ZNSt6vectorIiSaIiEED2Ev, @function
_ZNSt6vectorIiSaIiEED2Ev:
.LFB5137:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rax, QWORD PTR [rdi]	# _10, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _10
	je	.L12	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.71854._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	jmp	_ZdlPvm@PLT	#
	.p2align 4,,10
	.p2align 3
.L12:
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	ret	
	.cfi_endproc
.LFE5137:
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
.LFB5145:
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
	jne	.L24	#,
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rdx, QWORD PTR [rdi]	# _19, MEM[(const struct vector *)this_15(D)].D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rax, QWORD PTR 16[rdi]	# tmp109, MEM[(const struct vector *)this_15(D)].D.72515._M_impl.D.71854._M_end_of_storage
	mov	rbx, rdi	# this, tmp121
	sub	rax, rdx	# tmp109, _19
	sar	rax, 2	# tmp112,
# /usr/include/c++/13/bits/vector.tcc:72:       if (this->capacity() < __n)
	cmp	rax, rsi	# tmp112, __n
	jb	.L25	#,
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
.L25:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	r13, QWORD PTR 8[rdi]	# _31, MEM[(const struct vector *)this_15(D)].D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbp, 0[0+rsi*4]	# _42,
	mov	rdi, rbp	#, _42
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	sub	r13, rdx	# _31, _19
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/vector.tcc:80: 	      _S_relocate(this->_M_impl._M_start, this->_M_impl._M_finish,
	mov	r14, QWORD PTR [rbx]	# _3, this_15(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rdx, QWORD PTR 8[rbx]	# _27, this_15(D)->D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	r12, rax	# _43, tmp123
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	rdx, r14	# _27, _3
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _27
	jg	.L26	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _3
	jne	.L27	#,
.L18:
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp119, _43
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vmovq	xmm1, r12	# _43, _43
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp120, _42
	mov	QWORD PTR 16[rbx], r12	# this_15(D)->D.72515._M_impl.D.71854._M_end_of_storage, tmp120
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
.L26:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, r14	#, _3
	mov	rdi, rax	#, _43
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _11, _3
.L17:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r14	#, _3
	call	_ZdlPvm@PLT	#
	jmp	.L18	#
	.p2align 4,,10
	.p2align 3
.L27:
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _11, this_15(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _11, _3
	jmp	.L17	#
.L24:
# /usr/include/c++/13/bits/vector.tcc:71: 	__throw_length_error(__N("vector::reserve"));
	lea	rdi, .LC0[rip]	# tmp108,
	call	_ZSt20__throw_length_errorPKc@PLT	#
	.cfi_endproc
.LFE5145:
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
.LFB5387:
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
	je	.L51	#,
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, rsi	# _97, __position
	mov	rbp, rdi	# this, tmp150
	mov	r14, rsi	# __position, tmp151
	sub	r15, r13	# _97, _48
# /usr/include/c++/13/bits/stl_algobase.h:262:       if (__a < __b)
	cmp	r13, r12	# _48, _49
	je	.L52	#,
# /usr/include/c++/13/bits/stl_vector.h:1901: 	const size_type __len = size() + (std::max)(size(), __n);
	lea	rcx, [rax+rax]	# __len,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	cmp	rcx, rax	# __len, tmp125
	jb	.L43	#,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rcx, rcx	# __len
	jne	.L53	#,
	xor	ebx, ebx	# _83
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	edi, edi	# iftmp.32_26
.L34:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	eax, DWORD PTR [rdx]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	rcx, 4[rdi+r15]	# _91,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	r12, r14	# _92, __position
	vmovq	xmm1, rdi	# iftmp.32_26, iftmp.32_26
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rdi+r15], eax	# *_3, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	lea	rax, [rcx+r12]	# tmp135,
	vpinsrq	xmm0, xmm1, rax, 1	# _55, iftmp.32_26, tmp135
	vmovdqa	XMMWORD PTR [rsp], xmm0	# %sfp, _55
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r15, r15	# _97
	jg	.L54	#,
	test	r12, r12	# _92
	jle	.L38	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r12	#, _92
	mov	rsi, r14	#, __position
	mov	rdi, rcx	#, _91
	call	memcpy@PLT	#
.L38:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _48
	jne	.L37	#,
.L40:
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	mov	QWORD PTR 16[rbp], rbx	# this_19(D)->D.72515._M_impl.D.71854._M_end_of_storage, _83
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
.L43:
	.cfi_restore_state
	movabs	rbx, 9223372036854775804	# prephitmp_61,
.L33:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rbx	#, prephitmp_61
	mov	QWORD PTR [rsp], rdx	# %sfp, __args#0
	call	_Znwm@PLT	#
	mov	rdx, QWORD PTR [rsp]	# __args#0, %sfp
	mov	rdi, rax	# iftmp.32_26, tmp153
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	add	rbx, rax	# _83, iftmp.32_26
	jmp	.L34	#
	.p2align 4,,10
	.p2align 3
.L54:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r15	#, _97
	mov	rsi, r13	#, _48
	mov	QWORD PTR 24[rsp], rcx	# %sfp, _91
	call	memmove@PLT	#
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r12, r12	# _92
	jg	.L55	#,
.L37:
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.72515._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L40	#
	.p2align 4,,10
	.p2align 3
.L52:
	add	rax, 1	# tmp128,
	jc	.L43	#,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rcx, 2305843009213693951	# tmp157,
	cmp	rax, rcx	# tmp128, tmp157
	mov	rbx, rcx	# tmp157, tmp157
	cmovbe	rbx, rax	# tmp128,, tmp157
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# prephitmp_61,
	jmp	.L33	#
	.p2align 4,,10
	.p2align 3
.L55:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	mov	rsi, r14	#, __position
	mov	rdx, r12	#, _92
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _13, this_19(D)->D.72515._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _13, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L40	#
.L53:
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rax, 2305843009213693951	# tmp156,
	cmp	rcx, rax	# __len, tmp156
	cmova	rcx, rax	# __len,, tmp130, tmp156
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rcx*4]	# prephitmp_61,
	jmp	.L33	#
.L51:
# /usr/include/c++/13/bits/stl_vector.h:1899: 	  __throw_length_error(__N(__s));
	lea	rdi, .LC1[rip]	# tmp127,
	call	_ZSt20__throw_length_errorPKc@PLT	#
	.cfi_endproc
.LFE5387:
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata._Z10bfs_levelsRK5Graphi.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._Z10bfs_levelsRK5Graphi,"axG",@progbits,_Z10bfs_levelsRK5Graphi,comdat
	.p2align 4
	.weak	_Z10bfs_levelsRK5Graphi
	.type	_Z10bfs_levelsRK5Graphi, @function
_Z10bfs_levelsRK5Graphi:
.LFB3880:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA3880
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
	sub	rsp, 256	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	QWORD PTR 120[rsp], rdi	# %sfp, tmp284
# src/bfs_levels.hpp:9:     std::vector<int> distance(graph.n, -1);
	movsx	rbx, DWORD PTR [rsi]	# _2, graph_36(D)->n
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	DWORD PTR 140[rsp], edx	# start, start
	mov	rax, QWORD PTR fs:40	# tmp291, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 248[rsp], rax	# D.106968, tmp291
	xor	eax, eax	# tmp291
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rbx	# tmp292, _2
	shr	rax, 61	# tmp292,
	jne	.L132	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	rax, QWORD PTR 120[rsp]	# <retval>, %sfp
	vpxor	xmm0, xmm0, xmm0	# tmp201
	mov	r14, rsi	# graph, tmp285
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rax], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR [rax], xmm0	# MEM <vector(2) long unsigned int> [(int * *)distance_37(D)], tmp201
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rbx, rbx	# _2
	je	.L133	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# _137,
	mov	rdi, rbx	#, _137
.LEHB0:
	call	_Znwm@PLT	#
.LEHE0:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	r15, QWORD PTR 120[rsp]	# <retval>, %sfp
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	esi, 255	#,
	mov	rdx, rbx	#, _137
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r12, [rax+rbx]	# _58,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp202, tmp286
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r15], rax	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start, tmp202
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r15], r12	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage, _58
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	call	memset@PLT	#
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	movsx	rsi, DWORD PTR [r14]	#, graph_36(D)->n
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	vpxor	xmm0, xmm0, xmm0	# tmp201
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[r15], r12	# distance_37(D)->D.72515._M_impl.D.71854._M_finish, _58
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	test	esi, esi	# pretmp_224
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	QWORD PTR 24[rsp], rsi	# %sfp, prephitmp_191
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	js	.L134	#,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	r15, QWORD PTR 24[rsp]	# prephitmp_191, %sfp
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR 168[rsp], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)&candidates + 8B], tmp201
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	r15, r15	# prephitmp_191
	je	.L60	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, r15	#, prephitmp_191
.LEHB1:
	call	_Znwm@PLT	#
.LEHE1:
	mov	rbx, rax	# iftmp.14_94, tmp287
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 160[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start, iftmp.14_94
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	rax, [rax+r15]	# _155,
	mov	rdx, r15	# prephitmp_191, prephitmp_191
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdi, rbx	#, iftmp.14_94
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 40[rsp], rax	# %sfp, _155
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 176[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage, _155
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	movsx	rsi, DWORD PTR [r14]	# prephitmp_130, graph_36(D)->n
.L63:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	rax, QWORD PTR 40[rsp]	# _155, %sfp
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp212
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	lea	rdi, 192[rsp]	# tmp274,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 208[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
	mov	QWORD PTR 240[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 168[rsp], rax	# candidates.D.66764._M_impl.D.66103._M_finish, _155
	lea	rax, 224[rsp]	# tmp276,
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	mov	QWORD PTR 8[rsp], rdi	# %sfp, tmp274
	mov	QWORD PTR 16[rsp], rax	# %sfp, tmp276
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp212
	vmovdqa	XMMWORD PTR 224[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&next], tmp212
.LEHB2:
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:17:     next.reserve(graph.n);
	lea	rax, 224[rsp]	# tmp276,
	movsx	rsi, DWORD PTR [r14]	# graph_36(D)->n, graph_36(D)->n
	mov	rdi, rax	#, tmp276
	mov	QWORD PTR 16[rsp], rax	# %sfp, tmp276
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	rsi, QWORD PTR 120[rsp]	# <retval>, %sfp
# src/bfs_levels.hpp:19:     distance[start] = 0;
	movsx	rcx, DWORD PTR 140[rsp]	#, start
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	rdx, QWORD PTR [rsi]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 200[rsp]	# _162, frontier.D.72515._M_impl.D.71854._M_finish
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	DWORD PTR [rdx+rcx*4], 0	# *_64,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 208[rsp]	# _162, frontier.D.72515._M_impl.D.71854._M_end_of_storage
	je	.L64	#,
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	lea	r13, 4[rsi]	# prephitmp_95,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ecx	# *_162, start.21_9
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	mov	QWORD PTR 200[rsp], r13	# frontier.D.72515._M_impl.D.71854._M_finish, prephitmp_95
.L67:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rax, QWORD PTR 192[rsp]	# prephitmp_113, MEM[(const int * const &)&frontier]
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r11, QWORD PTR 240[rsp]	# prephitmp_120, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r10, QWORD PTR 224[rsp]	# prephitmp_126, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	QWORD PTR 128[rsp], rax	# %sfp, prephitmp_113
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	r13, rax	# prephitmp_95, prephitmp_113
	je	.L65	#,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rax, QWORD PTR 40[rsp]	# tmp283, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	mov	r15, QWORD PTR 232[rsp]	# prephitmp_5, next.D.72515._M_impl.D.71854._M_finish
	mov	DWORD PTR 100[rsp], 0	# %sfp,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	sub	rax, rbx	# tmp283, iftmp.14_94
	mov	QWORD PTR 32[rsp], rax	# %sfp, tmp283
	.p2align 4,,10
	.p2align 3
.L66:
	vmovq	xmm4, QWORD PTR 128[rsp]	# prephitmp_113, %sfp
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	mov	rax, QWORD PTR 40[rsp]	# _155, %sfp
	vpinsrq	xmm3, xmm4, r13, 1	# _274, prephitmp_113, prephitmp_95
	vmovdqa	XMMWORD PTR 80[rsp], xmm3	# %sfp, _274
	cmp	rbx, rax	# iftmp.14_94, _155
	je	.L91	#,
	mov	QWORD PTR 104[rsp], r10	# %sfp, prephitmp_126
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, QWORD PTR 32[rsp]	#, %sfp
	xor	esi, esi	#
	mov	rdi, rbx	#, iftmp.14_94
	mov	QWORD PTR 112[rsp], r11	# %sfp, prephitmp_120
	vzeroupper
	call	memset@PLT	#
	mov	r10, QWORD PTR 104[rsp]	# prephitmp_126, %sfp
	mov	r11, QWORD PTR 112[rsp]	# prephitmp_120, %sfp
.L91:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	mov	rax, QWORD PTR 128[rsp]	# prephitmp_113, %sfp
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR [r14]	# pretmp_44, graph_36(D)->n
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	cmp	r13, rax	# prephitmp_95, prephitmp_113
	je	.L74	#,
	mov	r8d, ecx	# bnd.376, pretmp_44
	mov	eax, ecx	# _225, pretmp_44
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	r9, QWORD PTR 8[r14]	# _81, MEM[(const struct vector *)graph_36(D) + 8B].D.66764._M_impl.D.66103._M_start
	mov	rsi, QWORD PTR 128[rsp]	# ivtmp.449, %sfp
	shr	r8d, 6	#,
	and	eax, -64	# _225,
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rdx, ecx	# _84, pretmp_44
	sal	r8, 6	# _13,
	mov	r12d, eax	# _225, _225
.L73:
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# pretmp_44
	jle	.L71	#,
	lea	edi, -1[rcx]	# _206,
	mov	QWORD PTR 48[rsp], r14	# %sfp, graph
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rax, DWORD PTR [rsi]	# MEM[(int &)_146], MEM[(int &)_146]
	mov	r14d, r12d	# _225, _225
	mov	DWORD PTR 136[rsp], edi	# %sfp, _206
	mov	edi, ecx	# niters.388, pretmp_44
	sub	edi, r12d	# niters.388, _225
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	imul	rax, rdx	# _59, _84
	mov	QWORD PTR 72[rsp], r15	# %sfp, prephitmp_5
	mov	DWORD PTR 112[rsp], edi	# %sfp, niters.388
	dec	edi	# tmp281
	mov	r12d, DWORD PTR 136[rsp]	# _206, %sfp
	mov	DWORD PTR 104[rsp], edi	# %sfp, tmp281
	mov	QWORD PTR 64[rsp], r11	# %sfp, prephitmp_120
	mov	QWORD PTR 56[rsp], r10	# %sfp, prephitmp_126
	cmp	r12d, 30	# _206,
	jbe	.L99	#,
	.p2align 4,,10
	.p2align 3
.L136:
	lea	rdi, 1[r9+rax]	# tmp232,
	mov	r10, rbx	# tmp233, iftmp.14_94
	sub	r10, rdi	# tmp233, tmp232
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	xor	edi, edi	# ivtmp.424
	cmp	r10, 62	# tmp233,
	ja	.L135	#,
.L75:
	add	rax, r9	# tmp277, _81
	.p2align 4,,10
	.p2align 3
.L83:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r10d, BYTE PTR [rax+rdi]	# MEM[(const uint8_t *)_233 + ivtmp.424_104 * 1], MEM[(const uint8_t *)_233 + ivtmp.424_104 * 1]
	or	BYTE PTR [rbx+rdi], r10b	# MEM[(value_type &)iftmp.14_94 + ivtmp.424_104 * 1], MEM[(const uint8_t *)_233 + ivtmp.424_104 * 1]
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	rdi	# ivtmp.424
	cmp	rdx, rdi	# _84, ivtmp.424
	jne	.L83	#,
.L84:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rsi, 4	# ivtmp.449,
	cmp	r13, rsi	# prephitmp_95, ivtmp.449
	je	.L127	#,
.L137:
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rax, DWORD PTR [rsi]	# MEM[(int &)_80], MEM[(int &)_80]
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	imul	rax, rdx	# _59, _84
	cmp	r12d, 30	# _206,
	ja	.L136	#,
.L99:
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	xor	edi, edi	# ivtmp.424
	jmp	.L75	#
	.p2align 4,,10
	.p2align 3
.L135:
	cmp	r12d, 62	# _206,
	jbe	.L101	#,
	add	rax, r9	# tmp277, _81
	.p2align 4,,10
	.p2align 3
.L77:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	vmovdqu8	zmm1, ZMMWORD PTR [rax+rdi]	# tmp386, MEM <const vector(64) unsigned char> [(const uint8_t *)vectp.383_144 + ivtmp.440_87 * 1]
	vporq	zmm0, zmm1, ZMMWORD PTR [rbx+rdi]	# vect__15.385, tmp386, MEM <vector(64) unsigned char> [(value_type &)iftmp.14_94 + ivtmp.440_87 * 1]
	vmovdqu8	ZMMWORD PTR [rbx+rdi], zmm0	# MEM <vector(64) unsigned char> [(value_type &)iftmp.14_94 + ivtmp.440_87 * 1], vect__15.385
	add	rdi, 64	# ivtmp.440,
	cmp	rdi, r8	# ivtmp.440, _13
	jne	.L77	#,
	cmp	r14d, ecx	# _225, pretmp_44
	je	.L84	#,
	cmp	DWORD PTR 104[rsp], 30	# %sfp,
	mov	r11d, DWORD PTR 112[rsp]	# niters.388, %sfp
	jbe	.L102	#,
	mov	edi, r14d	#, _225
	mov	r15d, r14d	# v, _225
.L76:
	vmovdqu8	ymm2, YMMWORD PTR [rax+rdi]	# tmp388, MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.396_288]
	lea	r10, [rbx+rdi]	# vectp_iftmp.393,
	mov	edi, r11d	# niters_vector_mult_vf.390, niters.388
	and	edi, -32	# niters_vector_mult_vf.390,
	vpor	ymm0, ymm2, YMMWORD PTR [r10]	# vect__89.398, tmp388, MEM <vector(32) unsigned char> [(value_type &)vectp_iftmp.393_283]
	add	edi, r15d	# tmp.391, v
	and	r11d, 31	# niters.388,
	vmovdqu8	YMMWORD PTR [r10], ymm0	# MEM <vector(32) unsigned char> [(value_type &)vectp_iftmp.393_283], vect__89.398
	je	.L84	#,
.L80:
	movsx	rdi, edi	# ivtmp.431, tmp.391
	.p2align 4,,10
	.p2align 3
.L82:
	movzx	r10d, BYTE PTR [rax+rdi]	# MEM[(const uint8_t *)_300 + ivtmp.431_215 * 1], MEM[(const uint8_t *)_300 + ivtmp.431_215 * 1]
	or	BYTE PTR [rbx+rdi], r10b	# MEM[(value_type &)iftmp.14_94 + ivtmp.431_215 * 1], MEM[(const uint8_t *)_300 + ivtmp.431_215 * 1]
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	rdi	# ivtmp.431
	cmp	ecx, edi	# pretmp_44, ivtmp.431
	jg	.L82	#,
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rsi, 4	# ivtmp.449,
	cmp	r13, rsi	# prephitmp_95, ivtmp.449
	jne	.L137	#,
.L127:
	mov	r15, QWORD PTR 72[rsp]	# prephitmp_5, %sfp
	mov	r11, QWORD PTR 64[rsp]	# prephitmp_120, %sfp
	mov	r10, QWORD PTR 56[rsp]	# prephitmp_126, %sfp
	mov	r14, QWORD PTR 48[rsp]	# graph, %sfp
.L74:
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	r15, r10	# prephitmp_5, prephitmp_126
	je	.L70	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 232[rsp], r10	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_126
.L70:
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 100[rsp]	# %sfp
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], 0	# v,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# pretmp_44
	jle	.L85	#,
	xor	r12d, r12d	# ivtmp.417
	.p2align 4,,10
	.p2align 3
.L88:
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR [rbx+r12], 0	# MEM[(value_type &)iftmp.14_94 + ivtmp.417_118 * 1],
	mov	r15d, r12d	# _108, ivtmp.417
	je	.L86	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR 120[rsp]	# <retval>, %sfp
	mov	rax, QWORD PTR [rax]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
	lea	rax, [rax+r12*4]	# _93,
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_93,
	je	.L138	#,
.L86:
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r15d	# tmp255
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r12	# ivtmp.417
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], r15d	# v, tmp255
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	cmp	DWORD PTR [r14], r12d	# graph_36(D)->n, ivtmp.417
	jg	.L88	#,
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	rax, QWORD PTR 224[rsp]	# pretmp_238, MEM[(const struct _Vector_impl_data &)&next]._M_start
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 208[rsp]	# prephitmp_180, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
	mov	r15, r13	# prephitmp_5, prephitmp_95
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 208[rsp], r11	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_120
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	xmm6, XMMWORD PTR 80[rsp]	# _274, %sfp
	vmovq	xmm5, rax	# pretmp_238, pretmp_238
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 240[rsp], rdx	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, prephitmp_180
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vpinsrq	xmm0, xmm5, r10, 1	# tmp256, pretmp_238, prephitmp_126
	vmovdqa	XMMWORD PTR 224[rsp], xmm6	# MEM <vector(2) long unsigned int> [(int * *)&next], _274
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp256
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	r10, rax	# prephitmp_126, pretmp_238
	je	.L128	#,
	mov	r13, r10	# prephitmp_95, prephitmp_126
	mov	r11, rdx	# prephitmp_120, prephitmp_180
	mov	r10, QWORD PTR 128[rsp]	# prephitmp_126, %sfp
	mov	QWORD PTR 128[rsp], rax	# %sfp, pretmp_238
	jmp	.L66	#
.L71:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rsi, 4	# ivtmp.449,
	cmp	r13, rsi	# prephitmp_95, ivtmp.449
	jne	.L73	#,
	jmp	.L74	#
	.p2align 4,,10
	.p2align 3
.L138:
# src/bfs_levels.hpp:41:                 distance[v] = level + 1;
	mov	esi, DWORD PTR 100[rsp]	# level, %sfp
	mov	DWORD PTR [rax], esi	# *_93, level
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	r11, r10	# prephitmp_120, prephitmp_126
	je	.L87	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [r10], r12d	# *prephitmp_132, ivtmp.417
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	r10, 4	# prephitmp_126,
	mov	QWORD PTR 232[rsp], r10	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_126
	jmp	.L86	#
.L101:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	mov	r11d, ecx	# niters.388, pretmp_44
	xor	edi, edi	#
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	xor	r15d, r15d	# v
	add	rax, r9	# tmp277, _81
	jmp	.L76	#
.L102:
	mov	edi, r14d	# tmp.391, _225
	jmp	.L80	#
.L87:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 16[rsp]	#, %sfp
	lea	rdx, 156[rsp]	# tmp253,
	mov	rsi, r11	#, prephitmp_120
	vzeroupper
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	r10, QWORD PTR 232[rsp]	# prephitmp_126, MEM[(const struct _Vector_impl_data &)&next]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r11, QWORD PTR 240[rsp]	# prephitmp_120, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
	jmp	.L86	#
.L85:
	mov	rdx, QWORD PTR 208[rsp]	# prephitmp_180, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
	vzeroupper
.L89:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	mov	rax, QWORD PTR 128[rsp]	# prephitmp_113, %sfp
	test	rax, rax	# prephitmp_113
	je	.L92	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, rdx	# prephitmp_180, prephitmp_180
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, prephitmp_113
	mov	QWORD PTR 112[rsp], r10	# %sfp, prephitmp_126
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# prephitmp_180, prephitmp_113
	mov	QWORD PTR 128[rsp], r11	# %sfp, prephitmp_120
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	mov	r10, QWORD PTR 112[rsp]	# prephitmp_126, %sfp
	mov	r11, QWORD PTR 128[rsp]	# prephitmp_120, %sfp
.L92:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r10, r10	# prephitmp_126
	je	.L93	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, r11	# prephitmp_120, prephitmp_120
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r10	#, prephitmp_126
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, r10	# prephitmp_120, prephitmp_126
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L93:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbx, rbx	# iftmp.14_94
	je	.L56	#,
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rsi, QWORD PTR 24[rsp]	#, %sfp
	mov	rdi, rbx	#, iftmp.14_94
	call	_ZdlPvm@PLT	#
.L56:
# src/bfs_levels.hpp:51: }
	mov	rax, QWORD PTR 248[rsp]	# tmp296, D.106968
	sub	rax, QWORD PTR fs:40	# tmp296, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L131	#,
	mov	rax, QWORD PTR 120[rsp]	#, %sfp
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
.L133:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rax], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rax], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[rax], 0	# distance_37(D)->D.72515._M_impl.D.71854._M_finish,
.L60:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 160[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	xor	esi, esi	# prephitmp_130
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	ebx, ebx	# iftmp.14_94
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 176[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage,
	mov	QWORD PTR 24[rsp], 0	# %sfp,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	mov	QWORD PTR 40[rsp], 0	# %sfp,
	jmp	.L63	#
.L64:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 8[rsp]	#, %sfp
	lea	rdx, 140[rsp]	# tmp220,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE2:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r13, QWORD PTR 200[rsp]	# prephitmp_95, MEM[(const int * const &)&frontier + 8]
	jmp	.L67	#
.L65:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rax, r10	# prephitmp_126, prephitmp_126
	mov	rdx, r11	# prephitmp_180, prephitmp_120
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r10, QWORD PTR 128[rsp]	# prephitmp_126, %sfp
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r11, QWORD PTR 208[rsp]	# prephitmp_120, MEM[(struct _Vector_base *)&frontier]._M_impl.D.71854._M_end_of_storage
	mov	QWORD PTR 128[rsp], rax	# %sfp, prephitmp_126
	jmp	.L89	#
.L95:
# src/bfs_levels.hpp:51: }
	mov	rdi, QWORD PTR 16[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rdi, QWORD PTR 8[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	lea	rdi, 160[rsp]	# tmp269,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
.L96:
	mov	rdi, QWORD PTR 120[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 248[rsp]	# tmp295, D.106968
	sub	rax, QWORD PTR fs:40	# tmp295, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L97	#,
.L131:
	call	__stack_chk_fail@PLT	#
.L128:
	vzeroupper
	jmp	.L89	#
.L132:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 248[rsp]	# tmp293, D.106968
	sub	rax, QWORD PTR fs:40	# tmp293, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L131	#,
	lea	rdi, .LC2[rip]	# tmp200,
.LEHB3:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE3:
.L134:
	mov	rax, QWORD PTR 248[rsp]	# tmp294, D.106968
	sub	rax, QWORD PTR fs:40	# tmp294, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L131	#,
	lea	rdi, .LC2[rip]	# tmp204,
.LEHB4:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE4:
.L105:
	endbr64	
# src/bfs_levels.hpp:51: }
	mov	rbx, rax	# tmp263, tmp288
	jmp	.L95	#
.L104:
	endbr64	
	mov	rbx, rax	# tmp270, tmp289
	jmp	.L96	#
.L97:
	mov	rdi, rbx	#, tmp270
.LEHB5:
	call	_Unwind_Resume@PLT	#
.LEHE5:
	.cfi_endproc
.LFE3880:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._Z10bfs_levelsRK5Graphi,"aG",@progbits,_Z10bfs_levelsRK5Graphi,comdat
.LLSDA3880:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE3880-.LLSDACSB3880
.LLSDACSB3880:
	.uleb128 .LEHB0-.LFB3880
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB3880
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L104-.LFB3880
	.uleb128 0
	.uleb128 .LEHB2-.LFB3880
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L105-.LFB3880
	.uleb128 0
	.uleb128 .LEHB3-.LFB3880
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB3880
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L104-.LFB3880
	.uleb128 0
	.uleb128 .LEHB5-.LFB3880
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSE3880:
	.section	.text._Z10bfs_levelsRK5Graphi,"axG",@progbits,_Z10bfs_levelsRK5Graphi,comdat
	.size	_Z10bfs_levelsRK5Graphi, .-_Z10bfs_levelsRK5Graphi
	.section	.text._ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv,"axG",@progbits,_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv
	.type	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv, @function
_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv:
.LFB5691:
	.cfi_startproc
	endbr64	
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, -2147483648	# tmp158,
# /usr/include/c++/13/bits/random.tcc:397:     mersenne_twister_engine<_UIntType, __w, __n, __m, __r, __a, __u, __d,
	mov	r8, rdi	# this, tmp245
	lea	rdx, 1792[rdi]	# ivtmp.546,
	mov	rcx, rdi	# ivtmp.551, this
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
.L140:
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm4, ZMMWORD PTR 8[rcx]	# vect__5.511, tmp162, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 8B]
	add	rcx, 64	# ivtmp.551,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm5, ZMMWORD PTR -64[rcx], 248	# vect___y_46.512, tmp157, MEM <vector(8) long unsigned int> [(long unsigned int *)_8],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__8.516, vect___y_46.512,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm3	# vect__10.518, vect___y_46.512, tmp169
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsubq	zmm0, zmm6, zmm0	# vect__98.519, tmp172, vect__10.518
	vpandq	zmm0, zmm0, zmm2	# vect__99.520, vect__98.519, tmp175
	vpternlogq	zmm0, zmm1, ZMMWORD PTR 3112[rcx], 150	# vect_prephitmp_85.521, vect__8.516, MEM <vector(8) long unsigned int> [(long unsigned int *)_8 + 3176B],
	vmovdqu64	ZMMWORD PTR -64[rcx], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_8], vect_prephitmp_85.521
	cmp	rcx, rdx	# ivtmp.551, ivtmp.546
	jne	.L140	#,
	mov	rsi, QWORD PTR 1792[r8]	# this___M_x_I_lsm0.527, MEM[(long unsigned int *)this_40(D) + 1792B]
	lea	rdi, 1816[r8]	# ivtmp.531,
	.p2align 4,,10
	.p2align 3
.L141:
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rsi, -2147483648	# this___M_x_I_lsm0.527,
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	add	rcx, 8	# ivtmp.546,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rdx, rsi	# _183, this___M_x_I_lsm0.527
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rsi, QWORD PTR [rcx]	# this___M_x_I_lsm0.527, MEM[(long unsigned int *)_2 + 8B]
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rax, rsi	# tmp178, this___M_x_I_lsm0.527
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
	cmp	rdi, rcx	# ivtmp.531, ivtmp.546
	jne	.L141	#,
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
.L142:
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpandq	zmm0, zmm5, ZMMWORD PTR 8[rdi]	# vect__16.469, tmp193, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + 8B]
	add	rdi, 64	# ivtmp.531,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	zmm0, zmm6, ZMMWORD PTR -64[rdi], 248	# vect___y_44.470, tmp188, MEM <vector(8) long unsigned int> [(long unsigned int *)_176],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	zmm1, zmm0, 1	# vect__19.474, vect___y_44.470,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpandq	zmm0, zmm0, zmm4	# vect__21.476, vect___y_44.470, tmp200
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsubq	zmm0, zmm3, zmm0	# vect__59.477, tmp203, vect__21.476
	vpandq	zmm0, zmm0, zmm2	# vect__58.478, vect__59.477, tmp206
	vpternlogq	zmm0, zmm1, ZMMWORD PTR -1880[rdi], 150	# vect_prephitmp_87.479, vect__19.474, MEM <vector(8) long unsigned int> [(long unsigned int *)_176 + -1816B],
	vmovdqu64	ZMMWORD PTR -64[rdi], zmm0	# MEM <vector(8) long unsigned int> [(long unsigned int *)_176], vect_prephitmp_87.479
	cmp	rdi, rdx	# ivtmp.531, _172
	jne	.L142	#,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rdx, QWORD PTR [r8]	# tmp235, this_40(D)->_M_x[0]
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	ymm0, rax	# tmp217, tmp194
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rax, QWORD PTR 4984[r8]	# tmp233, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	ymm1, r9	# tmp212, tmp189
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm0, YMMWORD PTR 4960[r8]	# vect__103.489, tmp217, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4960B]
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[r8], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	and	edx, 2147483647	# tmp235,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	and	rax, -2147483648	# tmp233,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rax, rdx	# __y, tmp235
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm1, YMMWORD PTR 4952[r8], 248	# vect___y_104.490, tmp212, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B],
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	ymm1, rsi	# tmp224, tmp201
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	mov	rdx, rax	# tmp237, __y
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	ymm2, ymm0, 1	# vect__107.494, vect___y_104.490,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm1	# vect__109.496, vect___y_104.490, tmp224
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
	vpsubq	ymm0, ymm1, ymm0	# vect__110.497, tmp227, vect__109.496
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rax, rdx	# tmp242, tmp238
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpbroadcastq	ymm1, rcx	# tmp230, tmp207
	vpand	ymm0, ymm0, ymm1	# vect__111.498, vect__110.497, tmp230
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	QWORD PTR 4984[r8], rax	# this_40(D)->_M_x[623], tmp242
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpternlogq	ymm0, ymm2, YMMWORD PTR 3136[r8], 150	# vect_prephitmp_112.499, vect__107.494, MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 3136B],
	vmovdqu	YMMWORD PTR 4952[r8], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)this_40(D) + 4952B], vect_prephitmp_112.499
	vzeroupper
# /usr/include/c++/13/bits/random.tcc:425:     }
	ret	
	.cfi_endproc
.LFE5691:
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
	mov	QWORD PTR 5048[rsp], rax	# D.107166, tmp190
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
	je	.L168	#,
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
.L148:
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	ecx, r12d	# generator__M_x_I_lsm0.567, seed
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[rbx], r14	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _55
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	edx, 1	# __i,
	lea	r14, 48[rsp]	# tmp172,
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 48[rsp], rcx	# generator._M_x[0], generator__M_x_I_lsm0.567
	.p2align 4,,10
	.p2align 3
.L149:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rax, rcx	# tmp143, generator__M_x_I_lsm0.567
	shr	rax, 30	# tmp143,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rax, rcx	# __x, generator__M_x_I_lsm0.567
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rax, rax, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	lea	ecx, [rax+rdx]	# generator__M_x_I_lsm0.567,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR [r14+rdx*8], rcx	# MEM[(long unsigned int *)&generator + __i_117 * 8], generator__M_x_I_lsm0.567
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rdx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rdx, 624	# __i,
	jne	.L149	#,
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5040[rsp], 624	# generator._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	test	ebp, ebp	# n
	jle	.L146	#,
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	ebp, 1	# n,
	je	.L146	#,
	mov	eax, ebp	# _52, n
	mov	QWORD PTR 32[rsp], 1	# %sfp,
	fld	DWORD PTR .LC14[rip]	#
	vxorps	xmm3, xmm3, xmm3	# tmp188
	mov	QWORD PTR 40[rsp], rax	# %sfp, _52
	vmovsd	xmm2, QWORD PTR .LC12[rip]	# __tmp,
	xor	r12d, r12d	# ivtmp.581
	.p2align 4,,10
	.p2align 3
.L158:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	mov	rdx, QWORD PTR 5040[rsp]	# _90, generator._M_p
	mov	r13, QWORD PTR 32[rsp]	# ivtmp.579, %sfp
	.p2align 4,,10
	.p2align 3
.L152:
	mov	rax, rdx	# prephitmp_142, _90
	mov	r15d, 2	# ivtmp_123,
# /usr/include/c++/13/bits/random.tcc:3363:       _RealType __sum = _RealType(0);
	vxorpd	xmm0, xmm0, xmm0	# __sum
# /usr/include/c++/13/bits/random.tcc:3364:       _RealType __tmp = _RealType(1);
	vmovsd	QWORD PTR 8[rsp], xmm2	# %sfp, __tmp
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	ja	.L172	#,
.L153:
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
	je	.L170	#,
	mov	r15d, 1	# ivtmp_123,
	mov	rax, rdx	# prephitmp_142, _90
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# _90,
	jbe	.L153	#,
	fstp	st(0)		#
	jmp	.L169	#
	.p2align 4,,10
	.p2align 3
.L172:
	fstp	st(0)		#
.L169:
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
	jmp	.L153	#
	.p2align 4,,10
	.p2align 3
.L170:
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
	jbe	.L156	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp160, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, r12	# tmp158, ivtmp.581
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	add	rdi, r13	# tmp160, ivtmp.579
	mov	BYTE PTR [rdi+rax], 1	# *_24,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp166, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r13	# tmp164, ivtmp.579
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	add	rdi, r12	# tmp166, ivtmp.581
	mov	BYTE PTR [rdi+rax], 1	# *_30,
.L156:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r13	# ivtmp.579
	cmp	ebp, r13d	# n, ivtmp.579
	jg	.L152	#,
	inc	QWORD PTR 32[rsp]	# %sfp
	inc	r12	# ivtmp.581
	mov	rax, QWORD PTR 32[rsp]	# ivtmp.584, %sfp
	cmp	QWORD PTR 40[rsp], rax	# %sfp, ivtmp.584
	jne	.L158	#,
	fstp	st(0)		#
.L146:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5048[rsp]	# tmp191, D.107166
	sub	rax, QWORD PTR fs:40	# tmp191, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L171	#,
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
.L168:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r14d, r14d	# _55
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
	jmp	.L148	#
.L171:
# src/graph.hpp:41: }
	call	__stack_chk_fail@PLT	#
	.cfi_endproc
.LFE3647:
	.size	_Z14generate_graphidj, .-_Z14generate_graphidj
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC17:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC18:
	.string	"stoi"
	.section	.rodata.str1.8
	.align 8
.LC19:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275 \320\264\320\276\320\273\320\266\320\275\320\276 \320\261\321\213\321\202\321\214 \320\277\320\276\320\273\320\276\320\266\320\270\321\202\320\265\320\273\321\214\320\275\321\213\320\274\n"
	.align 8
.LC21:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC22:
	.string	"\320\237\320\276\321\201\320\265\321\211\320\265\320\275\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC23:
	.string	"\320\234\320\260\320\272\321\201\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \321\200\320\260\321\201\321\201\321\202\320\276\321\217\320\275\320\270\320\265: "
	.section	.rodata.str1.1
.LC24:
	.string	"\320\222\321\200\320\265\320\274\321\217 \320\276\320\261\321\205\320\276\320\264\320\260: "
.LC25:
	.string	" \321\201\n"
	.section	.rodata.str1.8
	.align 8
.LC26:
	.string	"\320\235\320\265\320\272\320\276\321\200\321\200\320\265\320\272\321\202\320\275\320\276\320\265 \320\272\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB27:
	.section	.text.startup,"ax",@progbits
.LHOTB27:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4789:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4789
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
	add	rsp, -128	#,
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
# src/bfs_levels.cpp:10: int main(int argc, char* argv[]) {
	mov	rax, QWORD PTR fs:40	# tmp334, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.107296, tmp334
	xor	eax, eax	# tmp334
# src/bfs_levels.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp308,
	jle	.L212	#,
# src/bfs_levels.cpp:15:             n = std::stoi(argv[1]);
	mov	r13, QWORD PTR 8[rsi]	# _2, MEM[(char * *)argv_14(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	r15, -80[rbp]	# _96,
	lea	r14, -96[rbp]	# tmp300,
	mov	QWORD PTR -96[rbp], r15	# MEM[(struct _Alloc_hider *)&D.96618]._M_p, _96
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	r13, r13	# _2
	je	.L242	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, r13	#, _2
	call	strlen@PLT	#
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR -128[rbp], rax	# MEM[(long unsigned int *)_102], tmp197
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rbx, rax	# tmp197, tmp310
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp197,
	ja	.L243	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp197,
	jne	.L179	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR 0[r13]	# _104, MEM[(const char_type &)_2]
	lea	r12, -128[rbp]	# tmp299,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR -80[rbp], al	# MEM[(char_type &)&D.96618 + 16], _104
.L180:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR -128[rbp]	# __dnew.2_99, MEM[(long unsigned int *)_102]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR -96[rbp]	# D.96618._M_dataplus._M_p, D.96618._M_dataplus._M_p
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR -88[rbp], rax	# D.96618._M_string_length, __dnew.2_99
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_101],
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	r13, QWORD PTR -96[rbp]	# _33, D.96618._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	edx, 10	#,
	mov	rsi, r12	#, tmp299
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r15d, DWORD PTR [rax]	# _106, *_105
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	rbx, rax	# _105, tmp312
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	xor	eax, eax	#
	mov	DWORD PTR [rbx], eax	# *_105,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rdi, r13	#, _33
	call	__isoc23_strtol@PLT	#
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	r13, QWORD PTR -128[rbp]	# _33, MEM[(char * *)_102]
	je	.L244	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	ecx, DWORD PTR [rbx]	# _109, *_105
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	ecx, 34	# _109,
	je	.L183	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	edx, 2147483648	# tmp212,
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	esi, 4294967295	# tmp213,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	add	rdx, rax	# tmp211, _107
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	rsi, rdx	# tmp213, tmp211
	jb	.L183	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	r13d, eax	# __ret, _107
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	ecx, ecx	# _109
	jne	.L186	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_105, _106
.L186:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r14	#, tmp300
	mov	QWORD PTR -168[rbp], rax	# %sfp, _107
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_levels.cpp:22:     if (n <= 0) {
	mov	rax, QWORD PTR -168[rbp]	# _107, %sfp
	test	eax, eax	# _107
	jle	.L245	#,
.L174:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	vmovsd	xmm0, QWORD PTR .LC20[rip]	#,
	mov	edx, 42	#,
	mov	esi, r13d	#, __ret
	mov	rdi, r12	#, tmp299
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	lea	r14, -160[rbp]	# tmp298,
.LEHB6:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	call	_Z14generate_graphidj	#
.LEHE6:
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	xor	edx, edx	#
	mov	rsi, r12	#, tmp299
	mov	rdi, r14	#, tmp298
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	vmovq	rbx, xmm0	# start_time, tmp316
.LEHB7:
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	call	_Z10bfs_levelsRK5Graphi	#
.LEHE7:
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vmovq	xmm6, rbx	# start_time, start_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rdx, QWORD PTR -152[rbp]	# _72, MEM[(int * const &)&distance + 8]
	mov	rcx, QWORD PTR -160[rbp]	# SR.209, MEM[(int * const &)&distance]
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm5, xmm0, xmm6	# elapsed_time, tmp317, start_time
	vmovsd	QWORD PTR -168[rbp], xmm5	# %sfp, elapsed_time
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rcx, rdx	# SR.209, _72
	je	.L213	#,
	lea	rsi, -4[rdx]	# tmp230,
	mov	rax, rcx	# ivtmp.645, SR.209
	sub	rsi, rcx	# _169, SR.209
	mov	rdi, rsi	# _170, _169
	shr	rdi, 2	# _170,
	lea	r8, 1[rdi]	# niters.602,
	cmp	rsi, 56	# _169,
	jbe	.L214	#,
	vpxor	xmm0, xmm0, xmm0	# vect___n_93.606
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm3, xmm3, xmm3	# tmp234
	vpternlogd	zmm1, zmm1, zmm1, 0xFF	# tmp236
	mov	rsi, r8	# bnd.603, niters.602
	shr	rsi, 4	# bnd.603,
	sal	rsi, 6	# tmp232,
	add	rsi, rcx	# _238, SR.209
	.p2align 4,,10
	.p2align 3
.L194:
	vmovdqu32	zmm4, ZMMWORD PTR [rax]	# tmp347, MEM <vector(16) int> [(int &)_235]
	add	rax, 64	# ivtmp.645,
	vpcmpd	k1, zmm4, zmm3, 5	# mask__95.610, tmp347, tmp234,
	vmovdqa64	zmm2{k1}{z}, zmm1	# _168, mask__95.610,, tmp236
	kshiftrw	k1, k1, 8	# mask_patt_117.611, mask__95.610,
	vpsubq	zmm0, zmm0, zmm2	# vect__114.613, vect___n_93.606, _168
	vmovdqa64	zmm2{k1}{z}, zmm1	# _234, mask_patt_117.611,, tmp236
	vpsubq	zmm0, zmm0, zmm2	# vect___n_93.606, vect__114.613, _234
	cmp	rax, rsi	# ivtmp.645, _238
	jne	.L194	#,
	vmovdqa	ymm1, ymm0	# tmp239, vect___n_93.606
	vextracti64x4	ymm0, zmm0, 0x1	# tmp240, vect___n_93.606
	mov	rsi, r8	# niters_vector_mult_vf.604, niters.602
	vpaddq	ymm1, ymm1, ymm0	# _209, tmp239, tmp240
	and	rsi, -16	# niters_vector_mult_vf.604,
	and	r8d, 15	# niters.602,
	vextracti64x2	xmm2, ymm1, 0x1	# tmp242, _209
	lea	rax, [rcx+rsi*4]	# tmp.618,
	vpaddq	xmm0, xmm1, xmm2	# _212, tmp241, tmp242
	vpsrldq	xmm2, xmm0, 8	# tmp244, _212,
	vpaddq	xmm0, xmm0, xmm2	# tmp245, _212, tmp244
	vmovq	rbx, xmm0	# stmp__176.627, tmp245
	je	.L195	#,
.L193:
	sub	rdi, rsi	# _225, niters_vector_mult_vf.604
	lea	r8, 1[rdi]	# niters.615,
	cmp	rdi, 6	# _225,
	jbe	.L199	#,
# /usr/include/c++/13/bits/predefined_ops.h:318: 	{ return bool(_M_pred(*__it)); }
	vmovdqu	ymm0, YMMWORD PTR [rcx+rsi*4]	# vect__173.622, MEM <vector(8) int> [(int &)vectp.621_251]
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm2, xmm2, xmm2	# tmp249
	mov	rsi, r8	# niters_vector_mult_vf.617, niters.615
	and	rsi, -8	# niters_vector_mult_vf.617,
	and	r8d, 7	# niters.615,
	vpcmpd	k1, ymm0, ymm2, 5	# mask__174.623, vect__173.622, tmp249,
	vpcmpeqd	ymm0, ymm0, ymm0	# tmp251
	lea	rax, [rax+rsi*4]	# tmp.618,
	vmovdqa64	ymm2{k1}{z}, ymm0	# _237, mask__174.623,, tmp251
	kshiftrb	k1, k1, 4	# mask_patt_161.624, mask__174.623,
	vpsubq	ymm1, ymm1, ymm2	# vect__176.626, _209, _237
	vmovdqa64	ymm2{k1}{z}, ymm0	# _179, mask_patt_161.624,, tmp251
	vpsubq	ymm1, ymm1, ymm2	# vect__176.626, vect__176.626, _179
	vmovdqa	xmm0, xmm1	# tmp254, vect__176.626
	vextracti64x2	xmm1, ymm1, 0x1	# tmp255, vect__176.626
	vpaddq	xmm0, xmm0, xmm1	# _269, tmp254, tmp255
	vpsrldq	xmm1, xmm0, 8	# tmp257, _269,
	vpaddq	xmm0, xmm0, xmm1	# tmp258, _269, tmp257
	vmovq	rbx, xmm0	# stmp__176.627, tmp258
	je	.L195	#,
	.p2align 4,,10
	.p2align 3
.L199:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# MEM[(int &)_222],
	adc	rbx, 0	# stmp__176.627,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	add	rax, 4	# ivtmp.640,
	cmp	rdx, rax	# _72, ivtmp.640
	jne	.L199	#,
.L195:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rcx]	# _155,
# src/bfs_levels.cpp:48:     );
	mov	edi, DWORD PTR [rcx]	# prephitmp_67, *_71
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rdx, rax	# _72, _155
	je	.L236	#,
	.p2align 4,,10
	.p2align 3
.L202:
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	esi, DWORD PTR [rax]	# _65, MEM[(int &)_6]
# /usr/include/c++/13/bits/stl_algo.h:5715: 	if (__comp(__result, __first))
	cmp	esi, edi	# _65, prephitmp_67
	jle	.L201	#,
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edi, esi	# prephitmp_67, _65
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	rcx, rax	# SR.209, ivtmp.633
.L201:
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.633,
	cmp	rdx, rax	# _72, ivtmp.633
	jne	.L202	#,
.L236:
	vzeroupper
.L192:
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	lea	r12, _ZSt4cout[rip]	# tmp297,
	lea	rsi, .LC21[rip]	# tmp262,
# src/bfs_levels.cpp:48:     );
	mov	r15d, DWORD PTR [rcx]	# max_distance, *SR.209_63
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	rdi, r12	#, tmp297
.LEHB8:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _36, tmp318
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, r13d	#, __ret
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _38, tmp319
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	lea	rsi, .LC22[rip]	# tmp264,
	mov	rdi, r12	#, tmp297
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _41, tmp320
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, ebx	#, visited_count
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _43, tmp321
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	lea	rsi, .LC23[rip]	# tmp266,
	mov	rdi, r12	#, tmp297
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _46, tmp322
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, r15d	#, max_distance
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _48, tmp323
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rax, QWORD PTR _ZSt4cout[rip]	# cout._vptr.basic_ostream, cout._vptr.basic_ostream
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC24[rip]	# tmp275,
	mov	rdi, r12	#, tmp297
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rdx, QWORD PTR -24[rax]	# _76, MEM[(long int *)_73 + -24B]
	add	rdx, r12	# _76, tmp297
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rdx]	# tmp272, _76->_M_flags
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	QWORD PTR 8[rdx], 9	# _76->_M_precision,
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	and	eax, -261	# tmp272,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp274,
	mov	DWORD PTR 24[rdx], eax	# MEM[(_Ios_Fmtflags &)_76 + 24], tmp274
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovsd	xmm0, QWORD PTR -168[rbp]	#, %sfp
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	mov	rdi, rax	# _51, tmp324
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _77, tmp325
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC25[rip]	# tmp277,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE8:
# src/bfs_levels.cpp:58: }
	mov	rdi, r14	#, tmp298
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp280,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_levels.cpp:57:     return 0;
	xor	eax, eax	# <retval>
.L173:
# src/bfs_levels.cpp:58: }
	mov	rdx, QWORD PTR -56[rbp]	# tmp341, D.107296
	sub	rdx, QWORD PTR fs:40	# tmp341, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L239	#,
	sub	rsp, -128	#,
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
.L212:
	.cfi_restore_state
# src/bfs_levels.cpp:11:     int n = 5000;
	mov	r13d, 5000	# __ret,
	lea	r12, -128[rbp]	# tmp299,
	jmp	.L174	#
.L243:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	r12, -128[rbp]	# tmp299,
	xor	edx, edx	#
	mov	rdi, r14	#, tmp300
	mov	rsi, r12	#, tmp299
.LEHB9:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE9:
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR -96[rbp], rax	# D.96618._M_dataplus._M_p, _96
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	rdi, rax	# _96, tmp311
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR -128[rbp]	# MEM[(long unsigned int *)_102], MEM[(long unsigned int *)_102]
	mov	QWORD PTR -80[rbp], rax	# D.96618.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_102]
.L178:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp197
	mov	rsi, r13	#, _2
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L180	#
.L179:
	lea	r12, -128[rbp]	# tmp299,
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rax, rax	# tmp197
	je	.L180	#,
	mov	rdi, r15	# _96, _96
	jmp	.L178	#
.L213:
# src/bfs_levels.cpp:43:     );
	xor	ebx, ebx	# visited_count
	jmp	.L192	#
.L245:
# src/bfs_levels.cpp:23:         std::cerr << "Количество вершин должно быть положительным\n";
	lea	rsi, .LC19[rip]	# tmp224,
	lea	rdi, _ZSt4cerr[rip]	# tmp225,
.LEHB10:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE10:
.L191:
# src/bfs_levels.cpp:24:         return 1;
	mov	eax, 1	# <retval>,
	jmp	.L173	#
.L214:
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	vpxor	xmm1, xmm1, xmm1	# _209
	xor	esi, esi	# niters_vector_mult_vf.604
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	xor	ebx, ebx	# stmp__176.627
	jmp	.L193	#
.L183:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp337, D.107296
	sub	rax, QWORD PTR fs:40	# tmp337, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L239	#,
	lea	rdi, .LC18[rip]	# tmp215,
.LEHB11:
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE11:
.L239:
# src/bfs_levels.cpp:58: }
	call	__stack_chk_fail@PLT	#
.L242:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR -56[rbp]	# tmp335, D.107296
	sub	rax, QWORD PTR fs:40	# tmp335, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L239	#,
	lea	rdi, .LC17[rip]	# tmp195,
.LEHB12:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.LEHE12:
.L244:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp336, D.107296
	sub	rax, QWORD PTR fs:40	# tmp336, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L239	#,
	lea	rdi, .LC18[rip]	# tmp210,
.LEHB13:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.LEHE13:
.L216:
	endbr64	
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp222, tmp326
	mov	r12, rdx	# tmp223, tmp327
	vzeroupper
	jmp	.L190	#
.L219:
	endbr64	
# src/bfs_levels.cpp:58: }
	mov	rbx, rax	# tmp289, tmp329
	jmp	.L208	#
.L220:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	r13, rax	# tmp218, tmp314
	mov	r12, rdx	# tmp220, tmp315
	jmp	.L188	#
.L218:
	endbr64	
# src/graph.hpp:8: struct Graph {
	mov	rbx, rax	# tmp288, tmp330
	vzeroupper
	jmp	.L209	#
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA4789:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT4789-.LLSDATTD4789
.LLSDATTD4789:
	.byte	0x1
	.uleb128 .LLSDACSE4789-.LLSDACSB4789
.LLSDACSB4789:
	.uleb128 .LEHB6-.LFB4789
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB4789
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L218-.LFB4789
	.uleb128 0
	.uleb128 .LEHB8-.LFB4789
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L219-.LFB4789
	.uleb128 0
	.uleb128 .LEHB9-.LFB4789
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L216-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB10-.LFB4789
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB4789
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L220-.LFB4789
	.uleb128 0x3
	.uleb128 .LEHB12-.LFB4789
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L216-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB13-.LFB4789
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L220-.LFB4789
	.uleb128 0x3
.LLSDACSE4789:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATT4789:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC4789
	.type	main.cold, @function
main.cold:
.LFSB4789:
.L188:
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	.cfi_escape 0x10,0x6,0x2,0x76,0
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	cmp	DWORD PTR [rbx], 0	# *_105,
	je	.L246	#,
.L189:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r14	#, tmp300
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, r13	# tmp222, tmp218
.L190:
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	dec	r12	# tmp223
	jne	.L247	#,
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# src/bfs_levels.cpp:17:             std::cerr << "Некорректное количество вершин\n";
	lea	rsi, .LC26[rip]	# tmp283,
	lea	rdi, _ZSt4cerr[rip]	# tmp284,
.LEHB14:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE14:
# src/bfs_levels.cpp:19:         }
	call	__cxa_end_catch@PLT	#
	jmp	.L191	#
.L208:
# src/bfs_levels.cpp:58: }
	mov	rdi, r14	#, tmp298
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L209:
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp293,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR -56[rbp]	# tmp340, D.107296
	sub	rax, QWORD PTR fs:40	# tmp340, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L240	#,
.L210:
	mov	rdi, rbx	#, tmp288
.L241:
.LEHB15:
	call	_Unwind_Resume@PLT	#
.LEHE15:
.L247:
	mov	rax, QWORD PTR -56[rbp]	# tmp338, D.107296
	sub	rax, QWORD PTR fs:40	# tmp338, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L241	#,
.L240:
	call	__stack_chk_fail@PLT	#
.L217:
	endbr64	
# src/bfs_levels.cpp:19:         }
	mov	rbx, rax	# tmp285, tmp328
	vzeroupper
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR -56[rbp]	# tmp339, D.107296
	sub	rax, QWORD PTR fs:40	# tmp339, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L210	#,
	jmp	.L240	#
.L246:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_105, _106
	jmp	.L189	#
	.cfi_endproc
.LFE4789:
	.section	.gcc_except_table
	.align 4
.LLSDAC4789:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC4789-.LLSDATTDC4789
.LLSDATTDC4789:
	.byte	0x1
	.uleb128 .LLSDACSEC4789-.LLSDACSBC4789
.LLSDACSBC4789:
	.uleb128 .LEHB14-.LCOLDB27
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L217-.LCOLDB27
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB27
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
.LLSDACSEC4789:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATTC4789:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE27:
	.section	.text.startup
.LHOTE27:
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
.LC20:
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
