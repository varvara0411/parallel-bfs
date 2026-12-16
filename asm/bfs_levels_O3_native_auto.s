	.file	"bfs_levels.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -masm=intel -O3 -std=c++17 -ftree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.p2align 4
	.type	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0, @function
_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0:
.LFB5708:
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
.LFE5708:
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
	mov	rax, QWORD PTR [rdi]	# _7, MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.66103._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _7
	je	.L9	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.66103._M_end_of_storage, MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.66103._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _7
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _7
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
	mov	rax, QWORD PTR [rdi]	# _7, MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rax, rax	# _7
	je	.L12	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.71854._M_end_of_storage, MEM[(struct _Vector_base *)this_3(D)]._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _7
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rax	# tmp87, _7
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
	mov	rdx, QWORD PTR [rdi]	# _18, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rax, QWORD PTR 16[rdi]	# tmp109, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_end_of_storage
	mov	rbx, rdi	# this, tmp121
	sub	rax, rdx	# tmp109, _18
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
	mov	r13, QWORD PTR 8[rdi]	# _31, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbp, 0[0+rsi*4]	# _40,
	mov	rdi, rbp	#, _40
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	sub	r13, rdx	# _31, _18
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/vector.tcc:80: 	      _S_relocate(this->_M_impl._M_start, this->_M_impl._M_finish,
	mov	r14, QWORD PTR [rbx]	# _2, this_14(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rdx, QWORD PTR 8[rbx]	# _26, this_14(D)->D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	r12, rax	# _41, tmp123
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	rdx, r14	# _26, _2
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _26
	jg	.L26	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _2
	jne	.L27	#,
.L18:
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp119, _41
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vmovq	xmm1, r12	# _41, _41
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp120, _40
	mov	QWORD PTR 16[rbx], r12	# this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage, tmp120
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vpinsrq	xmm0, xmm1, r13, 1	# tmp118, _41, tmp119
	vmovdqu	XMMWORD PTR [rbx], xmm0	# MEM <vector(2) long unsigned int> [(int * *)this_14(D)], tmp118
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
	mov	rsi, r14	#, _2
	mov	rdi, rax	#, _41
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _10, this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _10, _2
.L17:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r14	#, _2
	call	_ZdlPvm@PLT	#
	jmp	.L18	#
	.p2align 4,,10
	.p2align 3
.L27:
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _10, this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _10, _2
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
	mov	r12, QWORD PTR 8[rdi]	# _49, MEM[(int * *)this_18(D) + 8B]
	mov	r13, QWORD PTR [rdi]	# _48, MEM[(int * *)this_18(D)]
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	rax, r12	# tmp124, _49
	sub	rax, r13	# tmp124, _48
	sar	rax, 2	# tmp125,
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	cmp	rax, rcx	# tmp125, tmp126
	je	.L51	#,
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, rsi	# _98, __position
	mov	rbp, rdi	# this, tmp150
	mov	r14, rsi	# __position, tmp151
	sub	r15, r13	# _98, _48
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
	xor	edi, edi	# iftmp.32_24
.L34:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	eax, DWORD PTR [rdx]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	rcx, 4[rdi+r15]	# _92,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	r12, r14	# _93, __position
	vmovq	xmm1, rdi	# iftmp.32_24, iftmp.32_24
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rdi+r15], eax	# *_2, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	lea	rax, [rcx+r12]	# tmp135,
	vpinsrq	xmm0, xmm1, rax, 1	# _73, iftmp.32_24, tmp135
	vmovdqa	XMMWORD PTR [rsp], xmm0	# %sfp, _73
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r15, r15	# _98
	jg	.L54	#,
	test	r12, r12	# _93
	jle	.L38	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r12	#, _93
	mov	rsi, r14	#, __position
	mov	rdi, rcx	#, _92
	call	memcpy@PLT	#
.L38:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _48
	jne	.L37	#,
.L40:
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	mov	QWORD PTR 16[rbp], rbx	# this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage, _83
# /usr/include/c++/13/bits/vector.tcc:521:       this->_M_impl._M_start = __new_start;
	vmovdqa	xmm2, XMMWORD PTR [rsp]	# _73, %sfp
	vmovdqu	XMMWORD PTR 0[rbp], xmm2	# MEM <vector(2) long unsigned int> [(int * *)this_18(D)], _73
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
	movabs	rbx, 9223372036854775804	# _80,
.L33:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rbx	#, _80
	mov	QWORD PTR [rsp], rdx	# %sfp, __args#0
	call	_Znwm@PLT	#
	mov	rdx, QWORD PTR [rsp]	# __args#0, %sfp
	mov	rdi, rax	# iftmp.32_24, tmp153
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	add	rbx, rax	# _83, iftmp.32_24
	jmp	.L34	#
	.p2align 4,,10
	.p2align 3
.L54:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r15	#, _98
	mov	rsi, r13	#, _48
	mov	QWORD PTR 24[rsp], rcx	# %sfp, _92
	call	memmove@PLT	#
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r12, r12	# _93
	jg	.L55	#,
.L37:
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _12, this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _12, _48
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
	sal	rbx, 2	# _80,
	jmp	.L33	#
	.p2align 4,,10
	.p2align 3
.L55:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	mov	rsi, r14	#, __position
	mov	rdx, r12	#, _93
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbp]	# _12, this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _48
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	sub	rsi, r13	# _12, _48
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	jmp	.L40	#
.L53:
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rax, 2305843009213693951	# tmp156,
	cmp	rcx, rax	# __len, tmp156
	cmova	rcx, rax	# __len,, tmp130, tmp156
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rcx*4]	# _80,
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
	and	rsp, -32	#,
	sub	rsp, 256	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	QWORD PTR 72[rsp], rsi	# %sfp, graph
# src/bfs_levels.hpp:9:     std::vector<int> distance(graph.n, -1);
	movsx	rbx, DWORD PTR [rsi]	# _2, graph_36(D)->n
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	DWORD PTR 140[rsp], edx	# start, start
	mov	rax, QWORD PTR fs:40	# tmp462, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 248[rsp], rax	# D.106942, tmp462
	xor	eax, eax	# tmp462
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rbx	# tmp463, _2
	shr	rax, 61	# tmp463,
	jne	.L139	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp321
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_end_of_storage,
	mov	r14, rdi	# <retval>, tmp456
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR [rdi], xmm0	# MEM <vector(2) long unsigned int> [(int * *)distance_37(D)], tmp321
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rbx, rbx	# _2
	je	.L140	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# _147,
	mov	rdi, rbx	#, _147
.LEHB0:
	call	_Znwm@PLT	#
.LEHE0:
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, rbx	#, _147
	mov	esi, 255	#,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r12, [rax+rbx]	# _90,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r14], rax	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start, tmp322
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp322, tmp458
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r14], r12	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage, _90
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	call	memset@PLT	#
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	vpxor	xmm0, xmm0, xmm0	# tmp321
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	movsx	rdi, DWORD PTR [rax]	#, graph_36(D)->n
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[r14], r12	# *distance_37(D).D.72515._M_impl.D.71854._M_finish, _90
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	test	edi, edi	# pretmp_127
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	QWORD PTR 40[rsp], rdi	# %sfp, _85
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	js	.L141	#,
	mov	r15, rdi	# _85, _85
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR 168[rsp], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)&candidates + 8B], tmp321
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rdi, rdi	# _85
	je	.L60	#,
.LEHB1:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	call	_Znwm@PLT	#
.LEHE1:
	mov	rbx, rax	# iftmp.14_16, tmp459
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 160[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start, iftmp.14_16
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	rax, [rax+r15]	# _130,
	mov	rdx, r15	# _85, _85
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdi, rbx	#, iftmp.14_16
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 56[rsp], rax	# %sfp, _130
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 176[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage, _130
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
	movsx	rsi, DWORD PTR [rax]	# prephitmp_135, graph_36(D)->n
.L63:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	rax, QWORD PTR 56[rsp]	# _130, %sfp
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp332
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	lea	rdi, 192[rsp]	# tmp443,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 208[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
	mov	QWORD PTR 240[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 168[rsp], rax	# candidates.D.66764._M_impl.D.66103._M_finish, _130
	lea	rax, 224[rsp]	# tmp445,
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	mov	QWORD PTR 24[rsp], rdi	# %sfp, tmp443
	mov	QWORD PTR 32[rsp], rax	# %sfp, tmp445
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp332
	vmovdqa	XMMWORD PTR 224[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&next], tmp332
.LEHB2:
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:17:     next.reserve(graph.n);
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
	movsx	rsi, DWORD PTR [rax]	# graph_36(D)->n, graph_36(D)->n
	lea	rax, 224[rsp]	# tmp445,
	mov	rdi, rax	#, tmp445
	mov	QWORD PTR 32[rsp], rax	# %sfp, tmp445
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:19:     distance[start] = 0;
	movsx	rcx, DWORD PTR 140[rsp]	#, start
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	rdx, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 200[rsp]	# _154, frontier.D.72515._M_impl.D.71854._M_finish
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	DWORD PTR [rdx+rcx*4], 0	# *_63,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 208[rsp]	# _154, frontier.D.72515._M_impl.D.71854._M_end_of_storage
	je	.L64	#,
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	lea	r13, 4[rsi]	# prephitmp_124,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ecx	# *_154, start.21_9
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	mov	QWORD PTR 200[rsp], r13	# frontier.D.72515._M_impl.D.71854._M_finish, prephitmp_124
.L67:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rax, QWORD PTR 192[rsp]	# _132, MEM[(const int * const &)&frontier]
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r15, QWORD PTR 240[rsp]	# prephitmp_168, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r10, QWORD PTR 224[rsp]	# prephitmp_116, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	QWORD PTR 104[rsp], rax	# %sfp, _132
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	r13, rax	# prephitmp_124, _132
	je	.L65	#,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	mov	r11, QWORD PTR 232[rsp]	# prephitmp_184, next.D.72515._M_impl.D.71854._M_finish
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 96[rsp], 0	# %sfp,
	vmovq	xmm5, QWORD PTR 104[rsp]	# _132, %sfp
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rax, QWORD PTR 56[rsp]	# tmp455, %sfp
	sub	rax, rbx	# tmp455, iftmp.14_16
	mov	QWORD PTR 48[rsp], rax	# %sfp, tmp455
	.p2align 4,,10
	.p2align 3
.L66:
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	mov	rax, QWORD PTR 56[rsp]	# _130, %sfp
	vpinsrq	xmm4, xmm5, r13, 1	# _500, _132, prephitmp_124
	vmovdqa	XMMWORD PTR 80[rsp], xmm4	# %sfp, _500
	cmp	rbx, rax	# iftmp.14_16, _130
	je	.L93	#,
	mov	DWORD PTR 112[rsp], ecx	# %sfp, prephitmp_251
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, QWORD PTR 48[rsp]	#, %sfp
	xor	esi, esi	#
	mov	rdi, rbx	#, iftmp.14_16
	mov	QWORD PTR 120[rsp], r11	# %sfp, prephitmp_184
	mov	QWORD PTR 128[rsp], r10	# %sfp, prephitmp_116
	vzeroupper
	call	memset@PLT	#
	mov	ecx, DWORD PTR 112[rsp]	# prephitmp_251, %sfp
	mov	r11, QWORD PTR 120[rsp]	# prephitmp_184, %sfp
	mov	r10, QWORD PTR 128[rsp]	# prephitmp_116, %sfp
.L93:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	cmp	QWORD PTR 104[rsp], r13	# %sfp, prephitmp_124
	je	.L142	#,
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rdx, ecx	# _83, prephitmp_251
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	r8, QWORD PTR 8[rax]	# _80, MEM[(const struct vector *)graph_36(D) + 8B].D.66764._M_impl.D.66103._M_start
	test	ecx, ecx	# prephitmp_251
	jle	.L71	#,
	mov	eax, ecx	# niters.410, prephitmp_251
	mov	r9d, ecx	# bnd.398, prephitmp_251
	lea	esi, -1[rcx]	# _362,
	mov	r12d, ecx	# _295, prephitmp_251
	and	eax, 31	# niters.410,
	shr	r9d, 5	#,
	mov	rdi, QWORD PTR 104[rsp]	# ivtmp.489, %sfp
	mov	QWORD PTR 64[rsp], r10	# %sfp, prephitmp_116
	mov	DWORD PTR 136[rsp], eax	# %sfp, niters.410
	dec	eax	# tmp450
	mov	r10, r15	# prephitmp_168, prephitmp_168
	sal	r9, 5	# _216,
	mov	DWORD PTR 100[rsp], eax	# %sfp, tmp450
	and	r12d, -32	# _295,
	mov	r15d, esi	# _362, _362
	.p2align 4,,10
	.p2align 3
.L78:
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rax, DWORD PTR [rdi]	# MEM[(int &)_395], MEM[(int &)_395]
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	imul	rax, rdx	# _490, _83
	cmp	r15d, 14	# _362,
	ja	.L143	#,
.L72:
	mov	DWORD PTR 128[rsp], ecx	# %sfp, prephitmp_251
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	xor	esi, esi	# ivtmp.472
	add	rax, r8	# tmp444, _80
	.p2align 4,,10
	.p2align 3
.L82:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	ecx, BYTE PTR [rax+rsi]	# tmp568, MEM[(const uint8_t *)_107 + ivtmp.472_111 * 1]
	or	BYTE PTR [rbx+rsi], cl	# MEM[(value_type &)iftmp.14_16 + ivtmp.472_111 * 1], tmp568
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	rsi	# ivtmp.472
	cmp	rdx, rsi	# _83, ivtmp.472
	jne	.L82	#,
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rdi, 4	# ivtmp.489,
	mov	ecx, DWORD PTR 128[rsp]	# prephitmp_251, %sfp
	cmp	rdi, r13	# ivtmp.489, prephitmp_124
	jne	.L78	#,
	mov	r15, r10	# prephitmp_168, prephitmp_168
	mov	r10, QWORD PTR 64[rsp]	# prephitmp_116, %sfp
.L76:
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	r10, r11	# prephitmp_116, prephitmp_184
	je	.L144	#,
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 96[rsp]	# %sfp
	mov	rsi, r10	# prephitmp_43, prephitmp_116
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 232[rsp], r10	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], 0	# v,
.L84:
# src/bfs_levels.hpp:47:         ++level;
	mov	rdx, r15	# prephitmp_247, prephitmp_168
	xor	r12d, r12d	# ivtmp.466
	.p2align 4,,10
	.p2align 3
.L88:
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR [rbx+r12], 0	# MEM[(value_type &)iftmp.14_16 + ivtmp.466_294 * 1],
	mov	r15d, r12d	# _118, ivtmp.466
	je	.L86	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
	lea	rax, [rax+r12*4]	# _94,
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_94,
	je	.L145	#,
.L86:
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r15d	# tmp418
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r12	# ivtmp.466
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], r15d	# v, tmp418
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r12d	# prephitmp_251, ivtmp.466
	jg	.L88	#,
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	rax, QWORD PTR 224[rsp]	# pretmp_264, MEM[(const struct _Vector_impl_data &)&next]._M_start
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r15, QWORD PTR 208[rsp]	# prephitmp_168, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
	mov	r11, r13	# prephitmp_184, prephitmp_124
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 208[rsp], rdx	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_247
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	xmm7, XMMWORD PTR 80[rsp]	# _500, %sfp
	mov	r10, QWORD PTR 104[rsp]	# prephitmp_116, %sfp
	vmovq	xmm3, rax	# pretmp_264, pretmp_264
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 240[rsp], r15	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, prephitmp_168
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vpinsrq	xmm0, xmm3, rsi, 1	# tmp419, pretmp_264, prephitmp_43
	vmovdqa	XMMWORD PTR 224[rsp], xmm7	# MEM <vector(2) long unsigned int> [(int * *)&next], _500
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp419
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	rsi, rax	# prephitmp_43, pretmp_264
	je	.L146	#,
	mov	QWORD PTR 104[rsp], rax	# %sfp, pretmp_264
	mov	r13, rsi	# prephitmp_124, prephitmp_43
	vmovq	xmm5, rax	# _132, pretmp_264
	jmp	.L66	#
	.p2align 4,,10
	.p2align 3
.L143:
	mov	QWORD PTR 120[rsp], r11	# %sfp, prephitmp_184
	mov	QWORD PTR 128[rsp], r9	# %sfp, _216
	mov	QWORD PTR 112[rsp], r14	# %sfp, <retval>
	mov	r14, r10	# prephitmp_168, prephitmp_168
.L77:
	lea	r10, 1[r8+rax]	# tmp352,
	mov	rsi, rbx	# tmp353, iftmp.14_16
	sub	rsi, r10	# tmp353, tmp352
	cmp	rsi, 30	# tmp353,
	ja	.L147	#,
	mov	r10, r14	# prephitmp_168, prephitmp_168
	mov	r11, QWORD PTR 120[rsp]	# prephitmp_184, %sfp
	mov	r9, QWORD PTR 128[rsp]	# _216, %sfp
	mov	r14, QWORD PTR 112[rsp]	# <retval>, %sfp
	jmp	.L72	#
	.p2align 4,,10
	.p2align 3
.L147:
	cmp	r15d, 30	# _362,
	jbe	.L104	#,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	mov	r9, QWORD PTR 128[rsp]	# _216, %sfp
	lea	rsi, [r8+rax]	# tmp444,
	xor	r10d, r10d	# ivtmp.480
	.p2align 4,,10
	.p2align 3
.L74:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	vmovdqu8	ymm1, YMMWORD PTR [rbx+r10]	# tmp550, MEM <vector(32) unsigned char> [(value_type &)iftmp.14_16 + ivtmp.480_331 * 1]
	vpor	ymm0, ymm1, YMMWORD PTR [rsi+r10]	# vect__15.407, tmp550, MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.405_408 + ivtmp.480_331 * 1]
	vmovdqu8	YMMWORD PTR [rbx+r10], ymm0	# MEM <vector(32) unsigned char> [(value_type &)iftmp.14_16 + ivtmp.480_331 * 1], vect__15.407
	add	r10, 32	# ivtmp.480,
	cmp	r9, r10	# _216, ivtmp.480
	jne	.L74	#,
	mov	QWORD PTR 128[rsp], r9	# %sfp, _216
	cmp	ecx, r12d	# prephitmp_251, _295
	je	.L79	#,
	cmp	DWORD PTR 100[rsp], 14	# %sfp,
	mov	r11d, DWORD PTR 136[rsp]	# niters.410, %sfp
	jbe	.L105	#,
	mov	esi, r12d	#, _295
	mov	r9d, r12d	# v, _295
.L73:
	lea	r10, [rbx+rsi]	# vectp_iftmp.415,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	add	rsi, r8	# tmp360, _80
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	vmovdqu8	xmm2, XMMWORD PTR [rsi+rax]	# tmp552, MEM <const vector(16) unsigned char> [(const uint8_t *)vectp.418_448]
	vpor	xmm0, xmm2, XMMWORD PTR [r10]	# vect__391.420, tmp552, MEM <vector(16) unsigned char> [(value_type &)vectp_iftmp.415_443]
	vmovdqu8	XMMWORD PTR [r10], xmm0	# MEM <vector(16) unsigned char> [(value_type &)vectp_iftmp.415_443], vect__391.420
	mov	r10d, r11d	# niters_vector_mult_vf.412, niters.410
	and	r10d, -16	# niters_vector_mult_vf.412,
	add	r10d, r9d	# tmp.413, v
	and	r11d, 15	# niters.410,
	je	.L79	#,
	lea	rsi, [r8+rax]	# tmp444,
.L80:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r10d	# _568, tmp.413
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp555, *_572
	or	BYTE PTR [rbx+r11], r9b	# *_569, tmp555
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 1[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _579, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp556, *_583
	or	BYTE PTR [rbx+r11], r9b	# *_580, tmp556
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 2[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _590, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp557, *_594
	or	BYTE PTR [rbx+r11], r9b	# *_591, tmp557
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 3[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _601, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp558, *_605
	or	BYTE PTR [rbx+r11], r9b	# *_602, tmp558
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 4[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _612, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp559, *_616
	or	BYTE PTR [rbx+r11], r9b	# *_613, tmp559
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 5[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _623, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp560, *_627
	or	BYTE PTR [rbx+r11], r9b	# *_624, tmp560
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 6[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _634, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp561, *_638
	or	BYTE PTR [rbx+r11], r9b	# *_635, tmp561
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 7[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _645, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp562, *_649
	or	BYTE PTR [rbx+r11], r9b	# *_646, tmp562
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 8[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _656, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp563, *_660
	or	BYTE PTR [rbx+r11], r9b	# *_657, tmp563
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 9[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _667, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp564, *_671
	or	BYTE PTR [rbx+r11], r9b	# *_668, tmp564
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 10[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _678, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp565, *_682
	or	BYTE PTR [rbx+r11], r9b	# *_679, tmp565
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 11[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _689, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp566, *_693
	or	BYTE PTR [rbx+r11], r9b	# *_690, tmp566
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 12[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _700, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r9d, BYTE PTR [rsi+r11]	# tmp567, *_704
	or	BYTE PTR [rbx+r11], r9b	# *_701, tmp567
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	r11d, 13[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, r11d	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	r11, r11d	# _711, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	esi, BYTE PTR [rsi+r11]	# *_715, *_715
	or	BYTE PTR [rbx+r11], sil	# *_712, *_715
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	lea	esi, 14[r10]	# v,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, esi	# prephitmp_251, v
	jle	.L79	#,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movsx	rsi, esi	# _423, v
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	lea	r10, [r8+rsi]	# tmp409,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	eax, BYTE PTR [r10+rax]	# *_427, *_427
	or	BYTE PTR [rbx+rsi], al	# *_424, *_427
	.p2align 4,,10
	.p2align 3
.L79:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rdi, 4	# ivtmp.489,
	cmp	rdi, r13	# ivtmp.489, prephitmp_124
	je	.L132	#,
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rax, DWORD PTR [rdi]	# MEM[(int &)_373], MEM[(int &)_373]
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	imul	rax, rdx	# _490, _83
	jmp	.L77	#
	.p2align 4,,10
	.p2align 3
.L145:
# src/bfs_levels.hpp:41:                 distance[v] = level + 1;
	mov	edi, DWORD PTR 96[rsp]	# level, %sfp
	mov	DWORD PTR [rax], edi	# *_94, level
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, rdx	# prephitmp_43, prephitmp_247
	je	.L87	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], r12d	# *prephitmp_43, ivtmp.466
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# prephitmp_43,
	mov	QWORD PTR 232[rsp], rsi	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_43
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
	jmp	.L86	#
.L144:
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 96[rsp]	# %sfp
	mov	rsi, r10	# prephitmp_43, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], 0	# v,
	jmp	.L84	#
.L132:
	mov	r15, r14	# prephitmp_168, prephitmp_168
	mov	r10, QWORD PTR 64[rsp]	# prephitmp_116, %sfp
	mov	r11, QWORD PTR 120[rsp]	# prephitmp_184, %sfp
	mov	r14, QWORD PTR 112[rsp]	# <retval>, %sfp
	jmp	.L76	#
.L104:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	mov	r11d, ecx	# niters.410, prephitmp_251
	xor	esi, esi	#
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	xor	r9d, r9d	# v
	jmp	.L73	#
.L105:
	mov	r10d, r12d	# tmp.413, _295
	jmp	.L80	#
.L87:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 32[rsp]	#, %sfp
	lea	rdx, 156[rsp]	# tmp416,
	vzeroupper
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 72[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	rsi, QWORD PTR 232[rsp]	# prephitmp_43, MEM[(const struct _Vector_impl_data &)&next]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 240[rsp]	# prephitmp_247, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
	jmp	.L86	#
.L146:
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	mov	QWORD PTR 104[rsp], rsi	# %sfp, prephitmp_43
	vzeroupper
.L89:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r10, r10	# prephitmp_116
	je	.L94	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, r15	# prephitmp_168, prephitmp_168
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r10	#, prephitmp_116
	mov	QWORD PTR 128[rsp], rdx	# %sfp, prephitmp_247
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, r10	# prephitmp_168, prephitmp_116
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	mov	rdx, QWORD PTR 128[rsp]	# prephitmp_247, %sfp
.L94:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	mov	rdi, QWORD PTR 104[rsp]	# _132, %sfp
	test	rdi, rdi	# _132
	je	.L95	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rdx, rdi	# prephitmp_247, _132
	mov	rsi, rdx	# tmp427, prephitmp_247
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L95:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbx, rbx	# iftmp.14_16
	je	.L56	#,
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rsi, QWORD PTR 40[rsp]	#, %sfp
	mov	rdi, rbx	#, iftmp.14_16
	call	_ZdlPvm@PLT	#
.L56:
# src/bfs_levels.hpp:51: }
	mov	rax, QWORD PTR 248[rsp]	# tmp467, D.106942
	sub	rax, QWORD PTR fs:40	# tmp467, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L138	#,
	lea	rsp, -40[rbp]	#,
	mov	rax, r14	#, <retval>
	pop	rbx	#
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	r15	#
	pop	rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
.L142:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	r10, r11	# prephitmp_116, prephitmp_184
	je	.L136	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 232[rsp], r10	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_116
.L136:
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 96[rsp]	# %sfp
	mov	rsi, r10	# prephitmp_43, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 156[rsp], 0	# v,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# prephitmp_251
	jg	.L84	#,
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 208[rsp]	# prephitmp_247, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovq	xmm6, r10	# prephitmp_116, prephitmp_116
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 208[rsp], r15	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_168
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vpinsrq	xmm0, xmm6, r10, 1	# tmp441, prephitmp_116, prephitmp_116
	vmovdqa	xmm6, XMMWORD PTR 80[rsp]	# _500, %sfp
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	mov	r10, QWORD PTR 104[rsp]	# prephitmp_116, %sfp
	mov	QWORD PTR 104[rsp], rsi	# %sfp, prephitmp_43
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 240[rsp], rdx	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, prephitmp_247
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	xchg	rdx, r15	# prephitmp_247, prephitmp_168
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp441
	vmovdqa	XMMWORD PTR 224[rsp], xmm6	# MEM <vector(2) long unsigned int> [(int * *)&next], _500
	vzeroupper
	jmp	.L89	#
	.p2align 4,,10
	.p2align 3
.L71:
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rax, r10	# prephitmp_116, prephitmp_116
	mov	r10, QWORD PTR 104[rsp]	# prephitmp_116, %sfp
	mov	rdx, r15	# prephitmp_247, prephitmp_168
	mov	r15, QWORD PTR 208[rsp]	# prephitmp_168, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
	mov	QWORD PTR 104[rsp], rax	# %sfp, prephitmp_116
	vzeroupper
	jmp	.L89	#
.L140:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[rdi], 0	# *distance_37(D).D.72515._M_impl.D.71854._M_finish,
.L60:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 160[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	xor	esi, esi	# prephitmp_135
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	ebx, ebx	# iftmp.14_16
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 176[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage,
	mov	QWORD PTR 40[rsp], 0	# %sfp,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	mov	QWORD PTR 56[rsp], 0	# %sfp,
	jmp	.L63	#
.L64:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	lea	rdx, 140[rsp]	# tmp340,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE2:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r13, QWORD PTR 200[rsp]	# prephitmp_124, MEM[(const int * const &)&frontier + 8]
	jmp	.L67	#
.L65:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rdx, QWORD PTR 208[rsp]	# prephitmp_247, MEM[(struct _Vector_base *)&frontier]._M_impl.D.71854._M_end_of_storage
	jmp	.L89	#
.L97:
# src/bfs_levels.hpp:51: }
	mov	rdi, QWORD PTR 32[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rdi, QWORD PTR 24[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	lea	rdi, 160[rsp]	# tmp437,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
.L98:
	mov	rdi, r14	#, <retval>
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 248[rsp]	# tmp466, D.106942
	sub	rax, QWORD PTR fs:40	# tmp466, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L99	#,
.L138:
	call	__stack_chk_fail@PLT	#
.L139:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 248[rsp]	# tmp464, D.106942
	sub	rax, QWORD PTR fs:40	# tmp464, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L138	#,
	lea	rdi, .LC2[rip]	# tmp320,
.LEHB3:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE3:
.L141:
	mov	rax, QWORD PTR 248[rsp]	# tmp465, D.106942
	sub	rax, QWORD PTR fs:40	# tmp465, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L138	#,
	lea	rdi, .LC2[rip]	# tmp324,
.LEHB4:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE4:
.L107:
	endbr64	
# src/bfs_levels.hpp:51: }
	mov	rbx, rax	# tmp438, tmp461
	jmp	.L98	#
.L108:
	endbr64	
	mov	rbx, rax	# tmp431, tmp460
	jmp	.L97	#
.L99:
	mov	rdi, rbx	#, tmp438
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
	.uleb128 .L107-.LFB3880
	.uleb128 0
	.uleb128 .LEHB2-.LFB3880
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L108-.LFB3880
	.uleb128 0
	.uleb128 .LEHB3-.LFB3880
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB3880
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L107-.LFB3880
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
# /usr/include/c++/13/bits/random.tcc:397:     mersenne_twister_engine<_UIntType, __w, __n, __m, __r, __a, __u, __d,
	mov	rdx, rdi	# this, tmp243
	lea	r9, 1792[rdi]	# _129,
	mov	r8, rdi	# ivtmp.580, this
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp160,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rdi, -2147483648	# tmp155,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	esi, 1	# tmp167,
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	ymm5, rax	# tmp159, tmp160
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	mov	ecx, 2567483615	# tmp173,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	ymm6, rdi	# tmp154, tmp155
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	ymm4, rsi	# tmp166, tmp167
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpxor	xmm3, xmm3, xmm3	# tmp169
	vpbroadcastq	ymm2, rcx	# tmp172, tmp173
	.p2align 4,,10
	.p2align 3
.L149:
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm5, YMMWORD PTR 8[r8]	# vect__5.529, tmp159, MEM <vector(4) long unsigned int> [(long unsigned int *)_225 + 8B]
	add	r8, 32	# ivtmp.580,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm6, YMMWORD PTR -32[r8], 248	# vect___y_46.530, tmp154, MEM <vector(4) long unsigned int> [(long unsigned int *)_225],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	ymm1, ymm0, 1	# vect__8.534, vect___y_46.530,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm4	# vect__10.536, vect___y_46.530, tmp166
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsubq	ymm0, ymm3, ymm0	# vect__98.537, tmp169, vect__10.536
	vpand	ymm0, ymm0, ymm2	# vect__99.538, vect__98.537, tmp172
	vpternlogq	ymm0, ymm1, YMMWORD PTR 3144[r8], 150	# vect_prephitmp_86.539, vect__8.534, MEM <vector(4) long unsigned int> [(long unsigned int *)_225 + 3176B],
	vmovdqu	YMMWORD PTR -32[r8], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)_225], vect_prephitmp_86.539
	cmp	r9, r8	# _129, ivtmp.580
	jne	.L149	#,
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpbroadcastq	xmm0, rax	# tmp183, tmp160
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpbroadcastq	xmm1, rdi	# tmp178, tmp155
	mov	rax, QWORD PTR 1808[rdx]	# tmp199, this_40(D)->_M_x[226]
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpxor	xmm5, xmm5, xmm5	# tmp227
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	xmm0, xmm0, XMMWORD PTR 1800[rdx]	# vect__135.551, tmp183, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1800B]
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rax, -2147483648	# tmp199,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	xmm0, xmm1, XMMWORD PTR 1792[rdx], 248	# vect___y_136.552, tmp178, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1792B],
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpbroadcastq	xmm1, rsi	# tmp190, tmp167
	lea	rsi, 4984[rdx]	# _178,
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	xmm2, xmm0, 1	# vect__139.556, vect___y_136.552,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	xmm0, xmm0, xmm1	# vect__141.558, vect___y_136.552, tmp190
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpxor	xmm1, xmm1, xmm1	# tmp193
	vpsubq	xmm0, xmm1, xmm0	# vect__142.559, tmp193, vect__141.558
	vpbroadcastq	xmm1, rcx	# tmp196, tmp173
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rcx, QWORD PTR 1816[rdx]	# tmp201, this_40(D)->_M_x[227]
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpand	xmm0, xmm0, xmm1	# vect__143.560, vect__142.559, tmp196
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	and	ecx, 2147483647	# tmp201,
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpternlogq	xmm0, xmm2, XMMWORD PTR 4968[rdx], 150	# vect_prephitmp_144.561, vect__139.556, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 4968B],
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	or	rax, rcx	# __y, tmp201
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vmovdqu	XMMWORD PTR 1792[rdx], xmm0	# MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1792B], vect_prephitmp_144.561
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	mov	rcx, rax	# tmp203, __y
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp205,
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	shr	rcx	# tmp203
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp206
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	xor	rcx, QWORD PTR 4984[rdx]	# tmp204, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp207,
	xor	rax, rcx	# tmp208, tmp204
	lea	rcx, 1816[rdx]	# ivtmp.572,
	mov	QWORD PTR 1808[rdx], rax	# this_40(D)->_M_x[226], tmp208
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, -2147483648	# tmp213,
	vpbroadcastq	ymm4, rax	# tmp212, tmp213
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp218,
	vpbroadcastq	ymm3, rax	# tmp217, tmp218
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	eax, 1	# tmp225,
	vpbroadcastq	ymm2, rax	# tmp224, tmp225
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	mov	eax, 2567483615	# tmp231,
	vpbroadcastq	ymm1, rax	# tmp230, tmp231
.L150:
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm3, YMMWORD PTR 8[rcx]	# vect__16.507, tmp217, MEM <vector(4) long unsigned int> [(long unsigned int *)_186 + 8B]
	add	rcx, 32	# ivtmp.572,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm4, YMMWORD PTR -32[rcx], 248	# vect___y_44.508, tmp212, MEM <vector(4) long unsigned int> [(long unsigned int *)_186],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	ymm6, ymm0, 1	# vect__19.512, vect___y_44.508,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm2	# vect__21.514, vect___y_44.508, tmp224
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsubq	ymm0, ymm5, ymm0	# vect__61.515, tmp227, vect__21.514
	vpand	ymm0, ymm0, ymm1	# vect__60.516, vect__61.515, tmp230
	vpternlogq	ymm0, ymm6, YMMWORD PTR -1848[rcx], 150	# vect_prephitmp_89.517, vect__19.512, MEM <vector(4) long unsigned int> [(long unsigned int *)_186 + -1816B],
	vmovdqu	YMMWORD PTR -32[rcx], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)_186], vect_prephitmp_89.517
	cmp	rsi, rcx	# _178, ivtmp.572
	jne	.L150	#,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rax, QWORD PTR 4984[rdx]	# tmp233, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rcx, QWORD PTR [rdx]	# tmp235, this_40(D)->_M_x[0]
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[rdx], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	and	ecx, 2147483647	# tmp235,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	and	rax, -2147483648	# tmp233,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rax, rcx	# __y, tmp235
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	mov	rcx, rax	# tmp237, __y
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp239,
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	shr	rcx	# tmp237
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp240
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	xor	rcx, QWORD PTR 3168[rdx]	# tmp238, this_40(D)->_M_x[396]
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp241,
	xor	rax, rcx	# tmp242, tmp238
	mov	QWORD PTR 4984[rdx], rax	# this_40(D)->_M_x[623], tmp242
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
	sub	rsp, 952	#,
	.cfi_def_cfa_offset 5104
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	movsx	r13, esi	#, tmp192
	vmovsd	QWORD PTR 8[rsp], xmm0	# %sfp, tmp193
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp145
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	rbx, rdi	# <retval>, tmp191
	mov	rax, QWORD PTR fs:40	# tmp199, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 5032[rsp], rax	# D.107099, tmp199
	xor	eax, eax	# tmp199
	mov	rbp, r13	#,
# src/graph.hpp:13:         : n(vertices),
	mov	DWORD PTR [rdi], r13d	# *graph_8(D).n, n
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	imul	r13, r13	# powmult_82, _16
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_end_of_storage,
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	r12d, edx	# seed, tmp194
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqu	XMMWORD PTR 8[rdi], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)graph_8(D) + 8B], tmp145
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	r13, r13	# powmult_82
	je	.L174	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, r13	#, powmult_82
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdx, r13	#, powmult_82
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r14, [rax+r13]	# _62,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rbx], rax	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start, tmp146
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp146, tmp195
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rbx], r14	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage, _62
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
.L155:
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	esi, r12d	# generator___M_x_I_lsm0.596, seed
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[rbx], r14	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _62
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	edx, 1	# __i,
	lea	r14, 32[rsp]	# tmp187,
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 32[rsp], rsi	# MEM[(struct mersenne_twister_engine *)&generator]._M_x[0], generator___M_x_I_lsm0.596
	.p2align 4,,10
	.p2align 3
.L156:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rax, rsi	# tmp151, generator___M_x_I_lsm0.596
	shr	rax, 30	# tmp151,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rax, rsi	# __x, generator___M_x_I_lsm0.596
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rax, rax, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	lea	esi, [rax+rdx]	# generator___M_x_I_lsm0.596,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR [r14+rdx*8], rsi	# MEM[(long unsigned int *)&generator + __i_63 * 8], generator___M_x_I_lsm0.596
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rdx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rdx, 624	# __i,
	jne	.L156	#,
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5024[rsp], 624	# MEM[(struct mersenne_twister_engine *)&generator]._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	test	ebp, ebp	# n
	jle	.L153	#,
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	ebp, 1	# n,
	je	.L153	#,
	mov	eax, ebp	# _165, n
	vxorps	xmm2, xmm2, xmm2	# tmp196
	mov	r13d, 1	# ivtmp.608,
	xor	r12d, r12d	# ivtmp.605
	mov	QWORD PTR 24[rsp], rax	# %sfp, _165
	.p2align 4,,10
	.p2align 3
.L162:
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	mov	r15, r13	# ivtmp.603, ivtmp.608
	jmp	.L159	#
	.p2align 4,,10
	.p2align 3
.L164:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 32[rsp+rdx*8]	# __z, generator._M_x[prephitmp_198]
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rsi, 1[rdx]	# _61,
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vxorpd	xmm1, xmm1, xmm1	# tmp172
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	QWORD PTR 5024[rsp], rsi	# generator._M_p, _61
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rdx, rax	# tmp167, __z
	shr	rdx, 11	# tmp167,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	edx, edx	# _27, tmp167
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rdx, rax	# __z, __z
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rax, rdx	# tmp168, __z
	sal	rax, 7	# tmp168,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	eax, 2636928640	# _47,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rdx	# __z, __z
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rdx, rax	# tmp169, __z
	sal	rdx, 15	# tmp169,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	and	edx, 4022730752	# _52,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	xor	rax, rdx	# __z, _52
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	mov	rdx, rax	# _124, __z
	shr	rdx, 18	# _124,
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	xor	rax, rdx	# __z, _124
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vcvtusi2sd	xmm0, xmm2, rax	# tmp197, tmp196, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vaddsd	xmm1, xmm0, xmm1	# __sum, tmp171, tmp172
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rsi, 623	# _61,
	ja	.L175	#,
.L165:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 32[rsp+rsi*8]	# __z, generator._M_x[prephitmp_201]
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rdx, 1[rsi]	# __i,
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vmovsd	xmm3, QWORD PTR .LC15[rip]	# tmp215,
	vmovsd	xmm4, QWORD PTR .LC11[rip]	# tmp216,
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vmovsd	xmm5, QWORD PTR 8[rsp]	# probability, %sfp
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	QWORD PTR 5024[rsp], rdx	# generator._M_p, __i
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rsi, rax	# tmp174, __z
	shr	rsi, 11	# tmp174,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	esi, esi	# _145, tmp174
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rax, rsi	# __z, _145
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rsi, rax	# tmp175, __z
	sal	rsi, 7	# tmp175,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	esi, 2636928640	# _148,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rsi	# __z, _148
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rsi, rax	# tmp176, __z
	sal	rsi, 15	# tmp176,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	and	esi, 4022730752	# _151,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	xor	rax, rsi	# __z, _151
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	mov	rsi, rax	# _153, __z
	shr	rsi, 18	# _153,
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	xor	rax, rsi	# __z, _153
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vcvtusi2sd	xmm0, xmm2, rax	# tmp198, tmp196, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vfmadd132sd	xmm0, xmm1, QWORD PTR .LC13[rip]	# __sum, __sum,
# /usr/include/c++/13/bits/random.tcc:3370:       __ret = __sum / __tmp;
	vmulsd	xmm0, xmm0, QWORD PTR .LC14[rip]	# __ret, __sum,
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vcmplesd	xmm1, xmm3, xmm0	#, tmp190, tmp215, __ret
	vblendvpd	xmm0, xmm0, xmm4, xmm1	# __ret, __ret, tmp216, tmp190
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vcomisd	xmm5, xmm0	# probability, __ret
	jbe	.L160	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rsi, QWORD PTR 8[rbx]	# tmp158, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, r12	# tmp156, ivtmp.605
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	add	rsi, r15	# tmp158, ivtmp.603
	mov	BYTE PTR [rsi+rax], 1	# *_35,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rsi, QWORD PTR 8[rbx]	# tmp164, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r15	# tmp162, ivtmp.603
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	add	rsi, r12	# tmp164, ivtmp.605
	mov	BYTE PTR [rsi+rax], 1	# *_41,
.L160:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r15	# ivtmp.603
	cmp	ebp, r15d	# n, ivtmp.603
	jle	.L176	#,
.L159:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# __i,
	jbe	.L164	#,
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	mov	rdi, r14	#, tmp187
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rdx, QWORD PTR 5024[rsp]	# __i, generator._M_p
	vxorps	xmm2, xmm2, xmm2	# tmp196
	jmp	.L164	#
	.p2align 4,,10
	.p2align 3
.L175:
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	mov	rdi, r14	#, tmp187
	vmovsd	QWORD PTR 16[rsp], xmm1	# %sfp, __sum
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rsi, QWORD PTR 5024[rsp]	# _61, generator._M_p
	vmovsd	xmm1, QWORD PTR 16[rsp]	# __sum, %sfp
	vxorps	xmm2, xmm2, xmm2	# tmp196
	jmp	.L165	#
	.p2align 4,,10
	.p2align 3
.L176:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r13	# ivtmp.608
	inc	r12	# ivtmp.605
	cmp	QWORD PTR 24[rsp], r13	# %sfp, ivtmp.608
	jne	.L162	#,
.L153:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5032[rsp]	# tmp200, D.107099
	sub	rax, QWORD PTR fs:40	# tmp200, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L177	#,
	add	rsp, 5048	#,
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
.L174:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r14d, r14d	# _62
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
	jmp	.L155	#
.L177:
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
	and	rsp, -32	#,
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
	mov	rax, QWORD PTR fs:40	# tmp335, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.107244, tmp335
	xor	eax, eax	# tmp335
# src/bfs_levels.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp309,
	jle	.L218	#,
# src/bfs_levels.cpp:15:             n = std::stoi(argv[1]);
	mov	r13, QWORD PTR 8[rsi]	# _2, MEM[(char * *)argv_14(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	r15, -80[rbp]	# _87,
	lea	r14, -96[rbp]	# tmp292,
	mov	QWORD PTR -96[rbp], r15	# MEM[(struct _Alloc_hider *)&D.96618]._M_p, _87
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	r13, r13	# _2
	je	.L247	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, r13	#, _2
	call	strlen@PLT	#
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR -128[rbp], rax	# MEM[(long unsigned int *)_231], tmp188
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rbx, rax	# tmp188, tmp311
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp188,
	ja	.L248	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp188,
	jne	.L184	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR 0[r13]	# _95, MEM[(const char_type &)_2]
	lea	r12, -128[rbp]	# tmp291,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR -80[rbp], al	# MEM[(char_type &)&D.96618 + 16], _95
.L185:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR -128[rbp]	# __dnew.2_96, MEM[(long unsigned int *)_231]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR -96[rbp]	# D.96618._M_dataplus._M_p, D.96618._M_dataplus._M_p
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR -88[rbp], rax	# D.96618._M_string_length, __dnew.2_96
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_98],
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	r13, QWORD PTR -96[rbp]	# _33, D.96618._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	edx, 10	#,
	mov	rsi, r12	#, tmp291
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r15d, DWORD PTR [rax]	# _100, *_99
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	rbx, rax	# _99, tmp313
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	xor	eax, eax	#
	mov	DWORD PTR [rbx], eax	# *_99,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rdi, r13	#, _33
	call	__isoc23_strtol@PLT	#
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	r13, QWORD PTR -128[rbp]	# _33, MEM[(char * *)_231]
	je	.L249	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	ecx, DWORD PTR [rbx]	# _103, *_99
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	ecx, 34	# _103,
	je	.L188	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	edx, 2147483648	# tmp203,
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	esi, 4294967295	# tmp204,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	add	rdx, rax	# tmp202, _101
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	rsi, rdx	# tmp204, tmp202
	jb	.L188	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	r13d, eax	# __ret, _101
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	ecx, ecx	# _103
	jne	.L191	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_99, _100
.L191:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r14	#, tmp292
	mov	QWORD PTR -168[rbp], rax	# %sfp, _101
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_levels.cpp:22:     if (n <= 0) {
	mov	rax, QWORD PTR -168[rbp]	# _101, %sfp
	test	eax, eax	# _101
	jle	.L250	#,
.L179:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	vmovsd	xmm0, QWORD PTR .LC20[rip]	#,
	mov	edx, 42	#,
	mov	esi, r13d	#, __ret
	mov	rdi, r12	#, tmp291
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	lea	r14, -160[rbp]	# tmp290,
.LEHB6:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	call	_Z14generate_graphidj	#
.LEHE6:
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	xor	edx, edx	#
	mov	rsi, r12	#, tmp291
	mov	rdi, r14	#, tmp290
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	vmovq	rbx, xmm0	# start_time, tmp317
.LEHB7:
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	call	_Z10bfs_levelsRK5Graphi	#
.LEHE7:
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vmovq	xmm6, rbx	# start_time, start_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rsi, QWORD PTR -152[rbp]	# _64, MEM[(int * const &)&distance + 8]
	mov	rcx, QWORD PTR -160[rbp]	# SR.209, MEM[(int * const &)&distance]
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm5, xmm0, xmm6	# elapsed_time, tmp318, start_time
	vmovsd	QWORD PTR -168[rbp], xmm5	# %sfp, elapsed_time
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rcx, rsi	# SR.209, _64
	je	.L219	#,
	lea	rdx, -4[rsi]	# tmp221,
	mov	rax, rcx	# ivtmp.664, SR.209
	sub	rdx, rcx	# _22, SR.209
	mov	rdi, rdx	# _44, _22
	shr	rdi, 2	# _44,
	lea	r8, 1[rdi]	# niters.626,
	cmp	rdx, 24	# _22,
	jbe	.L220	#,
	vpxor	xmm0, xmm0, xmm0	# vect___n_130.630
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm3, xmm3, xmm3	# tmp225
	vpcmpeqd	ymm1, ymm1, ymm1	# tmp227
	mov	rdx, r8	# bnd.627, niters.626
	shr	rdx, 3	# bnd.627,
	sal	rdx, 5	# tmp223,
	add	rdx, rcx	# _217, SR.209
	.p2align 4,,10
	.p2align 3
.L199:
	vmovdqu	ymm4, YMMWORD PTR [rax]	# tmp348, MEM <vector(8) int> [(int &)_214]
	add	rax, 32	# ivtmp.664,
	vpcmpd	k1, ymm4, ymm3, 5	# mask__17.634, tmp348, tmp225,
	vmovdqa64	ymm2{k1}{z}, ymm1	# _108, mask__17.634,, tmp227
	kshiftrb	k1, k1, 4	# mask_patt_90.635, mask__17.634,
	vpsubq	ymm0, ymm0, ymm2	# vect__125.637, vect___n_130.630, _108
	vmovdqa64	ymm2{k1}{z}, ymm1	# _213, mask_patt_90.635,, tmp227
	vpsubq	ymm0, ymm0, ymm2	# vect___n_130.630, vect__125.637, _213
	cmp	rdx, rax	# _217, ivtmp.664
	jne	.L199	#,
	vmovdqa	xmm1, xmm0	# tmp230, vect___n_130.630
	vextracti64x2	xmm0, ymm0, 0x1	# tmp231, vect___n_130.630
	mov	r9, r8	# niters_vector_mult_vf.628, niters.626
	vpaddq	xmm0, xmm1, xmm0	# _205, tmp230, tmp231
	and	r9, -8	# niters_vector_mult_vf.628,
	and	r8d, 7	# niters.626,
	vpsrldq	xmm1, xmm0, 8	# tmp233, _205,
	lea	rax, [rcx+r9*4]	# tmp.642,
	vpaddq	xmm1, xmm0, xmm1	# tmp234, _205, tmp233
	vmovq	rbx, xmm1	# stmp__172.651, tmp234
	je	.L251	#,
	vzeroupper
.L198:
	sub	rdi, r9	# _218, niters_vector_mult_vf.628
	lea	rdx, 1[rdi]	# niters.639,
	cmp	rdi, 2	# _218,
	jbe	.L201	#,
# /usr/include/c++/13/bits/predefined_ops.h:318: 	{ return bool(_M_pred(*__it)); }
	vmovdqu	xmm1, XMMWORD PTR [rcx+r9*4]	# vect__70.646, MEM <vector(4) int> [(int &)vectp.645_244]
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm2, xmm2, xmm2	# tmp238
	vpcmpd	k1, xmm1, xmm2, 5	# mask__15.647, vect__70.646, tmp238,
	vpcmpeqd	xmm1, xmm1, xmm1	# tmp240
	vmovdqa64	xmm2{k1}{z}, xmm1	# _216, mask__15.647,, tmp240
	kshiftrb	k1, k1, 2	# mask_patt_112.648, mask__15.647,
	vpsubq	xmm0, xmm0, xmm2	# vect__172.650, _205, _216
	vmovdqa64	xmm2{k1}{z}, xmm1	# _130, mask_patt_112.648,, tmp240
	vpsubq	xmm0, xmm0, xmm2	# vect__172.650, vect__172.650, _130
	vpsrldq	xmm1, xmm0, 8	# tmp244, vect__172.650,
	vpaddq	xmm0, xmm0, xmm1	# tmp245, vect__172.650, tmp244
	vmovq	rbx, xmm0	# stmp__172.651, tmp245
	test	dl, 3	# niters.639,
	je	.L200	#,
	and	rdx, -4	# niters_vector_mult_vf.641,
	lea	rax, [rax+rdx*4]	# tmp.642,
.L201:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# *__first$_M_current_232,
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rdx, 4[rax]	# tmp249,
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	adc	rbx, 0	# stmp__172.651,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rsi, rdx	# _64, tmp249
	je	.L200	#,
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	cmp	DWORD PTR 4[rax], 0	# MEM[(int &)__first$_M_current_232 + 4],
	js	.L204	#,
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	inc	rbx	# stmp__172.651
.L204:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rdx, 8[rax]	# tmp250,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rsi, rdx	# _64, tmp250
	je	.L200	#,
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	cmp	DWORD PTR 8[rax], 0	# MEM[(int &)__first$_M_current_232 + 8],
	js	.L200	#,
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	inc	rbx	# stmp__172.651
.L200:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rcx]	# _89,
# src/bfs_levels.cpp:48:     );
	mov	edi, DWORD PTR [rcx]	# prephitmp_59, *_63
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rsi, rax	# _64, _89
	je	.L197	#,
	.p2align 4,,10
	.p2align 3
.L208:
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edx, DWORD PTR [rax]	# _57, MEM[(int &)_6]
# /usr/include/c++/13/bits/stl_algo.h:5715: 	if (__comp(__result, __first))
	cmp	edx, edi	# _57, prephitmp_59
	jle	.L207	#,
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edi, edx	# prephitmp_59, _57
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	rcx, rax	# SR.209, ivtmp.657
.L207:
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.657,
	cmp	rsi, rax	# _64, ivtmp.657
	jne	.L208	#,
.L197:
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	lea	r12, _ZSt4cout[rip]	# tmp293,
	mov	edx, 35	#,
	lea	rsi, .LC21[rip]	# tmp251,
# src/bfs_levels.cpp:48:     );
	mov	r15d, DWORD PTR [rcx]	# max_distance, *SR.209_55
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	rdi, r12	#, tmp293
.LEHB8:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, r13d	#, __ret
	mov	rdi, r12	#, tmp293
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _36, tmp319
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 31	#,
	lea	rsi, .LC22[rip]	# tmp254,
	mov	rdi, r12	#, tmp293
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, ebx	#, visited_count
	mov	rdi, r12	#, tmp293
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _39, tmp320
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 47	#,
	lea	rsi, .LC23[rip]	# tmp257,
	mov	rdi, r12	#, tmp293
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, r15d	#, max_distance
	mov	rdi, r12	#, tmp293
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _42, tmp321
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rax, QWORD PTR _ZSt4cout[rip]	# cout._vptr.basic_ostream, cout._vptr.basic_ostream
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	lea	rsi, .LC24[rip]	# tmp267,
	mov	rdi, r12	#, tmp293
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rdx, QWORD PTR -24[rax]	# _68, MEM[(long int *)_65 + -24B]
	add	rdx, r12	# _68, tmp293
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rdx]	# tmp264, _68->_M_flags
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	QWORD PTR 8[rdx], 9	# _68->_M_precision,
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	and	eax, -261	# tmp264,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp266,
	mov	DWORD PTR 24[rdx], eax	# MEM[(_Ios_Fmtflags &)_68 + 24], tmp266
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 25	#,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovsd	xmm0, QWORD PTR -168[rbp]	#, %sfp
	mov	rdi, r12	#, tmp293
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _69, tmp322
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 4	#,
	lea	rsi, .LC25[rip]	# tmp270,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE8:
# src/bfs_levels.cpp:58: }
	mov	rdi, r14	#, tmp290
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp273,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_levels.cpp:57:     return 0;
	xor	eax, eax	# <retval>
.L178:
# src/bfs_levels.cpp:58: }
	mov	rdx, QWORD PTR -56[rbp]	# tmp342, D.107244
	sub	rdx, QWORD PTR fs:40	# tmp342, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L244	#,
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
.L218:
	.cfi_restore_state
# src/bfs_levels.cpp:11:     int n = 5000;
	mov	r13d, 5000	# __ret,
	lea	r12, -128[rbp]	# tmp291,
	jmp	.L179	#
.L248:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	r12, -128[rbp]	# tmp291,
	xor	edx, edx	#
	mov	rdi, r14	#, tmp292
	mov	rsi, r12	#, tmp291
.LEHB9:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE9:
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR -96[rbp], rax	# D.96618._M_dataplus._M_p, _87
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	rdi, rax	# _87, tmp312
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR -128[rbp]	# MEM[(long unsigned int *)_231], MEM[(long unsigned int *)_231]
	mov	QWORD PTR -80[rbp], rax	# D.96618.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_231]
.L183:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp188
	mov	rsi, r13	#, _2
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L185	#
.L184:
	lea	r12, -128[rbp]	# tmp291,
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rax, rax	# tmp188
	je	.L185	#,
	mov	rdi, r15	# _87, _87
	jmp	.L183	#
.L219:
# src/bfs_levels.cpp:43:     );
	xor	ebx, ebx	# visited_count
	jmp	.L197	#
.L251:
	vzeroupper
	jmp	.L200	#
.L250:
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 83	#,
	lea	rsi, .LC19[rip]	# tmp215,
	lea	rdi, _ZSt4cerr[rip]	# tmp216,
.LEHB10:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE10:
.L196:
# src/bfs_levels.cpp:24:         return 1;
	mov	eax, 1	# <retval>,
	jmp	.L178	#
.L220:
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	vpxor	xmm0, xmm0, xmm0	# _205
	xor	r9d, r9d	# niters_vector_mult_vf.628
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	xor	ebx, ebx	# stmp__172.651
	jmp	.L198	#
.L188:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp338, D.107244
	sub	rax, QWORD PTR fs:40	# tmp338, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L244	#,
	lea	rdi, .LC18[rip]	# tmp206,
.LEHB11:
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE11:
.L247:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR -56[rbp]	# tmp336, D.107244
	sub	rax, QWORD PTR fs:40	# tmp336, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L244	#,
	lea	rdi, .LC17[rip]	# tmp186,
.LEHB12:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.LEHE12:
.L244:
# src/bfs_levels.cpp:58: }
	call	__stack_chk_fail@PLT	#
.L249:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp337, D.107244
	sub	rax, QWORD PTR fs:40	# tmp337, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L244	#,
	lea	rdi, .LC18[rip]	# tmp201,
.LEHB13:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.LEHE13:
.L222:
	endbr64	
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp213, tmp323
	mov	r12, rdx	# tmp214, tmp324
	vzeroupper
	jmp	.L195	#
.L225:
	endbr64	
# src/bfs_levels.cpp:58: }
	mov	rbx, rax	# tmp282, tmp326
	jmp	.L214	#
.L226:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	r13, rax	# tmp209, tmp315
	mov	r12, rdx	# tmp211, tmp316
	jmp	.L193	#
.L224:
	endbr64	
# src/graph.hpp:8: struct Graph {
	mov	rbx, rax	# tmp281, tmp327
	vzeroupper
	jmp	.L215	#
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
	.uleb128 .L224-.LFB4789
	.uleb128 0
	.uleb128 .LEHB8-.LFB4789
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L225-.LFB4789
	.uleb128 0
	.uleb128 .LEHB9-.LFB4789
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L222-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB10-.LFB4789
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB4789
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L226-.LFB4789
	.uleb128 0x3
	.uleb128 .LEHB12-.LFB4789
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L222-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB13-.LFB4789
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L226-.LFB4789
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
.L193:
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	.cfi_escape 0x10,0x6,0x2,0x76,0
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	cmp	DWORD PTR [rbx], 0	# *_99,
	je	.L252	#,
.L194:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r14	#, tmp292
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, r13	# tmp213, tmp209
.L195:
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	dec	r12	# tmp214
	jne	.L253	#,
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 59	#,
	lea	rsi, .LC26[rip]	# tmp276,
	lea	rdi, _ZSt4cerr[rip]	# tmp277,
.LEHB14:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE14:
# src/bfs_levels.cpp:19:         }
	call	__cxa_end_catch@PLT	#
	jmp	.L196	#
.L214:
# src/bfs_levels.cpp:58: }
	mov	rdi, r14	#, tmp290
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L215:
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp286,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR -56[rbp]	# tmp341, D.107244
	sub	rax, QWORD PTR fs:40	# tmp341, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L245	#,
.L216:
	mov	rdi, rbx	#, tmp281
.L246:
.LEHB15:
	call	_Unwind_Resume@PLT	#
.LEHE15:
.L253:
	mov	rax, QWORD PTR -56[rbp]	# tmp339, D.107244
	sub	rax, QWORD PTR fs:40	# tmp339, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L246	#,
.L245:
	call	__stack_chk_fail@PLT	#
.L223:
	endbr64	
# src/bfs_levels.cpp:19:         }
	mov	rbx, rax	# tmp278, tmp325
	vzeroupper
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR -56[rbp]	# tmp340, D.107244
	sub	rax, QWORD PTR fs:40	# tmp340, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L216	#,
	jmp	.L245	#
.L252:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_99, _100
	jmp	.L194	#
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
	.uleb128 .L223-.LCOLDB27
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
.LC11:
	.long	-1
	.long	1072693247
	.align 8
.LC13:
	.long	0
	.long	1106247680
	.align 8
.LC14:
	.long	0
	.long	1005584384
	.align 8
.LC15:
	.long	0
	.long	1072693248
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
