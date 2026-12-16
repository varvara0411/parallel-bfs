	.file	"bfs_levels.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -masm=intel -O1 -std=c++17 -ftree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNSt6vectorIhSaIhEED2Ev,"axG",@progbits,_ZNSt6vectorIhSaIhEED5Ev,comdat
	.align 2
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
	je	.L4	#,
# /usr/include/c++/13/bits/stl_vector.h:733:       ~vector() _GLIBCXX_NOEXCEPT
	sub	rsp, 8	#,
	.cfi_def_cfa_offset 16
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.66103._M_end_of_storage
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
	call	_ZdlPvm@PLT	#
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	add	rsp, 8	#,
	.cfi_def_cfa_offset 8
	ret	
.L4:
	ret	
	.cfi_endproc
.LFE5113:
	.size	_ZNSt6vectorIhSaIhEED2Ev, .-_ZNSt6vectorIhSaIhEED2Ev
	.weak	_ZNSt6vectorIhSaIhEED1Ev
	.set	_ZNSt6vectorIhSaIhEED1Ev,_ZNSt6vectorIhSaIhEED2Ev
	.section	.text._ZNSt6vectorIiSaIiEED2Ev,"axG",@progbits,_ZNSt6vectorIiSaIiEED5Ev,comdat
	.align 2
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
	je	.L10	#,
# /usr/include/c++/13/bits/stl_vector.h:733:       ~vector() _GLIBCXX_NOEXCEPT
	sub	rsp, 8	#,
	.cfi_def_cfa_offset 16
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 16[rdi]	# MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.71854._M_end_of_storage, MEM[(struct _Vector_base *)this_4(D)]._M_impl.D.71854._M_end_of_storage
	sub	rsi, rax	# tmp87, _10
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rax	#, _10
	call	_ZdlPvm@PLT	#
# /usr/include/c++/13/bits/stl_vector.h:738:       }
	add	rsp, 8	#,
	.cfi_def_cfa_offset 8
	ret	
.L10:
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
	.weak	_ZNSt6vectorIiSaIiEE7reserveEm
	.type	_ZNSt6vectorIiSaIiEE7reserveEm, @function
_ZNSt6vectorIiSaIiEE7reserveEm:
.LFB5145:
	.cfi_startproc
	endbr64	
	push	r14	#
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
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
	mov	rax, rsi	# tmp124, __n
	shr	rax, 61	# tmp124,
	jne	.L20	#,
	mov	rbx, rdi	# this, tmp121
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rdx, QWORD PTR [rdi]	# _18, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1080: 			 - this->_M_impl._M_start); }
	mov	rax, QWORD PTR 16[rdi]	# tmp109, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_end_of_storage
	sub	rax, rdx	# tmp109, _18
	sar	rax, 2	# tmp112,
# /usr/include/c++/13/bits/vector.tcc:72:       if (this->capacity() < __n)
	cmp	rax, rsi	# tmp112, __n
	jnb	.L13	#,
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	r13, QWORD PTR 8[rdi]	# _32, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_finish
	sub	r13, rdx	# _32, _18
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbp, 0[0+rsi*4]	# _42,
	mov	rdi, rbp	#, _42
	call	_Znwm@PLT	#
	mov	r12, rax	# _43, tmp123
# /usr/include/c++/13/bits/vector.tcc:80: 	      _S_relocate(this->_M_impl._M_start, this->_M_impl._M_finish,
	mov	r14, QWORD PTR [rbx]	# _2, this_14(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rdx, QWORD PTR 8[rbx]	# _26, this_14(D)->D.72515._M_impl.D.71854._M_finish
	sub	rdx, r14	# _26, _2
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _26
	jg	.L21	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _2
	je	.L18	#,
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _7, this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _7, _2
	jmp	.L17	#
.L20:
# /usr/include/c++/13/bits/vector.tcc:71: 	__throw_length_error(__N("vector::reserve"));
	lea	rdi, .LC0[rip]	# tmp108,
	call	_ZSt20__throw_length_errorPKc@PLT	#
.L21:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, r14	#, _2
	mov	rdi, rax	#, _43
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:95: 			- this->_M_impl._M_start);
	mov	rsi, QWORD PTR 16[rbx]	# _7, this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r14	# _7, _2
.L17:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r14	#, _2
	call	_ZdlPvm@PLT	#
.L18:
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp119, _43
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	vmovq	xmm1, r12	# _43, _43
	vpinsrq	xmm0, xmm1, r13, 1	# tmp118, _43, tmp119
	vmovdqu	XMMWORD PTR [rbx], xmm0	# MEM <vector(2) long unsigned int> [(int * *)this_14(D)], tmp118
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp120, _42
	mov	QWORD PTR 16[rbx], r12	# this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage, tmp120
.L13:
# /usr/include/c++/13/bits/vector.tcc:100:     }
	pop	rbx	#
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
	.cfi_endproc
.LFE5145:
	.size	_ZNSt6vectorIiSaIiEE7reserveEm, .-_ZNSt6vectorIiSaIiEE7reserveEm
	.section	.rodata._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_.str1.1,"aMS",@progbits,1
.LC1:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,"axG",@progbits,_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,comdat
	.align 2
	.weak	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.type	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, @function
_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_:
.LFB5387:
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
	sub	rsp, 24	#,
	.cfi_def_cfa_offset 80
	mov	QWORD PTR [rsp], rsi	# %sfp, tmp145
	mov	QWORD PTR 8[rsp], rdx	# %sfp, tmp146
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	rbp, QWORD PTR 8[rdi]	# _48, MEM[(const struct vector *)this_18(D)].D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	r13, QWORD PTR [rdi]	# _49, MEM[(const struct vector *)this_18(D)].D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	rax, rbp	# tmp124, _48
	sub	rax, r13	# tmp124, _49
	sar	rax, 2	# tmp125,
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	movabs	rdx, 2305843009213693951	# tmp126,
	cmp	rax, rdx	# tmp125, tmp126
	je	.L39	#,
	mov	rbx, rdi	# this, tmp144
# /usr/include/c++/13/bits/stl_algobase.h:263: 	return __b;
	cmp	rbp, r13	# _48, _49
	mov	edx, 1	# tmp143,
	cmovne	rdx, rax	# tmp125,, _56
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	add	rax, rdx	# __len, _56
	jc	.L25	#,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	r14, 2305843009213693951	# tmp148,
	cmp	rax, r14	# __len, tmp148
	cmovbe	r14, rax	# __len,, iftmp.41_43
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, QWORD PTR [rsp]	# _31, %sfp
	sub	r15, r13	# _31, _49
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	r12d, 0	# iftmp.32_24,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rax, rax	# __len
	je	.L26	#,
	jmp	.L33	#
.L39:
# /usr/include/c++/13/bits/stl_vector.h:1899: 	  __throw_length_error(__N(__s));
	lea	rdi, .LC1[rip]	# tmp127,
	call	_ZSt20__throw_length_errorPKc@PLT	#
.L40:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r15	#, _31
	mov	rsi, r13	#, _49
	mov	rdi, r12	#, iftmp.32_24
	call	memmove@PLT	#
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	r15, 4[r12+r15]	# __new_finish,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rax, QWORD PTR [rsp]	# __position, %sfp
	sub	rbp, rax	# _35, __position
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rbp, rbp	# _35
	jg	.L28	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	add	r15, rbp	# _20, _35
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbx]	# _12, this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r13	# _12, _49
	jmp	.L32	#
.L25:
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	r15, QWORD PTR [rsp]	# _31, %sfp
	sub	r15, r13	# _31, _49
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	r14, 2305843009213693951	# iftmp.41_43,
.L33:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rdi, 0[0+r14*4]	# tmp128,
	call	_Znwm@PLT	#
	mov	r12, rax	# iftmp.32_24, tmp147
.L26:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	rax, QWORD PTR 8[rsp]	# __args#0, %sfp
	mov	eax, DWORD PTR [rax]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
	mov	DWORD PTR [r12+r15], eax	# *_2, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	r15, r15	# _31
	jg	.L40	#,
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	r15, 4[r12+r15]	# __new_finish,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	mov	rax, QWORD PTR [rsp]	# __position, %sfp
	sub	rbp, rax	# _35, __position
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rbp, rbp	# _35
	jle	.L30	#,
.L28:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, rbp	#, _35
	mov	rsi, QWORD PTR [rsp]	#, %sfp
	mov	rdi, r15	#, __new_finish
	call	memcpy@PLT	#
.L30:
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	add	r15, rbp	# _20, _35
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _49
	je	.L31	#,
# /usr/include/c++/13/bits/vector.tcc:520: 		    this->_M_impl._M_end_of_storage - __old_start);
	mov	rsi, QWORD PTR 16[rbx]	# _12, this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage
	sub	rsi, r13	# _12, _49
.L32:
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _49
	call	_ZdlPvm@PLT	#
.L31:
# /usr/include/c++/13/bits/vector.tcc:521:       this->_M_impl._M_start = __new_start;
	vmovq	xmm1, r12	# iftmp.32_24, iftmp.32_24
	vpinsrq	xmm0, xmm1, r15, 1	# tmp139, iftmp.32_24, _20
	vmovdqu	XMMWORD PTR [rbx], xmm0	# MEM <vector(2) long unsigned int> [(int * *)this_18(D)], tmp139
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	lea	rax, [r12+r14*4]	# tmp141,
	mov	QWORD PTR 16[rbx], rax	# this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage, tmp141
# /usr/include/c++/13/bits/vector.tcc:524:     }
	add	rsp, 24	#,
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
	.cfi_endproc
.LFE5387:
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata._Z10bfs_levelsRK5Graphi.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._Z10bfs_levelsRK5Graphi,"axG",@progbits,_Z10bfs_levelsRK5Graphi,comdat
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
	sub	rsp, 224	#,
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	mov	DWORD PTR 108[rsp], edx	# start, start
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	rax, QWORD PTR fs:40	# tmp349, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 216[rsp], rax	# D.106803, tmp349
	xor	eax, eax	# tmp349
# src/bfs_levels.hpp:9:     std::vector<int> distance(graph.n, -1);
	movsx	rbx, DWORD PTR [rsi]	# _2, graph_36(D)->n
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rbx	# tmp350, _2
	shr	rax, 61	# tmp350,
	jne	.L114	#,
	mov	r14, rdi	# <retval>, tmp342
	mov	r12, rsi	# graph, tmp343
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp243
	vmovdqu	XMMWORD PTR [rdi], xmm0	# MEM <vector(2) long unsigned int> [(int * *)distance_37(D)], tmp243
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rbx, rbx	# _2
	je	.L44	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# _138,
	mov	rdi, rbx	#, _138
.LEHB0:
	call	_Znwm@PLT	#
.LEHE0:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r14], rax	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start, _139
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	rcx, [rax+rbx]	# _129,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r14], rcx	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage, _129
	mov	rdx, rax	# ivtmp.483, _139
	sub	rbx, 4	# _348,
	mov	r8, rbx	# _349, _348
	shr	r8, 2	# _349,
	lea	rdi, 1[r8]	# niters.391,
	cmp	rbx, 24	# _348,
	jbe	.L94	#,
	mov	rsi, rdi	# bnd.392, niters.391
	shr	rsi, 3	# bnd.392,
	sal	rsi, 5	# tmp246,
	add	rsi, rax	# _253, _139
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	vpcmpeqd	ymm0, ymm0, ymm0	# tmp247
.L46:
	vmovdqu	YMMWORD PTR [rdx], ymm0	# MEM <vector(8) int> [(int *)_34], tmp247
	add	rdx, 32	# ivtmp.483,
	cmp	rsi, rdx	# _253, ivtmp.483
	jne	.L46	#,
	mov	rsi, rdi	# niters_vector_mult_vf.393, niters.391
	and	rsi, -8	# niters_vector_mult_vf.393,
	lea	rdx, [rax+rsi*4]	# tmp.400,
	test	dil, 7	# niters.391,
	je	.L48	#,
.L45:
	sub	rdi, rsi	# niters.397, niters_vector_mult_vf.393
	sub	r8, rsi	# tmp250, niters_vector_mult_vf.393
	cmp	r8, 2	# tmp250,
	jbe	.L52	#,
	vpcmpeqd	xmm0, xmm0, xmm0	# tmp251
	vmovdqu	XMMWORD PTR [rax+rsi*4], xmm0	# MEM <vector(4) int> [(int *)vectp.402_401], tmp251
	mov	rax, rdi	# niters_vector_mult_vf.399, niters.397
	and	rax, -4	# niters_vector_mult_vf.399,
	lea	rdx, [rdx+rax*4]	# tmp.400,
	test	dil, 3	# niters.397,
	je	.L48	#,
.L52:
	mov	DWORD PTR [rdx], -1	# MEM[(int *)__first_382],
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	add	rdx, 4	# tmp.400,
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	cmp	rcx, rdx	# _129, tmp.400
	jne	.L52	#,
.L48:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[r14], rcx	# *distance_37(D).D.72515._M_impl.D.71854._M_finish, _129
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	eax, DWORD PTR [r12]	# _3, graph_36(D)->n
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	movsx	rdi, eax	# _4, _3
	mov	QWORD PTR [rsp], rdi	# %sfp, _4
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	test	eax, eax	# _3
	js	.L115	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp257
	vmovdqu	XMMWORD PTR 136[rsp], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)&candidates + 8B], tmp257
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	r15, QWORD PTR [rsp]	# _4, %sfp
	test	r15, r15	# _4
	je	.L55	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, r15	#, _4
.LEHB1:
	call	_Znwm@PLT	#
.LEHE1:
	jmp	.L116	#
.L114:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 216[rsp]	# tmp351, D.106803
	sub	rax, QWORD PTR fs:40	# tmp351, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L117	#,
	lea	rdi, .LC2[rip]	# tmp242,
.LEHB2:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE2:
.L117:
	call	__stack_chk_fail@PLT	#
.L94:
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	esi, 0	# niters_vector_mult_vf.393,
	jmp	.L45	#
.L115:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 216[rsp]	# tmp352, D.106803
	sub	rax, QWORD PTR fs:40	# tmp352, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L118	#,
	lea	rdi, .LC2[rip]	# tmp256,
.LEHB3:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE3:
.L100:
	endbr64	
# src/bfs_levels.hpp:51: }
	mov	rbx, rax	# tmp331, tmp347
	jmp	.L90	#
.L118:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	call	__stack_chk_fail@PLT	#
.L116:
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rbx, rax	# _148, tmp345
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 128[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start, _148
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	rdx, r15	# _4, _4
	lea	rax, [rax+r15]	# _143,
	mov	QWORD PTR 72[rsp], rax	# %sfp, _143
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 144[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage, _143
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	esi, 0	#,
	mov	rdi, rbx	#, _148
	call	memset@PLT	#
.L92:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	rax, QWORD PTR 72[rsp]	# _143, %sfp
	mov	QWORD PTR 136[rsp], rax	# candidates.D.66764._M_impl.D.66103._M_finish, _143
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp263
	vmovdqa	XMMWORD PTR 160[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], tmp263
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 176[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vmovdqa	XMMWORD PTR 192[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&next], tmp263
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 208[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage,
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	movsx	rsi, DWORD PTR [r12]	# graph_36(D)->n, graph_36(D)->n
	lea	rdi, 160[rsp]	# tmp267,
.LEHB4:
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:17:     next.reserve(graph.n);
	movsx	rsi, DWORD PTR [r12]	# graph_36(D)->n, graph_36(D)->n
	lea	rdi, 192[rsp]	# tmp270,
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	eax, DWORD PTR 108[rsp]	# start.21_9, start
	movsx	rcx, eax	# start.21_9, start.21_9
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	rdx, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
	mov	DWORD PTR [rdx+rcx*4], 0	# *_64,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 168[rsp]	# _156, frontier.D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 176[rsp]	# _156, frontier.D.72515._M_impl.D.71854._M_end_of_storage
	je	.L56	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], eax	# *_156, start.21_9
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# tmp273,
	mov	QWORD PTR 168[rsp], rsi	# frontier.D.72515._M_impl.D.71854._M_finish, tmp273
.L59:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	vmovdqa	xmm6, XMMWORD PTR 160[rsp]	# vect__146.426, MEM <vector(2) long unsigned int> [(const int * const &)&frontier]
	vmovdqa	XMMWORD PTR 80[rsp], xmm6	# %sfp, vect__146.426
	vmovq	r13, xmm6	# _97, vect__146.426
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	vpextrq	rax, xmm6, 1	# tmp274, vect__146.426
	cmp	r13, rax	# _97, tmp274
	je	.L57	#,
	mov	QWORD PTR 24[rsp], rbx	# %sfp, _148
	mov	rax, QWORD PTR 72[rsp]	# niters.379, %sfp
	sub	rax, rbx	# niters.379, _148
	mov	rdi, rax	# niters.379, niters.379
	mov	QWORD PTR 48[rsp], rax	# %sfp, niters.379
	and	rax, -32	# tmp276,
	add	rax, rbx	# _273, _148
	mov	QWORD PTR 32[rsp], rax	# %sfp, _273
	mov	rax, rdi	# niters.379, niters.379
	and	rdi, -32	# niters_vector_mult_vf.381,
	mov	QWORD PTR 16[rsp], rdi	# %sfp, niters_vector_mult_vf.381
	add	rdi, rbx	# tmp.382, _148
	mov	QWORD PTR 8[rsp], rdi	# %sfp, tmp.382
	mov	DWORD PTR 96[rsp], 1	# %sfp,
	dec	rax	# tmp341
	mov	QWORD PTR 40[rsp], rax	# %sfp, tmp341
	jmp	.L58	#
.L56:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	lea	rdx, 108[rsp]	# tmp277,
	lea	rdi, 160[rsp]	# tmp278,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
	jmp	.L59	#
.L95:
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	mov	rax, rbx	# tmp.388, _148
	mov	ecx, 0	# _308,
	jmp	.L60	#
.L112:
	mov	rdx, QWORD PTR 72[rsp]	# _143, %sfp
	jmp	.L65	#
.L120:
	cmp	r13d, 30	# _144,
	jbe	.L98	#,
	lea	r10, [rdi+rax]	# vectp.361,
.L70:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	vmovdqu8	ymm2, YMMWORD PTR [rbx+r8]	# tmp463, MEM <vector(32) unsigned char> [(value_type &)iftmp.14_196 + ivtmp.454_193 * 1]
	vpor	ymm0, ymm2, YMMWORD PTR [r10+r8]	# vect__15.363, tmp463, MEM <const vector(32) unsigned char> [(const uint8_t *)vectp.361_231 + ivtmp.454_193 * 1]
	vmovdqu8	YMMWORD PTR [rbx+r8], ymm0	# MEM <vector(32) unsigned char> [(value_type &)iftmp.14_196 + ivtmp.454_193 * 1], vect__15.363
	add	r8, 32	# ivtmp.454,
	cmp	r8, r9	# ivtmp.454, _404
	jne	.L70	#,
	cmp	r14d, ecx	# _357, _83
	je	.L67	#,
	vmovd	r11d, xmm1	# niters.366, niters.366
	cmp	DWORD PTR 100[rsp], 14	# %sfp,
	jbe	.L99	#,
	mov	r8d, r14d	# _173, _357
	mov	DWORD PTR 104[rsp], r14d	# %sfp, _357
.L69:
	mov	r8d, r8d	# _272, _173
	lea	r10, [rbx+r8]	# vectp_iftmp.371,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	lea	r12, [rdi+rax]	# tmp297,
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	vmovdqu8	xmm3, XMMWORD PTR [r12+r8]	# tmp465, MEM <const vector(16) unsigned char> [(const uint8_t *)vectp.374_276]
	vpor	xmm0, xmm3, XMMWORD PTR [r10]	# vect__172.376, tmp465, MEM <vector(16) unsigned char> [(value_type &)vectp_iftmp.371_271]
	vmovdqu8	XMMWORD PTR [r10], xmm0	# MEM <vector(16) unsigned char> [(value_type &)vectp_iftmp.371_271], vect__172.376
	mov	r8d, r11d	# niters_vector_mult_vf.368, niters.366
	and	r8d, -16	# niters_vector_mult_vf.368,
	mov	r10d, DWORD PTR 104[rsp]	# v, %sfp
	add	r8d, r10d	# tmp.369, v
	test	r11b, 15	# niters.366,
	je	.L67	#,
.L73:
	movsx	r8, r8d	# ivtmp.445, tmp.369
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	add	rax, rdi	# tmp304, _81
.L75:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r10d, BYTE PTR [rax+r8]	# MEM[(const uint8_t *)_280 + ivtmp.445_108 * 1], MEM[(const uint8_t *)_280 + ivtmp.445_108 * 1]
	or	BYTE PTR [rbx+r8], r10b	# MEM[(value_type &)iftmp.14_196 + ivtmp.445_108 * 1], MEM[(const uint8_t *)_280 + ivtmp.445_108 * 1]
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	r8	# ivtmp.445
	cmp	ecx, r8d	# _83, ivtmp.445
	jg	.L75	#,
.L67:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rsi, 4	# ivtmp.462,
	cmp	rsi, r15	# ivtmp.462, _342
	je	.L119	#,
.L78:
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rax, DWORD PTR [rsi]	# *SR.308_124, *SR.308_124
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	imul	rax, rdx	# _85, _84
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# _83
	jle	.L67	#,
	cmp	r13d, 14	# _144,
	jbe	.L96	#,
	lea	r8, 1[rdi+rax]	# tmp291,
	mov	r10, rbx	# tmp292, _148
	sub	r10, r8	# tmp292, tmp291
	mov	r8d, 0	# ivtmp.437,
	cmp	r10, 30	# tmp292,
	ja	.L120	#,
.L68:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	add	rax, rdi	# tmp306, _81
.L76:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	r10d, BYTE PTR [rax+r8]	# MEM[(const uint8_t *)_114 + ivtmp.437_117 * 1], MEM[(const uint8_t *)_114 + ivtmp.437_117 * 1]
	or	BYTE PTR [rbx+r8], r10b	# MEM[(value_type &)iftmp.14_196 + ivtmp.437_117 * 1], MEM[(const uint8_t *)_114 + ivtmp.437_117 * 1]
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	r8	# ivtmp.437
	cmp	rdx, r8	# _84, ivtmp.437
	jne	.L76	#,
	jmp	.L67	#
.L98:
	mov	r11d, ecx	# niters.366, _83
	mov	r8d, 0	# _173,
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 104[rsp], 0	# %sfp,
	jmp	.L69	#
.L99:
	mov	r8d, r14d	# tmp.369, _357
	jmp	.L73	#
.L96:
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	mov	r8d, 0	# ivtmp.437,
	jmp	.L68	#
.L119:
	mov	r14, QWORD PTR 64[rsp]	# <retval>, %sfp
	mov	r12, QWORD PTR 56[rsp]	# graph, %sfp
.L66:
# /usr/include/c++/13/bits/stl_vector.h:1606:       { _M_erase_at_end(this->_M_impl._M_start); }
	mov	rax, QWORD PTR 192[rsp]	# _161, next.D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	rax, QWORD PTR 200[rsp]	# _161, next.D.72515._M_impl.D.71854._M_finish
	je	.L79	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 200[rsp], rax	# next.D.72515._M_impl.D.71854._M_finish, _161
.L79:
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 124[rsp], 0	# v,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	cmp	DWORD PTR [r12], 0	# graph_36(D)->n,
	jle	.L80	#,
	mov	r13d, 0	# ivtmp.430,
	jmp	.L83	#
.L82:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	lea	rdx, 124[rsp]	# tmp311,
	lea	rdi, 192[rsp]	# tmp312,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE4:
.L81:
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r15d	# tmp313
	mov	DWORD PTR 124[rsp], r15d	# v, tmp313
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r13	# ivtmp.430
	cmp	DWORD PTR [r12], r13d	# graph_36(D)->n, ivtmp.430
	jle	.L80	#,
.L83:
	mov	r15d, r13d	# _118, ivtmp.430
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR [rbx+r13], 0	# MEM[(value_type &)iftmp.14_196 + ivtmp.430_86 * 1],
	je	.L81	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
	lea	rax, [rax+r13*4]	# _93,
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_93,
	jne	.L81	#,
# src/bfs_levels.hpp:41:                 distance[v] = level + 1;
	mov	edi, DWORD PTR 96[rsp]	# ivtmp.475, %sfp
	mov	DWORD PTR [rax], edi	# *_93, ivtmp.475
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 200[rsp]	# _163, next.D.72515._M_impl.D.71854._M_finish
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 208[rsp]	# _163, next.D.72515._M_impl.D.71854._M_end_of_storage
	je	.L82	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], r13d	# *_163, ivtmp.430
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# tmp310,
	mov	QWORD PTR 200[rsp], rsi	# next.D.72515._M_impl.D.71854._M_finish, tmp310
	jmp	.L81	#
.L80:
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rax, QWORD PTR 176[rsp]	# _96, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	xmm0, XMMWORD PTR 192[rsp]	# vect__97.420, MEM <vector(2) long unsigned int> [(int * *)&next]
	mov	r13, QWORD PTR 192[rsp]	# _97, MEM[(const struct _Vector_impl_data &)&next]._M_start
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	XMMWORD PTR 160[rsp], xmm0	# MEM <vector(2) long unsigned int> [(int * *)&frontier], vect__97.420
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 208[rsp]	# MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
	mov	QWORD PTR 176[rsp], rdx	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	vmovdqa	xmm5, XMMWORD PTR 80[rsp]	# vect__146.426, %sfp
	vmovdqa	XMMWORD PTR 192[rsp], xmm5	# MEM <vector(2) long unsigned int> [(int * *)&next], vect__146.426
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 208[rsp], rax	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, _96
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	inc	DWORD PTR 96[rsp]	# %sfp
	vmovq	rdx, xmm0	# tmp315, vect__97.420
	vpextrq	rax, xmm0, 1	# tmp316, vect__97.420
	cmp	rdx, rax	# tmp315, tmp316
	je	.L57	#,
	vmovdqa	XMMWORD PTR 80[rsp], xmm0	# %sfp, vect__97.420
.L58:
	vmovdqa	xmm4, XMMWORD PTR 80[rsp]	# vect__146.426, %sfp
	vpextrq	r15, xmm4, 1	# _342, vect__146.426
	vmovq	rsi, xmm4	# ivtmp.462, vect__146.426
	mov	rdi, rsi	# _339, ivtmp.462
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	cmp	QWORD PTR 72[rsp], rbx	# %sfp, _148
	je	.L85	#,
	cmp	QWORD PTR 40[rsp], 30	# %sfp,
	jbe	.L95	#,
	mov	rax, QWORD PTR 24[rsp]	# ivtmp.469, %sfp
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	vpxor	xmm0, xmm0, xmm0	# tmp280
	mov	rdx, QWORD PTR 32[rsp]	# _273, %sfp
.L61:
	vmovdqu8	YMMWORD PTR [rax], ymm0	# MEM <vector(32) unsigned char> [(unsigned char *)_76], tmp280
	add	rax, 32	# ivtmp.469,
	cmp	rax, rdx	# ivtmp.469, _273
	jne	.L61	#,
	test	BYTE PTR 48[rsp], 31	# %sfp,
	je	.L85	#,
	mov	rcx, QWORD PTR 16[rsp]	# _308, %sfp
	mov	rax, QWORD PTR 8[rsp]	# tmp.388, %sfp
.L60:
	mov	rdx, QWORD PTR 48[rsp]	# niters.385, %sfp
	sub	rdx, rcx	# niters.385, _308
	lea	r8, -1[rdx]	# tmp282,
	cmp	r8, 14	# tmp282,
	jbe	.L112	#,
	vpxor	xmm0, xmm0, xmm0	# tmp283
	vmovdqu8	XMMWORD PTR [rbx+rcx], xmm0	# MEM <vector(16) unsigned char> [(unsigned char *)vectp_iftmp.390_338], tmp283
	mov	rcx, rdx	# niters_vector_mult_vf.387, niters.385
	and	rcx, -16	# niters_vector_mult_vf.387,
	add	rax, rcx	# tmp.388, niters_vector_mult_vf.387
	test	dl, 15	# niters.385,
	je	.L85	#,
	mov	rdx, QWORD PTR 72[rsp]	# _143, %sfp
.L65:
	mov	BYTE PTR [rax], 0	# MEM[(unsigned char *)__first_321],
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	inc	rax	# tmp.388
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	cmp	rdx, rax	# _143, tmp.388
	jne	.L65	#,
.L85:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	cmp	rdi, r15	# _339, _342
	je	.L66	#,
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	rdi, QWORD PTR 8[r12]	# _81, MEM[(const struct vector *)graph_36(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	mov	ecx, DWORD PTR [r12]	# _83, graph_36(D)->n
	movsx	rdx, ecx	# _84, _83
	mov	r9d, ecx	# bnd.354, _83
	shr	r9d, 5	# bnd.354,
	mov	r9d, r9d	# bnd.354, bnd.354
	sal	r9, 5	# _404,
	mov	eax, ecx	# _357, _83
	and	eax, -32	# _357,
	lea	r13d, -1[rcx]	# _144,
	mov	r11d, ecx	# niters.366, _83
	and	r11d, 31	# niters.366,
	vmovd	xmm1, r11d	# niters.366, niters.366
	dec	r11d	# tmp339
	mov	DWORD PTR 100[rsp], r11d	# %sfp, tmp339
	mov	QWORD PTR 64[rsp], r14	# %sfp, <retval>
	mov	r14d, eax	# _357, _357
	mov	QWORD PTR 56[rsp], r12	# %sfp, graph
	jmp	.L78	#
.L57:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rdi, QWORD PTR 192[rsp]	# _178, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rdi, rdi	# _178
	je	.L86	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 208[rsp]	# tmp317, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_end_of_storage
	sub	rsi, rdi	# tmp317, _178
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L86:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _97
	je	.L87	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, QWORD PTR 176[rsp]	# tmp319, MEM[(struct _Vector_base *)&frontier]._M_impl.D.71854._M_end_of_storage
	sub	rsi, r13	# tmp319, _97
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r13	#, _97
	call	_ZdlPvm@PLT	#
.L87:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbx, rbx	# _148
	je	.L41	#,
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rsi, QWORD PTR [rsp]	#, %sfp
	mov	rdi, rbx	#, _148
	call	_ZdlPvm@PLT	#
.L41:
# src/bfs_levels.hpp:51: }
	mov	rax, QWORD PTR 216[rsp]	# tmp354, D.106803
	sub	rax, QWORD PTR fs:40	# tmp354, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L121	#,
	mov	rax, r14	#, <retval>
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
.L101:
	.cfi_restore_state
	endbr64	
	mov	rbx, rax	# tmp324, tmp346
	lea	rdi, 192[rsp]	# tmp322,
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	lea	rdi, 160[rsp]	# tmp327,
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	lea	rdi, 128[rsp]	# tmp330,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
.L90:
	mov	rdi, r14	#, <retval>
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 216[rsp]	# tmp353, D.106803
	sub	rax, QWORD PTR fs:40	# tmp353, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L91	#,
	call	__stack_chk_fail@PLT	#
.L91:
	mov	rdi, rbx	#, tmp331
.LEHB5:
	call	_Unwind_Resume@PLT	#
.LEHE5:
.L55:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 128[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 144[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	ebx, 0	# _148,
	mov	QWORD PTR 72[rsp], 0	# %sfp,
	jmp	.L92	#
.L44:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	ecx, 0	# _129,
	jmp	.L48	#
.L121:
# src/bfs_levels.hpp:51: }
	call	__stack_chk_fail@PLT	#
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
	.uleb128 .L100-.LFB3880
	.uleb128 0
	.uleb128 .LEHB2-.LFB3880
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB3880
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L100-.LFB3880
	.uleb128 0
	.uleb128 .LEHB4-.LFB3880
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L101-.LFB3880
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
	.weak	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv
	.type	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv, @function
_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv:
.LFB5691:
	.cfi_startproc
	endbr64	
	mov	rdx, rdi	# this, tmp224
	lea	rsi, 1792[rdi]	# _33,
# /usr/include/c++/13/bits/random.tcc:397:     mersenne_twister_engine<_UIntType, __w, __n, __m, __r, __a, __u, __d,
	mov	rax, rdi	# ivtmp.571, this
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rcx, -2147483648	# tmp148,
	vpbroadcastq	ymm5, rcx	# tmp147, tmp148
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	ecx, 2147483647	# tmp153,
	vpbroadcastq	ymm4, rcx	# tmp152, tmp153
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	ecx, 1	# tmp159,
	vpbroadcastq	ymm3, rcx	# tmp158, tmp159
	vpxor	xmm6, xmm6, xmm6	# tmp160
	mov	ecx, 2567483615	# tmp163,
	vpbroadcastq	ymm2, rcx	# tmp162, tmp163
.L123:
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm4, YMMWORD PTR 8[rax]	# vect__5.521, tmp152, MEM <vector(4) long unsigned int> [(long unsigned int *)_214 + 8B]
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm5, YMMWORD PTR [rax], 248	# vect___y_46.522, tmp147, MEM <vector(4) long unsigned int> [(long unsigned int *)_214],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	ymm1, ymm0, 1	# vect__8.526, vect___y_46.522,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm3	# vect__10.528, vect___y_46.522, tmp158
	vpcmpeqq	ymm0, ymm0, ymm6	# tmp164, vect__10.528, tmp160
	vpandn	ymm0, ymm0, ymm2	# vect_iftmp.530, tmp164, tmp162
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpternlogq	ymm0, ymm1, YMMWORD PTR 3176[rax], 150	# vect__11.531, vect__8.526, MEM <vector(4) long unsigned int> [(long unsigned int *)_214 + 3176B],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vmovdqu	YMMWORD PTR [rax], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)_214], vect__11.531
	add	rax, 32	# ivtmp.571,
	cmp	rsi, rax	# _33, ivtmp.571
	jne	.L123	#,
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp175,
	vpbroadcastq	xmm0, rax	# tmp174, tmp175
	vpand	xmm0, xmm0, XMMWORD PTR 1800[rdx]	# vect__137.543, tmp174, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1800B]
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, -2147483648	# tmp170,
	vpbroadcastq	xmm1, rax	# tmp169, tmp170
	vpternlogq	xmm0, xmm1, XMMWORD PTR 1792[rdx], 248	# vect___y_138.544, tmp169, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1792B],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vpsrlq	xmm2, xmm0, 1	# vect__141.548, vect___y_138.544,
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	eax, 1	# tmp181,
	vpbroadcastq	xmm1, rax	# tmp180, tmp181
	vpand	xmm0, xmm0, xmm1	# vect__143.550, vect___y_138.544, tmp180
	vpxor	xmm1, xmm1, xmm1	# tmp182
	vpcmpeqq	xmm0, xmm0, xmm1	# tmp186, vect__143.550, tmp182
	mov	eax, 2567483615	# tmp185,
	vpbroadcastq	xmm1, rax	# tmp184, tmp185
	vpandn	xmm0, xmm0, xmm1	# vect_iftmp.18_145.552, tmp186, tmp184
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	vpternlogq	xmm0, xmm2, XMMWORD PTR 4968[rdx], 150	# vect__146.553, vect__141.548, MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 4968B],
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	vmovdqu	XMMWORD PTR 1792[rdx], xmm0	# MEM <vector(2) long unsigned int> [(long unsigned int *)this_40(D) + 1792B], vect__146.553
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, QWORD PTR 1808[rdx]	# tmp188, this_40(D)->_M_x[226]
	and	rax, -2147483648	# tmp188,
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rcx, QWORD PTR 1816[rdx]	# tmp190, this_40(D)->_M_x[227]
	and	ecx, 2147483647	# tmp190,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	or	rax, rcx	# __y, tmp190
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	mov	rcx, rax	# tmp192, __y
	shr	rcx	# tmp192
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	xor	rcx, QWORD PTR 4984[rdx]	# _193, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# _194,
	mov	esi, 2567483615	# tmp222,
	cmovne	rax, rsi	# _194,, _194, tmp222
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rcx, rax	# tmp193, _194
	mov	QWORD PTR 1808[rdx], rcx	# this_40(D)->_M_x[226], tmp193
	lea	rcx, 1816[rdx]	# ivtmp.561,
	lea	rsi, 4984[rdx]	# _199,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rax, -2147483648	# tmp198,
	vpbroadcastq	ymm4, rax	# tmp197, tmp198
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	eax, 2147483647	# tmp203,
	vpbroadcastq	ymm3, rax	# tmp202, tmp203
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	mov	eax, 1	# tmp209,
	vpbroadcastq	ymm2, rax	# tmp208, tmp209
	vpxor	xmm5, xmm5, xmm5	# tmp210
	mov	eax, 2567483615	# tmp213,
	vpbroadcastq	ymm1, rax	# tmp212, tmp213
.L125:
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	vpand	ymm0, ymm3, YMMWORD PTR 8[rcx]	# vect__16.499, tmp202, MEM <vector(4) long unsigned int> [(long unsigned int *)_183 + 8B]
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	vpternlogq	ymm0, ymm4, YMMWORD PTR [rcx], 248	# vect___y_44.500, tmp197, MEM <vector(4) long unsigned int> [(long unsigned int *)_183],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vpsrlq	ymm6, ymm0, 1	# vect__19.504, vect___y_44.500,
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpand	ymm0, ymm0, ymm2	# vect__21.506, vect___y_44.500, tmp208
	vpcmpeqq	ymm0, ymm0, ymm5	# tmp214, vect__21.506, tmp210
	vpandn	ymm0, ymm0, ymm1	# vect_iftmp.508, tmp214, tmp212
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	vpternlogq	ymm0, ymm6, YMMWORD PTR -1816[rcx], 150	# vect__22.509, vect__19.504, MEM <vector(4) long unsigned int> [(long unsigned int *)_183 + -1816B],
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	vmovdqu	YMMWORD PTR [rcx], ymm0	# MEM <vector(4) long unsigned int> [(long unsigned int *)_183], vect__22.509
	add	rcx, 32	# ivtmp.561,
	cmp	rsi, rcx	# _199, ivtmp.561
	jne	.L125	#,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rax, QWORD PTR 4984[rdx]	# tmp216, this_40(D)->_M_x[623]
	and	rax, -2147483648	# tmp216,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rcx, QWORD PTR [rdx]	# tmp218, this_40(D)->_M_x[0]
	and	ecx, 2147483647	# tmp218,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rax, rcx	# __y, tmp218
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	mov	rcx, rax	# tmp220, __y
	shr	rcx	# tmp220
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	xor	rcx, QWORD PTR 3168[rdx]	# _29, this_40(D)->_M_x[396]
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# _30,
	mov	esi, 2567483615	# tmp223,
	cmovne	rax, rsi	# _30,, _30, tmp223
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rcx, rax	# tmp221, _30
	mov	QWORD PTR 4984[rdx], rcx	# this_40(D)->_M_x[623], tmp221
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[rdx], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:425:     }
	ret	
	.cfi_endproc
.LFE5691:
	.size	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv, .-_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv
	.section	.text._Z14generate_graphidj,"axG",@progbits,_Z14generate_graphidj,comdat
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
	mov	r13, rdi	# <retval>, tmp199
	mov	DWORD PTR 28[rsp], esi	# %sfp, n
	vmovsd	QWORD PTR 8[rsp], xmm0	# %sfp, tmp201
	mov	ebx, edx	# seed, tmp202
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	rax, QWORD PTR fs:40	# tmp206, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 5048[rsp], rax	# D.106976, tmp206
	xor	eax, eax	# tmp206
# src/graph.hpp:13:         : n(vertices),
	mov	DWORD PTR [rdi], esi	# *graph_8(D).n, n
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	movsx	rbp, esi	# _48, n
	mov	QWORD PTR 40[rsp], rbp	# %sfp, _48
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	imul	rbp, rbp	# powmult_77, _48
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	vpxor	xmm0, xmm0, xmm0	# tmp145
	vmovdqu	XMMWORD PTR 8[rdi], xmm0	# MEM <vector(2) long unsigned int> [(unsigned char * *)graph_8(D) + 8B], tmp145
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rbp, rbp	# powmult_77
	je	.L131	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rbp	#, powmult_77
	call	_Znwm@PLT	#
	mov	rdi, rax	# tmp146, tmp203
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[r13], rax	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start, tmp146
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r12, [rax+rbp]	# _3,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[r13], r12	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage, _3
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdx, rbp	#, powmult_77
	mov	esi, 0	#,
	call	memset@PLT	#
.L142:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[r13], r12	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _3
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	ebx, ebx	# generator__M_x_I_lsm0.584, seed
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 48[rsp], rbx	# generator._M_x[0], generator__M_x_I_lsm0.584
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	ecx, 1	# __i,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	movabs	rdi, 945986875574848801	# tmp155,
.L132:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rsi, rbx	# tmp151, generator__M_x_I_lsm0.584
	shr	rsi, 30	# tmp151,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rsi, rbx	# __x, generator__M_x_I_lsm0.584
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rsi, rsi, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	mov	rdx, rcx	# tmp153, __i
	shr	rdx, 4	# tmp153,
	mov	rax, rdx	# tmp153, tmp153
	mul	rdi	# tmp155
	shr	rdx	# tmp152
	imul	rdx, rdx, 624	# tmp156, tmp152,
	mov	rax, rcx	# __res, __i
	sub	rax, rdx	# __res, tmp156
	lea	ebx, [rax+rsi]	# generator__M_x_I_lsm0.584,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR 48[rsp+rcx*8], rbx	# MEM[(long unsigned int *)&generator + __i_52 * 8], generator__M_x_I_lsm0.584
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rcx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rcx, 624	# __i,
	jne	.L132	#,
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5040[rsp], 624	# generator._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	mov	eax, DWORD PTR 28[rsp]	# n, %sfp
	test	eax, eax	# n
	jle	.L130	#,
	lea	eax, -1[rax]	# _129,
	mov	QWORD PTR 32[rsp], rax	# %sfp, _129
	mov	r14d, 0	# ivtmp.599,
	jmp	.L141	#
.L150:
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	lea	rdi, 48[rsp]	# tmp165,
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
	jmp	.L135	#
.L138:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r12	# ivtmp.597
	cmp	r12, r15	# ivtmp.597, _55
	je	.L140	#,
.L134:
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	mov	ebp, 2	# ivtmp_2,
# /usr/include/c++/13/bits/random.tcc:3363:       _RealType __sum = _RealType(0);
	mov	ebx, 0x000000000	# __sum,
# /usr/include/c++/13/bits/random.tcc:3364:       _RealType __tmp = _RealType(1);
	vmovsd	xmm1, QWORD PTR .LC12[rip]	# __tmp,
	vmovsd	QWORD PTR [rsp], xmm1	# %sfp, __tmp
.L136:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	QWORD PTR 5040[rsp], 623	# generator._M_p,
	ja	.L150	#,
.L135:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 5040[rsp]	# _85, generator._M_p
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rdx, 1[rax]	# tmp166,
	mov	QWORD PTR 5040[rsp], rdx	# generator._M_p, tmp166
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 48[rsp+rax*8]	# __z, generator._M_x[_85]
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rdx, rax	# tmp167, __z
	shr	rdx, 11	# tmp167,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	edx, edx	# _89, tmp167
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rax, rdx	# __z, _89
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rdx, rax	# tmp168, __z
	sal	rdx, 7	# tmp168,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	edx, 2636928640	# _92,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rdx	# __z, _92
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rdx, rax	# tmp169, __z
	sal	rdx, 15	# tmp169,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	and	edx, 4022730752	# _95,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	xor	rax, rdx	# __z, _95
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	mov	rdx, rax	# _97, __z
	shr	rdx, 18	# _97,
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	xor	rax, rdx	# __z, _97
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vxorpd	xmm4, xmm4, xmm4	# tmp229
	vcvtusi2sd	xmm0, xmm4, rax	# tmp205, tmp229, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vmulsd	xmm0, xmm0, QWORD PTR [rsp]	# tmp172, tmp171, %sfp
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vmovq	xmm7, rbx	# __sum, __sum
	vaddsd	xmm6, xmm7, xmm0	# __sum, __sum, tmp172
	vmovq	rbx, xmm6	# __sum, __sum
# /usr/include/c++/13/bits/random.tcc:3368: 	  __tmp *= __r;
	fld	DWORD PTR .LC14[rip]	#
	fmul	QWORD PTR [rsp]	# %sfp
	fstp	QWORD PTR [rsp]	# %sfp
# /usr/include/c++/13/bits/random.tcc:3365:       for (size_t __k = __m; __k != 0; --__k)
	dec	rbp	# ivtmp_2
	jne	.L136	#,
# /usr/include/c++/13/bits/random.tcc:3370:       __ret = __sum / __tmp;
	vdivsd	xmm0, xmm6, QWORD PTR [rsp]	# __ret, __sum, %sfp
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vmovsd	xmm2, QWORD PTR .LC12[rip]	# tmp236,
	vcmplesd	xmm1, xmm2, xmm0	#, tmp193, tmp236, __ret
	vmovsd	xmm3, QWORD PTR .LC13[rip]	# tmp237,
	vblendvpd	xmm0, xmm0, xmm3, xmm1	# __ret, __ret, tmp237, tmp193
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vmovsd	xmm3, QWORD PTR 8[rsp]	# probability, %sfp
	vcomisd	xmm3, xmm0	# probability, __ret
	jbe	.L138	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR 0[r13]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, r14	# tmp179, ivtmp.599
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rdx, r12	# tmp181, ivtmp.597
	add	rdx, QWORD PTR 8[r13]	# tmp181, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
	mov	BYTE PTR [rdx+rax], 1	# *_24,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR 0[r13]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r12	# tmp185, ivtmp.597
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rdx, r14	# tmp187, ivtmp.599
	add	rdx, QWORD PTR 8[r13]	# tmp187, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
	mov	BYTE PTR [rdx+rax], 1	# *_30,
# src/graph.hpp:19:     }
	jmp	.L138	#
.L140:
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	mov	rdi, QWORD PTR 16[rsp]	# _122, %sfp
	cmp	QWORD PTR 40[rsp], rdi	# %sfp, _122
	je	.L130	#,
	mov	r14, QWORD PTR 16[rsp]	# ivtmp.599, %sfp
.L141:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	mov	rax, QWORD PTR 32[rsp]	# _129, %sfp
	cmp	r14, rax	# ivtmp.599, _129
	je	.L130	#,
	lea	r12, 1[r14]	# _122,
	mov	QWORD PTR 16[rsp], r12	# %sfp, _122
	mov	eax, DWORD PTR 28[rsp]	# n, %sfp
	sub	eax, 2	# tmp161,
	sub	eax, r14d	# tmp163, ivtmp.599
	lea	r15, 2[r14+rax]	# _55,
	jmp	.L134	#
.L131:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	mov	r12d, 0	# _3,
	jmp	.L142	#
.L130:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5048[rsp]	# tmp208, D.106976
	sub	rax, QWORD PTR fs:40	# tmp208, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L151	#,
	mov	rax, r13	#, <retval>
	add	rsp, 5064	#,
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
.L151:
	.cfi_restore_state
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
	.text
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
	push	r14	#
	push	r13	#
	push	r12	#
	push	r10	#
	.cfi_escape 0xf,0x3,0x76,0x60,0x6
	.cfi_escape 0x10,0xe,0x2,0x76,0x78
	.cfi_escape 0x10,0xd,0x2,0x76,0x70
	.cfi_escape 0x10,0xc,0x2,0x76,0x68
	push	rbx	#
	sub	rsp, 136	#,
	.cfi_escape 0x10,0x3,0x2,0x76,0x58
# src/bfs_levels.cpp:10: int main(int argc, char* argv[]) {
	mov	rax, QWORD PTR fs:40	# tmp322, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR -56[rbp], rax	# D.107093, tmp322
	xor	eax, eax	# tmp322
# src/bfs_levels.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp297,
	jle	.L190	#,
# src/bfs_levels.cpp:15:             n = std::stoi(argv[1]);
	mov	r12, QWORD PTR 8[rsi]	# _1, MEM[(char * *)argv_12(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	rax, -80[rbp]	# tmp190,
	mov	QWORD PTR -96[rbp], rax	# MEM[(struct _Alloc_hider *)&D.96618]._M_p, tmp190
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	r12, r12	# _1
	je	.L203	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, r12	#, _1
	call	strlen@PLT	#
	mov	rbx, rax	# tmp194, tmp299
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR -128[rbp], rax	# MEM[(long unsigned int *)_194], tmp194
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp194,
	ja	.L204	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp194,
	jne	.L158	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR [r12]	# _102, MEM[(const char_type &)_1]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR -80[rbp], al	# MEM[(char_type &)&D.96618 + 16], _102
.L159:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR -128[rbp]	# __dnew.2_99, MEM[(long unsigned int *)_194]
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR -88[rbp], rax	# D.96618._M_string_length, __dnew.2_99
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR -96[rbp]	# D.96618._M_dataplus._M_p, D.96618._M_dataplus._M_p
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_101],
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	r12, QWORD PTR -96[rbp]	# _31, D.96618._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
	mov	rbx, rax	# _103, tmp301
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r14d, DWORD PTR [rax]	# _104, *_103
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	DWORD PTR [rax], 0	# *_103,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	lea	rsi, -128[rbp]	# tmp205,
	mov	edx, 10	#,
	mov	rdi, r12	#, _31
	call	__isoc23_strtol@PLT	#
	mov	r13, rax	# _105, tmp302
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	r12, QWORD PTR -128[rbp]	# _31, MEM[(char * *)_194]
	je	.L205	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	edx, DWORD PTR [rbx]	# _107, *_103
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	edx, 34	# _107,
	je	.L162	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	eax, 2147483648	# tmp209,
	add	rax, r13	# tmp208, _105
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	ecx, 4294967295	# tmp210,
	cmp	rcx, rax	# tmp210, tmp208
	jb	.L162	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	r12d, r13d	# __ret, _105
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	edx, edx	# _107
	jne	.L165	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r14d	# *_103, _104
.L165:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	lea	rdi, -96[rbp]	# tmp213,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_levels.cpp:22:     if (n <= 0) {
	test	r13d, r13d	# _105
	jle	.L206	#,
.L153:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	lea	rbx, -128[rbp]	# tmp223,
	mov	edx, 42	#,
	vmovsd	xmm0, QWORD PTR .LC20[rip]	#,
	mov	esi, r12d	#, __ret
	mov	rdi, rbx	#, tmp223
.LEHB6:
	call	_Z14generate_graphidj	#
.LEHE6:
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
	vmovsd	QWORD PTR -168[rbp], xmm0	# %sfp, tmp305
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	lea	rdi, -160[rbp]	# tmp225,
	mov	edx, 0	#,
	mov	rsi, rbx	#, tmp223
.LEHB7:
	call	_Z10bfs_levelsRK5Graphi	#
.LEHE7:
	jmp	.L207	#
.L203:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR -56[rbp]	# tmp323, D.107093
	sub	rax, QWORD PTR fs:40	# tmp323, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L208	#,
	lea	rdi, .LC17[rip]	# tmp192,
.LEHB8:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.L194:
	endbr64	
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp219, tmp315
	mov	rax, rdx	# tmp220, tmp316
	jmp	.L169	#
.L208:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	call	__stack_chk_fail@PLT	#
.L204:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	rsi, -128[rbp]	# tmp196,
	lea	rdi, -96[rbp]	# tmp197,
	mov	edx, 0	#,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE8:
	mov	rdi, rax	# _96, tmp300
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR -96[rbp], rax	# D.96618._M_dataplus._M_p, _96
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR -128[rbp]	# MEM[(long unsigned int *)_194], MEM[(long unsigned int *)_194]
	mov	QWORD PTR -80[rbp], rax	# D.96618.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_194]
.L157:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp194
	mov	rsi, r12	#, _1
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L159	#
.L158:
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rax, rax	# tmp194
	je	.L159	#,
	lea	rdi, -80[rbp]	# _96,
	jmp	.L157	#
.L205:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp324, D.107093
	sub	rax, QWORD PTR fs:40	# tmp324, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L209	#,
	lea	rdi, .LC18[rip]	# tmp207,
.LEHB9:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.L209:
	call	__stack_chk_fail@PLT	#
.L162:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR -56[rbp]	# tmp325, D.107093
	sub	rax, QWORD PTR fs:40	# tmp325, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L210	#,
	lea	rdi, .LC18[rip]	# tmp212,
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE9:
.L198:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	r12, rax	# tmp215, tmp303
	mov	r13, rdx	# tmp217, tmp304
	cmp	DWORD PTR [rbx], 0	# *_103,
	jne	.L168	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r14d	# *_103, _104
.L168:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	lea	rdi, -96[rbp]	# tmp218,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, r12	# tmp219, tmp215
	mov	rax, r13	# tmp220, tmp217
.L169:
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	cmp	rax, 1	# tmp220,
	je	.L182	#,
	mov	rax, QWORD PTR -56[rbp]	# tmp326, D.107093
	sub	rax, QWORD PTR fs:40	# tmp326, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L183	#,
	call	__stack_chk_fail@PLT	#
.L210:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	call	__stack_chk_fail@PLT	#
.L206:
# src/bfs_levels.cpp:23:         std::cerr << "Количество вершин должно быть положительным\n";
	lea	rsi, .LC19[rip]	# tmp221,
	lea	rdi, _ZSt4cerr[rip]	# tmp222,
.LEHB10:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE10:
# src/bfs_levels.cpp:24:         return 1;
	mov	eax, 1	# <retval>,
	jmp	.L152	#
.L190:
# src/bfs_levels.cpp:11:     int n = 5000;
	mov	r12d, 5000	# __ret,
	jmp	.L153	#
.L207:
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm5, xmm0, QWORD PTR -168[rbp]	# elapsed_time, tmp306, %sfp
	vmovq	rbx, xmm5	# elapsed_time, elapsed_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rdx, QWORD PTR -152[rbp]	# __result$_M_current, MEM[(int * const &)&distance + 8]
	mov	rcx, QWORD PTR -160[rbp]	# _64, MEM[(int * const &)&distance]
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rcx, rdx	# _64, __result$_M_current
	je	.L191	#,
	mov	rsi, rdx	# _148, __result$_M_current
	mov	rax, rcx	# ivtmp.661, _64
	lea	rdi, -4[rdx]	# tmp227,
	sub	rdi, rcx	# _84, _64
	mov	r9, rdi	# _74, _84
	shr	r9, 2	# _74,
	lea	r8, 1[r9]	# niters.619,
	cmp	rdi, 24	# _84,
	jbe	.L192	#,
	mov	rdi, r8	# bnd.620, niters.619
	shr	rdi, 3	# bnd.620,
	sal	rdi, 5	# tmp229,
	add	rdi, rcx	# _178, _64
	vpxor	xmm0, xmm0, xmm0	# vect___n_93.623
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm3, xmm3, xmm3	# tmp231
	vpcmpeqd	ymm1, ymm1, ymm1	# tmp233
.L173:
	vmovdqu	ymm4, YMMWORD PTR [rax]	# tmp335, MEM <vector(8) int> [(int &)_175]
	vpcmpd	k1, ymm4, ymm3, 5	# mask__56.627, tmp335, tmp231,
	vmovdqa64	ymm2{k1}{z}, ymm1	# _207, mask__56.627,, tmp233
	vpsubq	ymm0, ymm0, ymm2	# vect__158.630, vect___n_93.623, _207
	kshiftrb	k1, k1, 4	# mask_patt_123.628, mask__56.627,
	vmovdqa64	ymm2{k1}{z}, ymm1	# _192, mask_patt_123.628,, tmp233
	vpsubq	ymm0, ymm0, ymm2	# vect___n_93.623, vect__158.630, _192
	add	rax, 32	# ivtmp.661,
	cmp	rax, rdi	# ivtmp.661, _178
	jne	.L173	#,
	vmovdqa	xmm1, xmm0	# tmp236, vect___n_93.623
	vextracti64x2	xmm0, ymm0, 0x1	# tmp237, vect___n_93.623
	vpaddq	xmm1, xmm1, xmm0	# _210, tmp236, tmp237
	vpsrldq	xmm0, xmm1, 8	# tmp239, _210,
	vpaddq	xmm0, xmm1, xmm0	# tmp240, _210, tmp239
	vmovq	r13, xmm0	# stmp__177.644, tmp240
	mov	rdi, r8	# niters_vector_mult_vf.621, niters.619
	and	rdi, -8	# niters_vector_mult_vf.621,
	lea	rax, [rcx+rdi*4]	# tmp.635,
	test	r8b, 7	# niters.619,
	je	.L174	#,
.L172:
	sub	r8, rdi	# niters.632, niters_vector_mult_vf.621
	sub	r9, rdi	# tmp243, niters_vector_mult_vf.621
	cmp	r9, 2	# tmp243,
	jbe	.L178	#,
# /usr/include/c++/13/bits/predefined_ops.h:318: 	{ return bool(_M_pred(*__it)); }
	vmovdqu	xmm0, XMMWORD PTR [rcx+rdi*4]	# vect__174.639, MEM <vector(4) int> [(int &)vectp.638_249]
# /usr/include/c++/13/bits/stl_algobase.h:2128: 	if (__pred(__first))
	vpxor	xmm2, xmm2, xmm2	# tmp245
	vpcmpd	k1, xmm0, xmm2, 5	# mask__175.640, vect__174.639, tmp245,
	vpcmpeqd	xmm2, xmm2, xmm2	# tmp247
	vmovdqa64	xmm0{k1}{z}, xmm2	# _195, mask__175.640,, tmp247
	vpsubq	xmm0, xmm1, xmm0	# vect__177.643, _210, _195
	kshiftrb	k1, k1, 2	# mask_patt_63.641, mask__175.640,
	vmovdqa64	xmm1{k1}{z}, xmm2	# _224, mask_patt_63.641,, tmp247
	vpsubq	xmm0, xmm0, xmm1	# vect__177.643, vect__177.643, _224
	vpsrldq	xmm1, xmm0, 8	# tmp251, vect__177.643,
	vpaddq	xmm0, xmm0, xmm1	# tmp252, vect__177.643, tmp251
	vmovq	r13, xmm0	# stmp__177.644, tmp252
	mov	rdi, r8	# niters_vector_mult_vf.634, niters.632
	and	rdi, -4	# niters_vector_mult_vf.634,
	lea	rax, [rax+rdi*4]	# tmp.635,
	test	r8b, 3	# niters.632,
	je	.L174	#,
.L178:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# MEM[(int &)_124],
	adc	r13, 0	# stmp__177.644,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	add	rax, 4	# ivtmp.656,
	cmp	rdx, rax	# __result$_M_current, ivtmp.656
	jne	.L178	#,
.L174:
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rcx]	# _169,
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rdx, rax	# __result$_M_current, _169
	je	.L193	#,
# /usr/include/c++/13/bits/stl_algo.h:5713:       _ForwardIterator __result = __first;
	mov	rdx, rcx	# __result$_M_current, _64
.L181:
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	ecx, DWORD PTR [rax]	# tmp338, MEM[(int &)_120]
	cmp	DWORD PTR [rdx], ecx	# *__result$_M_current_83, tmp338
	cmovl	rdx, rax	# __result$_M_current,, __result$_M_current, ivtmp.649
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.649,
	cmp	rsi, rax	# _148, ivtmp.649
	jne	.L181	#,
.L171:
# src/bfs_levels.cpp:48:     );
	mov	r14d, DWORD PTR [rdx]	# max_distance, *SR.207_62
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	lea	rsi, .LC21[rip]	# tmp257,
	lea	rdi, _ZSt4cout[rip]	# tmp258,
.LEHB11:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	jmp	.L211	#
.L192:
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	vpxor	xmm1, xmm1, xmm1	# _210
	mov	edi, 0	# niters_vector_mult_vf.621,
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	mov	r13d, 0	# stmp__177.644,
	jmp	.L172	#
.L191:
# src/bfs_levels.cpp:43:     );
	mov	r13d, 0	# visited_count,
	jmp	.L171	#
.L193:
# /usr/include/c++/13/bits/stl_algo.h:5717:       return __result;
	mov	rdx, rcx	# __result$_M_current, _64
	jmp	.L171	#
.L211:
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	rdi, rax	# _34, tmp307
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, r12d	#, __ret
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _36, tmp308
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT	#
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	lea	rsi, .LC22[rip]	# tmp259,
	lea	rdi, _ZSt4cout[rip]	# tmp260,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _39, tmp309
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, r13d	#, visited_count
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _41, tmp310
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT	#
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	lea	rsi, .LC23[rip]	# tmp261,
	lea	rdi, _ZSt4cout[rip]	# tmp262,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _44, tmp311
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, r14d	#, max_distance
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _46, tmp312
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	lea	rdi, _ZSt4cout[rip]	# tmp263,
	mov	rdx, QWORD PTR _ZSt4cout[rip]	# _66, cout._vptr.basic_ostream
	mov	rcx, rdi	# _69, tmp263
	add	rcx, QWORD PTR -24[rdx]	# _69, MEM[(long int *)_66 + -24B]
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rcx]	# tmp266, _69->_M_flags
	and	eax, -261	# tmp266,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp268,
	mov	DWORD PTR 24[rcx], eax	# MEM[(_Ios_Fmtflags &)_69 + 24], tmp268
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	rax, QWORD PTR -24[rdx]	# MEM[(long int *)_66 + -24B], MEM[(long int *)_66 + -24B]
	mov	QWORD PTR 8[rdi+rax], 9	# _72->_M_precision,
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC24[rip]	# tmp271,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
	mov	rdi, rax	# _49, tmp313
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovq	xmm0, rbx	#, elapsed_time
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _73, tmp314
# src/bfs_levels.cpp:55:               << "Время обхода: " << elapsed_time << " с\n";
	lea	rsi, .LC25[rip]	# tmp273,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE11:
# src/bfs_levels.cpp:58: }
	lea	rdi, -160[rbp]	# tmp274,
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp276,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_levels.cpp:57:     return 0;
	mov	eax, 0	# <retval>,
.L152:
# src/bfs_levels.cpp:58: }
	mov	rdx, QWORD PTR -56[rbp]	# tmp329, D.107093
	sub	rdx, QWORD PTR fs:40	# tmp329, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L212	#,
	add	rsp, 136	#,
	pop	rbx	#
	pop	r10	#
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12	#
	pop	r13	#
	pop	r14	#
	pop	rbp	#
	lea	rsp, -8[r10]	#,
	.cfi_def_cfa 7, 8
	ret	
.L183:
	.cfi_restore_state
.LEHB12:
	call	_Unwind_Resume@PLT	#
.LEHE12:
.L182:
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# src/bfs_levels.cpp:17:             std::cerr << "Некорректное количество вершин\n";
	lea	rsi, .LC26[rip]	# tmp279,
	lea	rdi, _ZSt4cerr[rip]	# tmp280,
.LEHB13:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT	#
.LEHE13:
# src/bfs_levels.cpp:19:         }
	call	__cxa_end_catch@PLT	#
# src/bfs_levels.cpp:18:             return 1;
	mov	eax, 1	# <retval>,
	jmp	.L152	#
.L195:
	endbr64	
# src/bfs_levels.cpp:19:         }
	mov	rbx, rax	# tmp281, tmp317
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR -56[rbp]	# tmp327, D.107093
	sub	rax, QWORD PTR fs:40	# tmp327, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L185	#,
	call	__stack_chk_fail@PLT	#
.L185:
	mov	rdi, rbx	#, tmp281
.LEHB14:
	call	_Unwind_Resume@PLT	#
.L197:
	endbr64	
# src/bfs_levels.cpp:58: }
	mov	rbx, rax	# tmp285, tmp318
	lea	rdi, -160[rbp]	# tmp283,
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L187:
# src/graph.hpp:8: struct Graph {
	lea	rdi, -120[rbp]	# tmp289,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR -56[rbp]	# tmp328, D.107093
	sub	rax, QWORD PTR fs:40	# tmp328, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L188	#,
	call	__stack_chk_fail@PLT	#
.L196:
	endbr64	
	mov	rbx, rax	# tmp284, tmp319
	jmp	.L187	#
.L188:
	mov	rdi, rbx	#, tmp284
	call	_Unwind_Resume@PLT	#
.LEHE14:
.L212:
# src/bfs_levels.cpp:58: }
	call	__stack_chk_fail@PLT	#
	.cfi_endproc
.LFE4789:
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
	.uleb128 .L196-.LFB4789
	.uleb128 0
	.uleb128 .LEHB8-.LFB4789
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L194-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB9-.LFB4789
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L198-.LFB4789
	.uleb128 0x3
	.uleb128 .LEHB10-.LFB4789
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB4789
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L197-.LFB4789
	.uleb128 0
	.uleb128 .LEHB12-.LFB4789
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB4789
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L195-.LFB4789
	.uleb128 0
	.uleb128 .LEHB14-.LFB4789
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSE4789:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTISt9exception-.
.LLSDATT4789:
	.text
	.size	main, .-main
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
