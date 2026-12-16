	.file	"bfs_levels.cpp"
	.intel_syntax noprefix
# GNU C++17 (Ubuntu 13.3.0-6ubuntu2~24.04.1) version 13.3.0 (x86_64-linux-gnu)
#	compiled by GNU C version 13.3.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.26-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=tigerlake -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mno-sse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mno-avx512er -mno-avx512pf -mavx512vbmi -mavx512ifma -mno-avx5124vnniw -mno-avx5124fmaps -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mno-avx512bf16 -mavx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mno-clzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mmovdir64b -mmovdiri -mno-mwaitx -mno-pconfig -mno-pku -mno-prefetchwt1 -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mno-wbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex --param=l1-cache-size=48 --param=l1-cache-line-size=64 --param=l2-cache-size=12288 -mtune=tigerlake -masm=intel -O3 -std=c++17 -fno-tree-vectorize -fopenmp -fasynchronous-unwind-tables -fstack-protector-strong -fstack-clash-protection -fcf-protection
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
	mov	rax, rsi	# tmp120, __n
	shr	rax, 61	# tmp120,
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
	mov	rax, QWORD PTR 16[rdi]	# tmp106, MEM[(const struct vector *)this_14(D)].D.72515._M_impl.D.71854._M_end_of_storage
	mov	rbx, rdi	# this, tmp117
	sub	rax, rdx	# tmp106, _18
	sar	rax, 2	# tmp109,
# /usr/include/c++/13/bits/vector.tcc:72:       if (this->capacity() < __n)
	cmp	rax, rsi	# tmp109, __n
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
	mov	r12, rax	# _41, tmp119
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	rdx, r14	# _26, _2
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _26
	jg	.L26	#,
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r14, r14	# _2
	jne	.L27	#,
.L18:
# /usr/include/c++/13/bits/vector.tcc:96: 	  this->_M_impl._M_start = __tmp;
	mov	QWORD PTR [rbx], r12	# this_14(D)->D.72515._M_impl.D.71854._M_start, _41
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	add	r13, r12	# tmp115, _41
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	add	r12, rbp	# tmp116, _40
# /usr/include/c++/13/bits/vector.tcc:97: 	  this->_M_impl._M_finish = __tmp + __old_size;
	mov	QWORD PTR 8[rbx], r13	# this_14(D)->D.72515._M_impl.D.71854._M_finish, tmp115
# /usr/include/c++/13/bits/vector.tcc:98: 	  this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rbx], r12	# this_14(D)->D.72515._M_impl.D.71854._M_end_of_storage, tmp116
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
	lea	rdi, .LC0[rip]	# tmp105,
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
	mov	r15, rdx	# __args#0, tmp147
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	movabs	rdx, 2305843009213693951	# tmp123,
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
	sub	rsp, 24	#,
	.cfi_def_cfa_offset 80
	mov	r12, QWORD PTR 8[rdi]	# _49, MEM[(int * *)this_18(D) + 8B]
	mov	r13, QWORD PTR [rdi]	# _48, MEM[(int * *)this_18(D)]
# /usr/include/c++/13/bits/stl_vector.h:993:       { return size_type(this->_M_impl._M_finish - this->_M_impl._M_start); }
	mov	rax, r12	# tmp121, _49
	sub	rax, r13	# tmp121, _48
	sar	rax, 2	# tmp122,
# /usr/include/c++/13/bits/stl_vector.h:1898: 	if (max_size() - size() < __n)
	cmp	rax, rdx	# tmp122, tmp123
	je	.L51	#,
# /usr/include/c++/13/bits/stl_iterator.h:1337:     { return __lhs.base() - __rhs.base(); }
	mov	rdx, rsi	# _98, __position
	mov	rbp, rdi	# this, tmp145
	mov	r9, rsi	# __position, tmp146
	sub	rdx, r13	# _98, _48
# /usr/include/c++/13/bits/stl_algobase.h:262:       if (__a < __b)
	cmp	r13, r12	# _48, _49
	je	.L52	#,
# /usr/include/c++/13/bits/stl_vector.h:1901: 	const size_type __len = size() + (std::max)(size(), __n);
	lea	rcx, [rax+rax]	# __len,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	cmp	rcx, rax	# __len, tmp122
	jb	.L43	#,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rcx, rcx	# __len
	jne	.L53	#,
	xor	ebx, ebx	# _83
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	r14d, r14d	# iftmp.32_24
.L34:
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	eax, DWORD PTR [r15]	# MEM[(const type &)__args#0_25(D)], MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/vector.tcc:483: 	      ++__new_finish;
	lea	r8, 4[r14+rdx]	# _92,
# /usr/include/c++/13/bits/stl_uninitialized.h:1118:       ptrdiff_t __count = __last - __first;
	sub	r12, r9	# _93, __position
# /usr/include/c++/13/bits/stl_uninitialized.h:1133:       return __result + __count;
	lea	r15, [r8+r12]	# _95,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [r14+rdx], eax	# *_2, MEM[(const type &)__args#0_25(D)]
# /usr/include/c++/13/bits/stl_uninitialized.h:1119:       if (__count > 0)
	test	rdx, rdx	# _98
	jg	.L54	#,
	test	r12, r12	# _93
	jle	.L38	#,
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rdx, r12	#, _93
	mov	rsi, r9	#, __position
	mov	rdi, r8	#, _92
	call	memcpy@PLT	#
.L38:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r13, r13	# _48
	jne	.L37	#,
.L40:
# /usr/include/c++/13/bits/vector.tcc:521:       this->_M_impl._M_start = __new_start;
	mov	QWORD PTR 0[rbp], r14	# this_18(D)->D.72515._M_impl.D.71854._M_start, iftmp.32_24
# /usr/include/c++/13/bits/vector.tcc:522:       this->_M_impl._M_finish = __new_finish;
	mov	QWORD PTR 8[rbp], r15	# this_18(D)->D.72515._M_impl.D.71854._M_finish, _95
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	mov	QWORD PTR 16[rbp], rbx	# this_18(D)->D.72515._M_impl.D.71854._M_end_of_storage, _83
# /usr/include/c++/13/bits/vector.tcc:524:     }
	add	rsp, 24	#,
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
	mov	QWORD PTR 8[rsp], r9	# %sfp, __position
	mov	QWORD PTR [rsp], rdx	# %sfp, _98
	call	_Znwm@PLT	#
	mov	rdx, QWORD PTR [rsp]	# _98, %sfp
	mov	r9, QWORD PTR 8[rsp]	# __position, %sfp
	mov	r14, rax	# iftmp.32_24, tmp148
# /usr/include/c++/13/bits/vector.tcc:523:       this->_M_impl._M_end_of_storage = __new_start + __len;
	add	rbx, rax	# _83, iftmp.32_24
	jmp	.L34	#
	.p2align 4,,10
	.p2align 3
.L54:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, r13	#, _48
	mov	rdi, r14	#, iftmp.32_24
	mov	QWORD PTR 8[rsp], r9	# %sfp, __position
	mov	QWORD PTR [rsp], r8	# %sfp, _92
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
	add	rax, 1	# tmp125,
	jc	.L43	#,
# /usr/include/c++/13/bits/stl_vector.h:1902: 	return (__len < size() || __len > max_size()) ? max_size() : __len;
	movabs	rcx, 2305843009213693951	# tmp152,
	cmp	rax, rcx	# tmp125, tmp152
	cmovbe	rcx, rax	# tmp125,, tmp152
	mov	rbx, rcx	# tmp126, tmp152
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	sal	rbx, 2	# _80,
	jmp	.L33	#
	.p2align 4,,10
	.p2align 3
.L55:
# /usr/include/c++/13/bits/stl_uninitialized.h:1131: 	  __builtin_memmove(__result, __first, __count * sizeof(_Tp));
	mov	rsi, QWORD PTR 8[rsp]	#, %sfp
	mov	rdi, QWORD PTR [rsp]	#, %sfp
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
	movabs	rax, 2305843009213693951	# tmp151,
	cmp	rcx, rax	# __len, tmp151
	cmova	rcx, rax	# __len,, tmp127, tmp151
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	lea	rbx, 0[0+rcx*4]	# _80,
	jmp	.L33	#
.L51:
# /usr/include/c++/13/bits/stl_vector.h:1899: 	  __throw_length_error(__N(__s));
	lea	rdi, .LC1[rip]	# tmp124,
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
	sub	rsp, 200	#,
	.cfi_def_cfa_offset 256
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	QWORD PTR 8[rsp], rsi	# %sfp, graph
# src/bfs_levels.hpp:9:     std::vector<int> distance(graph.n, -1);
	movsx	rbx, DWORD PTR [rsi]	# _2, graph_36(D)->n
# src/bfs_levels.hpp:8: inline std::vector<int> bfs_levels(const Graph& graph, int start) {
	mov	DWORD PTR 76[rsp], edx	# start, start
	mov	rax, QWORD PTR fs:40	# tmp221, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 184[rsp], rax	# D.106848, tmp221
	xor	eax, eax	# tmp221
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	mov	rax, rbx	# tmp222, _2
	shr	rax, 61	# tmp222,
	jne	.L119	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR [rdi], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_start,
	mov	r14, rdi	# <retval>, tmp215
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_finish,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_impl_data *)distance_37(D)]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rbx, rbx	# _2
	je	.L120	#,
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
	lea	rbp, [rax+rbx]	# _90,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [r14], rax	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start, tmp159
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp159, tmp217
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[r14], rbp	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage, _90
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	call	memset@PLT	#
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
	movsx	rcx, DWORD PTR [rax]	#, graph_36(D)->n
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[r14], rbp	# *distance_37(D).D.72515._M_impl.D.71854._M_finish, _90
# src/bfs_levels.hpp:11:     std::vector<std::uint8_t> candidates(graph.n, 0);
	mov	QWORD PTR 48[rsp], rcx	# %sfp, _85
# /usr/include/c++/13/bits/stl_vector.h:1909: 	if (__n > _S_max_size(_Tp_alloc_type(__a)))
	test	ecx, ecx	# pretmp_127
	js	.L121	#,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 104[rsp], 0	# MEM[(struct _Vector_impl_data *)&candidates]._M_finish,
	mov	r15, rcx	# _85, _85
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 112[rsp], 0	# MEM[(struct _Vector_impl_data *)&candidates]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	rcx, rcx	# _85
	je	.L60	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rcx	#, _85
.LEHB1:
	call	_Znwm@PLT	#
.LEHE1:
	mov	rbx, rax	# iftmp.14_16, tmp218
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 96[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start, iftmp.14_16
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	rax, [rax+r15]	# _130,
	mov	rdx, r15	# _85, _85
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdi, rbx	#, iftmp.14_16
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 32[rsp], rax	# %sfp, _130
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 112[rsp], rax	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage, _130
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
	movsx	rsi, DWORD PTR [rax]	# prephitmp_135, graph_36(D)->n
.L63:
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	rax, QWORD PTR 32[rsp]	# _130, %sfp
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	lea	rdi, 128[rsp]	# tmp213,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 128[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_start,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 136[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_finish,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 104[rsp], rax	# candidates.D.66764._M_impl.D.66103._M_finish, _130
	lea	rax, 160[rsp]	# tmp211,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 144[rsp], 0	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 160[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_start,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 168[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_finish,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 176[rsp], 0	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage,
# src/bfs_levels.hpp:16:     frontier.reserve(graph.n);
	mov	QWORD PTR 64[rsp], rdi	# %sfp, tmp213
	mov	QWORD PTR 56[rsp], rax	# %sfp, tmp211
.LEHB2:
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:17:     next.reserve(graph.n);
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
	movsx	rsi, DWORD PTR [rax]	# graph_36(D)->n, graph_36(D)->n
	lea	rax, 160[rsp]	# tmp211,
	mov	rdi, rax	#, tmp211
	mov	QWORD PTR 56[rsp], rax	# %sfp, tmp211
	call	_ZNSt6vectorIiSaIiEE7reserveEm	#
# src/bfs_levels.hpp:19:     distance[start] = 0;
	movsx	rcx, DWORD PTR 76[rsp]	#, start
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	rdx, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	mov	rsi, QWORD PTR 136[rsp]	# _154, frontier.D.72515._M_impl.D.71854._M_finish
# src/bfs_levels.hpp:19:     distance[start] = 0;
	mov	DWORD PTR [rdx+rcx*4], 0	# *_63,
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, QWORD PTR 144[rsp]	# _154, frontier.D.72515._M_impl.D.71854._M_end_of_storage
	je	.L64	#,
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	lea	r13, 4[rsi]	# prephitmp_124,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ecx	# *_154, start.21_9
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	mov	QWORD PTR 136[rsp], r13	# frontier.D.72515._M_impl.D.71854._M_finish, prephitmp_124
.L67:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r15, QWORD PTR 128[rsp]	# _132, MEM[(const int * const &)&frontier]
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	r12, QWORD PTR 176[rsp]	# _5, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rbp, QWORD PTR 160[rsp]	# prephitmp_116, MEM[(struct _Vector_base *)&next]._M_impl.D.71854._M_start
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	r13, r15	# prephitmp_124, _132
	je	.L65	#,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	mov	r8, QWORD PTR 168[rsp]	# prephitmp_88, next.D.72515._M_impl.D.71854._M_finish
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 20[rsp], 0	# %sfp,
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rax, QWORD PTR 32[rsp]	# tmp214, %sfp
	sub	rax, rbx	# tmp214, iftmp.14_16
	mov	QWORD PTR 40[rsp], rax	# %sfp, tmp214
	.p2align 4,,10
	.p2align 3
.L66:
# /usr/include/c++/13/bits/stl_algobase.h:930:       for (; __first != __last; ++__first)
	mov	rax, QWORD PTR 32[rsp]	# _130, %sfp
	cmp	rbx, rax	# iftmp.14_16, _130
	je	.L84	#,
# /usr/include/c++/13/bits/stl_algobase.h:931: 	*__first = __tmp;
	mov	rdx, QWORD PTR 40[rsp]	#, %sfp
	xor	esi, esi	#
	mov	rdi, rbx	#, iftmp.14_16
	mov	DWORD PTR 72[rsp], ecx	# %sfp, prephitmp_251
	mov	QWORD PTR 24[rsp], r8	# %sfp, prephitmp_88
	call	memset@PLT	#
	mov	ecx, DWORD PTR 72[rsp]	# prephitmp_251, %sfp
	mov	r8, QWORD PTR 24[rsp]	# prephitmp_88, %sfp
.L84:
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	cmp	r15, r13	# _132, prephitmp_124
	je	.L122	#,
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rdx, ecx	# _83, prephitmp_251
# /usr/include/c++/13/bits/stl_vector.h:1266:       { return _M_data_ptr(this->_M_impl._M_start); }
	mov	r9, QWORD PTR 8[rax]	# _80, MEM[(const struct vector *)graph_36(D) + 8B].D.66764._M_impl.D.66103._M_start
	test	ecx, ecx	# prephitmp_251
	jle	.L71	#,
	mov	rdi, r15	# ivtmp.395, _132
	.p2align 4,,10
	.p2align 3
.L73:
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	movsx	rsi, DWORD PTR [rdi]	# MEM[(int &)_279], MEM[(int &)_279]
# src/graph.hpp:22:         return adjacency.data() + static_cast<std::size_t>(u) * n;
	xor	eax, eax	# ivtmp.386
	imul	rsi, rdx	# _84, _83
	lea	r10, [r9+rsi]	# tmp212,
	.p2align 4,,10
	.p2align 3
.L72:
# src/bfs_levels.hpp:32:                 candidates[v] |= row[v];
	movzx	esi, BYTE PTR [r10+rax]	# MEM[(const uint8_t *)_280 + ivtmp.386_22 * 1], MEM[(const uint8_t *)_280 + ivtmp.386_22 * 1]
	or	BYTE PTR [rbx+rax], sil	# MEM[(value_type &)iftmp.14_16 + ivtmp.386_22 * 1], MEM[(const uint8_t *)_280 + ivtmp.386_22 * 1]
# src/bfs_levels.hpp:31:             for (int v = 0; v < graph.n; ++v) {
	inc	rax	# ivtmp.386
	cmp	rdx, rax	# _83, ivtmp.386
	jne	.L72	#,
# src/bfs_levels.hpp:28:         for (int u : frontier) {
	add	rdi, 4	# ivtmp.395,
	cmp	rdi, r13	# ivtmp.395, prephitmp_124
	jne	.L73	#,
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	rbp, r8	# prephitmp_116, prephitmp_88
	je	.L123	#,
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 20[rsp]	# %sfp
	mov	rsi, rbp	# prephitmp_43, prephitmp_116
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 168[rsp], rbp	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 92[rsp], 0	# v,
.L75:
# src/bfs_levels.hpp:47:         ++level;
	mov	rdx, r12	# prephitmp_247, _5
	xor	ebp, ebp	# ivtmp.380
	.p2align 4,,10
	.p2align 3
.L79:
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	BYTE PTR [rbx+rbp], 0	# MEM[(value_type &)iftmp.14_16 + ivtmp.380_172 * 1],
	mov	r12d, ebp	# _263, ivtmp.380
	je	.L77	#,
# /usr/include/c++/13/bits/stl_vector.h:1129: 	return *(this->_M_impl._M_start + __n);
	mov	rax, QWORD PTR [r14]	# distance_37(D)->D.72515._M_impl.D.71854._M_start, distance_37(D)->D.72515._M_impl.D.71854._M_start
	lea	rax, [rax+rbp*4]	# _94,
# src/bfs_levels.hpp:40:             if (candidates[v] != 0 && distance[v] == -1) {
	cmp	DWORD PTR [rax], -1	# *_94,
	je	.L124	#,
.L77:
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	r12d	# tmp189
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	inc	rbp	# ivtmp.380
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 92[rsp], r12d	# v, tmp189
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	cmp	ecx, ebp	# prephitmp_251, ivtmp.380
	jg	.L79	#,
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	rax, QWORD PTR 160[rsp]	# pretmp_264, MEM[(const struct _Vector_impl_data &)&next]._M_start
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	r12, QWORD PTR 144[rsp]	# _5, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	QWORD PTR 136[rsp], rsi	# MEM[(struct _Vector_impl_data *)&frontier]._M_finish, prephitmp_43
	mov	rbp, r15	# prephitmp_116, _132
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 144[rsp], rdx	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, prephitmp_247
	mov	r8, r13	# prephitmp_88, prephitmp_124
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	QWORD PTR 128[rsp], rax	# MEM[(struct _Vector_impl_data *)&frontier]._M_start, pretmp_264
	mov	QWORD PTR 160[rsp], r15	# MEM[(struct _Vector_impl_data *)&next]._M_start, _132
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	QWORD PTR 168[rsp], r13	# MEM[(struct _Vector_impl_data *)&next]._M_finish, prephitmp_124
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 176[rsp], r12	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, _5
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	cmp	rsi, rax	# prephitmp_43, pretmp_264
	je	.L125	#,
	mov	r15, rax	# _132, pretmp_264
	mov	r13, rsi	# prephitmp_124, prephitmp_43
	jmp	.L66	#
	.p2align 4,,10
	.p2align 3
.L124:
# src/bfs_levels.hpp:41:                 distance[v] = level + 1;
	mov	ecx, DWORD PTR 20[rsp]	# level, %sfp
	mov	DWORD PTR [rax], ecx	# *_94, level
# /usr/include/c++/13/bits/stl_vector.h:1283: 	if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage)
	cmp	rsi, rdx	# prephitmp_43, prephitmp_247
	je	.L78	#,
# /usr/include/c++/13/bits/new_allocator.h:191: 	{ ::new((void *)__p) _Up(std::forward<_Args>(__args)...); }
	mov	DWORD PTR [rsi], ebp	# *prephitmp_43, ivtmp.380
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:1288: 	    ++this->_M_impl._M_finish;
	add	rsi, 4	# prephitmp_43,
	mov	QWORD PTR 168[rsp], rsi	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_43
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
	jmp	.L77	#
.L123:
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 20[rsp]	# %sfp
	mov	rsi, rbp	# prephitmp_43, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 92[rsp], 0	# v,
	jmp	.L75	#
.L78:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 56[rsp]	#, %sfp
	lea	rdx, 92[rsp]	# tmp187,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	rax, QWORD PTR 8[rsp]	# graph, %sfp
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	rsi, QWORD PTR 168[rsp]	# prephitmp_43, MEM[(const struct _Vector_impl_data &)&next]._M_finish
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 176[rsp]	# prephitmp_247, MEM[(const struct _Vector_impl_data &)&next]._M_end_of_storage
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	ecx, DWORD PTR [rax]	# prephitmp_251, graph_36(D)->n
	jmp	.L77	#
.L125:
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	mov	r15, rsi	# _132, prephitmp_43
.L80:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbp, rbp	# prephitmp_116
	je	.L85	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, r12	# _5, _5
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, rbp	#, prephitmp_116
	mov	QWORD PTR 8[rsp], rdx	# %sfp, prephitmp_247
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rsi, rbp	# _5, prephitmp_116
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
	mov	rdx, QWORD PTR 8[rsp]	# prephitmp_247, %sfp
.L85:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	r15, r15	# _132
	je	.L86	#,
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	sub	rdx, r15	# prephitmp_247, _132
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rdi, r15	#, _132
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rsi, rdx	# tmp196, prephitmp_247
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvm@PLT	#
.L86:
# /usr/include/c++/13/bits/stl_vector.h:389: 	if (__p)
	test	rbx, rbx	# iftmp.14_16
	je	.L56	#,
# /usr/include/c++/13/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	mov	rsi, QWORD PTR 48[rsp]	#, %sfp
	mov	rdi, rbx	#, iftmp.14_16
	call	_ZdlPvm@PLT	#
.L56:
# src/bfs_levels.hpp:51: }
	mov	rax, QWORD PTR 184[rsp]	# tmp226, D.106848
	sub	rax, QWORD PTR fs:40	# tmp226, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L118	#,
	add	rsp, 200	#,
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
.L122:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:1935: 	if (size_type __n = this->_M_impl._M_finish - __pos)
	cmp	rbp, r8	# prephitmp_116, prephitmp_88
	je	.L116	#,
# /usr/include/c++/13/bits/stl_vector.h:1939: 	    this->_M_impl._M_finish = __pos;
	mov	QWORD PTR 168[rsp], rbp	# next.D.72515._M_impl.D.71854._M_finish, prephitmp_116
.L116:
# src/bfs_levels.hpp:47:         ++level;
	inc	DWORD PTR 20[rsp]	# %sfp
	mov	rsi, rbp	# prephitmp_43, prephitmp_116
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	mov	DWORD PTR 92[rsp], 0	# v,
# src/bfs_levels.hpp:39:         for (int v = 0; v < graph.n; ++v) {
	test	ecx, ecx	# prephitmp_251
	jg	.L75	#,
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rdx, QWORD PTR 144[rsp]	# prephitmp_247, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	QWORD PTR 128[rsp], rbp	# MEM[(struct _Vector_impl_data *)&frontier]._M_start, prephitmp_116
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	QWORD PTR 136[rsp], rbp	# MEM[(struct _Vector_impl_data *)&frontier]._M_finish, prephitmp_116
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	mov	rbp, r15	# prephitmp_116, _132
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 144[rsp], r12	# MEM[(struct _Vector_impl_data *)&frontier]._M_end_of_storage, _5
# /usr/include/c++/13/bits/stl_vector.h:115: 	  _M_start = __x._M_start;
	mov	QWORD PTR 160[rsp], r15	# MEM[(struct _Vector_impl_data *)&next]._M_start, _132
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	mov	r15, rsi	# _132, prephitmp_43
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	QWORD PTR 176[rsp], rdx	# MEM[(struct _Vector_impl_data *)&next]._M_end_of_storage, prephitmp_247
# src/bfs_levels.hpp:24:     while (!frontier.empty()) {
	xchg	rdx, r12	# prephitmp_247, _5
# /usr/include/c++/13/bits/stl_vector.h:116: 	  _M_finish = __x._M_finish;
	mov	QWORD PTR 168[rsp], r13	# MEM[(struct _Vector_impl_data *)&next]._M_finish, prephitmp_124
	jmp	.L80	#
	.p2align 4,,10
	.p2align 3
.L71:
# /usr/include/c++/13/bits/stl_vector.h:117: 	  _M_end_of_storage = __x._M_end_of_storage;
	mov	rax, rbp	# prephitmp_116, prephitmp_116
	mov	rdx, r12	# prephitmp_247, _5
	mov	rbp, r15	# prephitmp_116, _132
	mov	r12, QWORD PTR 144[rsp]	# _5, MEM[(const struct _Vector_impl_data &)&frontier]._M_end_of_storage
	mov	r15, rax	# _132, prephitmp_116
	jmp	.L80	#
.L120:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR [rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_base *)distance_37(D)]._M_impl.D.71854._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 8[rdi], 0	# *distance_37(D).D.72515._M_impl.D.71854._M_finish,
.L60:
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 96[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	xor	esi, esi	# prephitmp_135
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	xor	ebx, ebx	# iftmp.14_16
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 112[rsp], 0	# MEM[(struct _Vector_base *)&candidates]._M_impl.D.66103._M_end_of_storage,
	mov	QWORD PTR 48[rsp], 0	# %sfp,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	mov	QWORD PTR 32[rsp], 0	# %sfp,
	jmp	.L63	#
.L64:
# /usr/include/c++/13/bits/stl_vector.h:1292: 	  _M_realloc_insert(end(), __x);
	mov	rdi, QWORD PTR 64[rsp]	#, %sfp
	lea	rdx, 76[rsp]	# tmp174,
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJRKiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_	#
.LEHE2:
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	r13, QWORD PTR 136[rsp]	# prephitmp_124, MEM[(const int * const &)&frontier + 8]
	jmp	.L67	#
.L65:
# /usr/include/c++/13/bits/stl_vector.h:370: 		      _M_impl._M_end_of_storage - _M_impl._M_start);
	mov	rdx, QWORD PTR 144[rsp]	# prephitmp_247, MEM[(struct _Vector_base *)&frontier]._M_impl.D.71854._M_end_of_storage
	jmp	.L80	#
.L88:
# src/bfs_levels.hpp:51: }
	mov	rdi, QWORD PTR 56[rsp]	#, %sfp
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rdi, QWORD PTR 64[rsp]	#, %sfp
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	lea	rdi, 96[rsp]	# tmp206,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
.L89:
	mov	rdi, r14	#, <retval>
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
	mov	rax, QWORD PTR 184[rsp]	# tmp225, D.106848
	sub	rax, QWORD PTR fs:40	# tmp225, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L90	#,
.L118:
	call	__stack_chk_fail@PLT	#
.L119:
# /usr/include/c++/13/bits/stl_vector.h:1910: 	  __throw_length_error(
	mov	rax, QWORD PTR 184[rsp]	# tmp223, D.106848
	sub	rax, QWORD PTR fs:40	# tmp223, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L118	#,
	lea	rdi, .LC2[rip]	# tmp158,
.LEHB3:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE3:
.L121:
	mov	rax, QWORD PTR 184[rsp]	# tmp224, D.106848
	sub	rax, QWORD PTR fs:40	# tmp224, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L118	#,
	lea	rdi, .LC2[rip]	# tmp161,
.LEHB4:
	call	_ZSt20__throw_length_errorPKc@PLT	#
.LEHE4:
.L96:
	endbr64	
# src/bfs_levels.hpp:51: }
	mov	rbx, rax	# tmp207, tmp220
	jmp	.L89	#
.L97:
	endbr64	
	mov	rbx, rax	# tmp200, tmp219
	jmp	.L88	#
.L90:
	mov	rdi, rbx	#, tmp207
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
	.uleb128 .L96-.LFB3880
	.uleb128 0
	.uleb128 .LEHB2-.LFB3880
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L97-.LFB3880
	.uleb128 0
	.uleb128 .LEHB3-.LFB3880
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB3880
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L96-.LFB3880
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
	mov	r8, QWORD PTR [rdi]	# this___M_x_I_lsm0.404, MEM[(long unsigned int *)this_40(D)]
# /usr/include/c++/13/bits/random.tcc:397:     mersenne_twister_engine<_UIntType, __w, __n, __m, __r, __a, __u, __d,
	mov	rsi, rdi	# this, tmp147
	mov	rdx, rdi	# ivtmp.413, this
	lea	r9, 1816[rdi]	# _61,
	mov	rcx, rdi	# ivtmp.420, this
	.p2align 4,,10
	.p2align 3
.L127:
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rdi, r8	# this___M_x_I_lsm0.404, this___M_x_I_lsm0.404
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	r8, QWORD PTR 8[rcx]	# this___M_x_I_lsm0.404, MEM[(long unsigned int *)_64 + 8B]
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	add	rcx, 8	# ivtmp.420,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rdi, -2147483648	# this___M_x_I_lsm0.404,
# /usr/include/c++/13/bits/random.tcc:407: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rax, r8	# tmp123, this___M_x_I_lsm0.404
	and	eax, 2147483647	# tmp123,
# /usr/include/c++/13/bits/random.tcc:406: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	or	rax, rdi	# __y, _2
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	mov	rdi, rax	# tmp124, __y
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp126,
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	shr	rdi	# tmp124
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp127
# /usr/include/c++/13/bits/random.tcc:408: 	  _M_x[__k] = (_M_x[__k + __m] ^ (__y >> 1)
	xor	rdi, QWORD PTR 3168[rcx]	# tmp125, MEM[(long unsigned int *)_64 + 3176B]
# /usr/include/c++/13/bits/random.tcc:409: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp128,
	xor	rax, rdi	# tmp129, tmp125
	mov	QWORD PTR -8[rcx], rax	# MEM[(long unsigned int *)_64], tmp129
# /usr/include/c++/13/bits/random.tcc:404:       for (size_t __k = 0; __k < (__n - __m); ++__k)
	cmp	r9, rcx	# _61, ivtmp.420
	jne	.L127	#,
	mov	rdi, QWORD PTR 1816[rsi]	# this___M_x_I_lsm0.405, MEM[(long unsigned int *)this_40(D) + 1816B]
	lea	r8, 3168[rsi]	# _69,
	.p2align 4,,10
	.p2align 3
.L128:
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	mov	rcx, rdi	# this___M_x_I_lsm0.405, this___M_x_I_lsm0.405
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rdi, QWORD PTR 1824[rdx]	# this___M_x_I_lsm0.405, MEM[(long unsigned int *)_71 + 1824B]
# /usr/include/c++/13/bits/random.tcc:412:       for (size_t __k = (__n - __m); __k < (__n - 1); ++__k)
	add	rdx, 8	# ivtmp.413,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	and	rcx, -2147483648	# this___M_x_I_lsm0.405,
# /usr/include/c++/13/bits/random.tcc:415: 			   | (_M_x[__k + 1] & __lower_mask));
	mov	rax, rdi	# tmp130, this___M_x_I_lsm0.405
	and	eax, 2147483647	# tmp130,
# /usr/include/c++/13/bits/random.tcc:414: 	  _UIntType __y = ((_M_x[__k] & __upper_mask)
	or	rax, rcx	# __y, _13
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	mov	rcx, rax	# tmp131, __y
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp133,
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	shr	rcx	# tmp131
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp134
# /usr/include/c++/13/bits/random.tcc:416: 	  _M_x[__k] = (_M_x[__k + (__m - __n)] ^ (__y >> 1)
	xor	rcx, QWORD PTR -8[rdx]	# tmp132, MEM[(long unsigned int *)_71]
# /usr/include/c++/13/bits/random.tcc:417: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp135,
	xor	rax, rcx	# tmp136, tmp132
	mov	QWORD PTR 1808[rdx], rax	# MEM[(long unsigned int *)_71 + 1816B], tmp136
# /usr/include/c++/13/bits/random.tcc:412:       for (size_t __k = (__n - __m); __k < (__n - 1); ++__k)
	cmp	r8, rdx	# _69, ivtmp.413
	jne	.L128	#,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	mov	rdx, QWORD PTR 4984[rsi]	# tmp137, this_40(D)->_M_x[623]
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	mov	rax, QWORD PTR [rsi]	# tmp139, this_40(D)->_M_x[0]
# /usr/include/c++/13/bits/random.tcc:424:       _M_p = 0;
	mov	QWORD PTR 4992[rsi], 0	# this_40(D)->_M_p,
# /usr/include/c++/13/bits/random.tcc:421: 		       | (_M_x[0] & __lower_mask));
	and	eax, 2147483647	# tmp139,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	and	rdx, -2147483648	# tmp137,
# /usr/include/c++/13/bits/random.tcc:420:       _UIntType __y = ((_M_x[__n - 1] & __upper_mask)
	or	rdx, rax	# __y, tmp139
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 1	# tmp141,
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	neg	rax	# tmp142
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	shr	rdx	# tmp144
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	and	eax, 2567483615	# tmp143,
# /usr/include/c++/13/bits/random.tcc:422:       _M_x[__n - 1] = (_M_x[__m - 1] ^ (__y >> 1)
	xor	rdx, QWORD PTR 3168[rsi]	# tmp145, this_40(D)->_M_x[396]
# /usr/include/c++/13/bits/random.tcc:423: 		       ^ ((__y & 0x01) ? __a : 0));
	xor	rax, rdx	# tmp146, tmp145
	mov	QWORD PTR 4984[rsi], rax	# this_40(D)->_M_x[623], tmp146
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
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	movsx	r12, esi	# _16, n
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	mov	DWORD PTR 20[rsp], esi	# %sfp, n
	mov	rbx, rdi	# <retval>, tmp205
	mov	ebp, edx	# seed, tmp208
# src/graph.hpp:14:           adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}
	imul	r12, r12	# powmult_82, _16
# src/graph.hpp:26: inline Graph generate_graph(int n, double probability, unsigned int seed) {
	vmovsd	QWORD PTR [rsp], xmm0	# %sfp, tmp207
	mov	rax, QWORD PTR fs:40	# tmp213, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 5032[rsp], rax	# D.106941, tmp213
	xor	eax, eax	# tmp213
# src/graph.hpp:13:         : n(vertices),
	mov	DWORD PTR [rdi], esi	# *graph_8(D).n, n
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_start,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 16[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_finish,
# /usr/include/c++/13/bits/stl_vector.h:100: 	: _M_start(), _M_finish(), _M_end_of_storage()
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_impl_data *)graph_8(D) + 8B]._M_end_of_storage,
# /usr/include/c++/13/bits/stl_vector.h:381: 	return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
	test	r12, r12	# powmult_82
	je	.L149	#,
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, r12	#, powmult_82
	call	_Znwm@PLT	#
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	mov	rdx, r12	#, powmult_82
	xor	esi, esi	#
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	lea	r13, [rax+r12]	# _62,
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rbx], rax	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start, tmp151
# /usr/include/c++/13/bits/new_allocator.h:151: 	return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
	mov	rdi, rax	# tmp151, tmp209
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rbx], r13	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage, _62
# /usr/include/c++/13/bits/stl_algobase.h:951: 	__builtin_memset(__first, static_cast<unsigned char>(__tmp), __len);
	call	memset@PLT	#
.L133:
# src/graph.hpp:29:     std::mt19937 generator(seed);
	mov	ecx, ebp	# __res, seed
# /usr/include/c++/13/bits/stl_vector.h:1706: 	this->_M_impl._M_finish =
	mov	QWORD PTR 16[rbx], r13	# MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_finish, _62
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	mov	edx, 1	# __i,
	lea	r15, 32[rsp]	# tmp194,
# /usr/include/c++/13/bits/random.tcc:330:       _M_x[0] = __detail::__mod<_UIntType,
	mov	QWORD PTR 32[rsp], rcx	# MEM[(struct mersenne_twister_engine *)&generator]._M_x[0], __res
	.p2align 4,,10
	.p2align 3
.L134:
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	mov	rax, rcx	# tmp156, __res
	shr	rax, 30	# tmp156,
# /usr/include/c++/13/bits/random.tcc:336: 	  __x ^= __x >> (__w - 2);
	xor	rax, rcx	# __x, __res
# /usr/include/c++/13/bits/random.tcc:337: 	  __x *= __f;
	imul	rax, rax, 1812433253	# __x, __x,
# /usr/include/c++/13/bits/random.h:143: 	    __res %= __m;
	lea	ecx, [rax+rdx]	# __res,
# /usr/include/c++/13/bits/random.tcc:339: 	  _M_x[__i] = __detail::__mod<_UIntType,
	mov	QWORD PTR [r15+rdx*8], rcx	# MEM[(long unsigned int *)&generator + __i_63 * 8], __res
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	inc	rdx	# __i
# /usr/include/c++/13/bits/random.tcc:333:       for (size_t __i = 1; __i < state_size; ++__i)
	cmp	rdx, 624	# __i,
	jne	.L134	#,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	mov	eax, DWORD PTR 20[rsp]	# n, %sfp
# /usr/include/c++/13/bits/random.tcc:342:       _M_p = state_size;
	mov	QWORD PTR 5024[rsp], 624	# MEM[(struct mersenne_twister_engine *)&generator]._M_p,
# src/graph.hpp:32:     for (int u = 0; u < n; ++u) {
	test	eax, eax	# n
	jle	.L131	#,
	dec	eax	# _171
	xor	ebp, ebp	# ivtmp.436
	vxorps	xmm2, xmm2, xmm2	# tmp210
	mov	QWORD PTR 24[rsp], rax	# %sfp, _171
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	QWORD PTR 24[rsp], rbp	# %sfp, ivtmp.436
	je	.L131	#,
	.p2align 4,,10
	.p2align 3
.L151:
	mov	eax, DWORD PTR 20[rsp]	# n, %sfp
	lea	r13, 1[rbp]	# _168,
	mov	r14, r13	# ivtmp.434, _168
	sub	eax, 2	# tmp160,
	sub	eax, ebp	# tmp162, ivtmp.436
	lea	r12, 2[rbp+rax]	# _176,
	jmp	.L136	#
	.p2align 4,,10
	.p2align 3
.L140:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 32[rsp+rdx*8]	# __z, generator._M_x[prephitmp_198]
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rdi, 1[rdx]	# _61,
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vxorpd	xmm1, xmm1, xmm1	# tmp182
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	QWORD PTR 5024[rsp], rdi	# generator._M_p, _61
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rdx, rax	# tmp177, __z
	shr	rdx, 11	# tmp177,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	edx, edx	# _27, tmp177
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rdx, rax	# __z, __z
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rax, rdx	# tmp178, __z
	sal	rax, 7	# tmp178,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	eax, 2636928640	# _47,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rdx	# __z, __z
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rdx, rax	# tmp179, __z
	sal	rdx, 15	# tmp179,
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
	vcvtusi2sd	xmm0, xmm2, rax	# tmp211, tmp210, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vaddsd	xmm1, xmm0, xmm1	# __sum, tmp181, tmp182
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdi, 623	# _61,
	ja	.L150	#,
.L141:
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rax, QWORD PTR 32[rsp+rdi*8]	# __z, generator._M_x[prephitmp_201]
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	lea	rdx, 1[rdi]	# __i,
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vmovsd	xmm3, QWORD PTR .LC7[rip]	# tmp234,
	vmovsd	xmm4, QWORD PTR .LC3[rip]	# tmp235,
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vmovsd	xmm5, QWORD PTR [rsp]	# probability, %sfp
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	QWORD PTR 5024[rsp], rdx	# generator._M_p, __i
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	rdi, rax	# tmp184, __z
	shr	rdi, 11	# tmp184,
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	mov	edi, edi	# _145, tmp184
# /usr/include/c++/13/bits/random.tcc:463:       __z ^= (__z >> __u) & __d;
	xor	rax, rdi	# __z, _145
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	mov	rdi, rax	# tmp185, __z
	sal	rdi, 7	# tmp185,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	and	edi, 2636928640	# _148,
# /usr/include/c++/13/bits/random.tcc:464:       __z ^= (__z << __s) & __b;
	xor	rax, rdi	# __z, _148
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	mov	rdi, rax	# tmp186, __z
	sal	rdi, 15	# tmp186,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	and	edi, 4022730752	# _151,
# /usr/include/c++/13/bits/random.tcc:465:       __z ^= (__z << __t) & __c;
	xor	rax, rdi	# __z, _151
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	mov	rdi, rax	# _153, __z
	shr	rdi, 18	# _153,
# /usr/include/c++/13/bits/random.tcc:466:       __z ^= (__z >> __l);
	xor	rax, rdi	# __z, _153
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vcvtusi2sd	xmm0, xmm2, rax	# tmp212, tmp210, __z
# /usr/include/c++/13/bits/random.tcc:3367: 	  __sum += _RealType(__urng() - __urng.min()) * __tmp;
	vfmadd132sd	xmm0, xmm1, QWORD PTR .LC5[rip]	# __sum, __sum,
# /usr/include/c++/13/bits/random.tcc:3370:       __ret = __sum / __tmp;
	vmulsd	xmm0, xmm0, QWORD PTR .LC6[rip]	# __ret, __sum,
# /usr/include/c++/13/bits/random.tcc:3374: 	  __ret = std::nextafter(_RealType(1), _RealType(0));
	vcmplesd	xmm1, xmm3, xmm0	#, tmp200, tmp234, __ret
	vblendvpd	xmm0, xmm0, xmm4, xmm1	# __ret, __ret, tmp235, tmp200
# /usr/include/c++/13/bits/random.h:3746: 	if ((__aurng() - __aurng.min())
	vcomisd	xmm5, xmm0	# probability, __ret
	jbe	.L137	#,
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp168, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	imul	rax, rbp	# tmp166, ivtmp.436
# src/graph.hpp:17:         adjacency[static_cast<std::size_t>(u) * n + v] = 1;
	add	rdi, r14	# tmp168, ivtmp.434
	mov	BYTE PTR [rdi+rax], 1	# *_35,
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	movsx	rax, DWORD PTR [rbx]	# graph_8(D)->n, graph_8(D)->n
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	mov	rdi, QWORD PTR 8[rbx]	# tmp174, MEM[(struct vector *)graph_8(D) + 8B].D.66764._M_impl.D.66103._M_start
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	imul	rax, r14	# tmp172, ivtmp.434
# src/graph.hpp:18:         adjacency[static_cast<std::size_t>(v) * n + u] = 1;
	add	rdi, rbp	# tmp174, ivtmp.436
	mov	BYTE PTR [rdi+rax], 1	# *_41,
.L137:
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	inc	r14	# ivtmp.434
	cmp	r12, r14	# _176, ivtmp.434
	je	.L144	#,
.L136:
# /usr/include/c++/13/bits/random.tcc:458:       if (_M_p >= state_size)
	cmp	rdx, 623	# __i,
	jbe	.L140	#,
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	mov	rdi, r15	#, tmp194
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rdx, QWORD PTR 5024[rsp]	# __i, generator._M_p
	vxorps	xmm2, xmm2, xmm2	# tmp210
	jmp	.L140	#
	.p2align 4,,10
	.p2align 3
.L150:
# /usr/include/c++/13/bits/random.tcc:459: 	_M_gen_rand();
	mov	rdi, r15	#, tmp194
	vmovsd	QWORD PTR 8[rsp], xmm1	# %sfp, __sum
	call	_ZNSt23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EE11_M_gen_randEv	#
# /usr/include/c++/13/bits/random.tcc:462:       result_type __z = _M_x[_M_p++];
	mov	rdi, QWORD PTR 5024[rsp]	# _61, generator._M_p
	vmovsd	xmm1, QWORD PTR 8[rsp]	# __sum, %sfp
	vxorps	xmm2, xmm2, xmm2	# tmp210
	jmp	.L141	#
	.p2align 4,,10
	.p2align 3
.L144:
	mov	rbp, r13	# ivtmp.436, _168
# src/graph.hpp:33:         for (int v = u + 1; v < n; ++v) {
	cmp	QWORD PTR 24[rsp], rbp	# %sfp, ivtmp.436
	jne	.L151	#,
.L131:
# src/graph.hpp:41: }
	mov	rax, QWORD PTR 5032[rsp]	# tmp214, D.106941
	sub	rax, QWORD PTR fs:40	# tmp214, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L152	#,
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
.L149:
	.cfi_restore_state
# /usr/include/c++/13/bits/stl_vector.h:398: 	this->_M_impl._M_start = this->_M_allocate(__n);
	mov	QWORD PTR 8[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_start,
# /usr/include/c++/13/bits/stl_algobase.h:1124: 	return __first;
	xor	r13d, r13d	# _62
# /usr/include/c++/13/bits/stl_vector.h:400: 	this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
	mov	QWORD PTR 24[rdi], 0	# MEM[(struct _Vector_base *)graph_8(D) + 8B]._M_impl.D.66103._M_end_of_storage,
	jmp	.L133	#
.L152:
# src/graph.hpp:41: }
	call	__stack_chk_fail@PLT	#
	.cfi_endproc
.LFE3647:
	.size	_Z14generate_graphidj, .-_Z14generate_graphidj
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC8:
	.string	"basic_string: construction from null is not valid"
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC9:
	.string	"stoi"
	.section	.rodata.str1.8
	.align 8
.LC10:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275 \320\264\320\276\320\273\320\266\320\275\320\276 \320\261\321\213\321\202\321\214 \320\277\320\276\320\273\320\276\320\266\320\270\321\202\320\265\320\273\321\214\320\275\321\213\320\274\n"
	.align 8
.LC12:
	.string	"\320\232\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC13:
	.string	"\320\237\320\276\321\201\320\265\321\211\320\265\320\275\320\276 \320\262\320\265\321\200\321\210\320\270\320\275: "
	.align 8
.LC14:
	.string	"\320\234\320\260\320\272\321\201\320\270\320\274\320\260\320\273\321\214\320\275\320\276\320\265 \321\200\320\260\321\201\321\201\321\202\320\276\321\217\320\275\320\270\320\265: "
	.section	.rodata.str1.1
.LC15:
	.string	"\320\222\321\200\320\265\320\274\321\217 \320\276\320\261\321\205\320\276\320\264\320\260: "
.LC16:
	.string	" \321\201\n"
	.section	.rodata.str1.8
	.align 8
.LC17:
	.string	"\320\235\320\265\320\272\320\276\321\200\321\200\320\265\320\272\321\202\320\275\320\276\320\265 \320\272\320\276\320\273\320\270\321\207\320\265\321\201\321\202\320\262\320\276 \320\262\320\265\321\200\321\210\320\270\320\275\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB18:
	.section	.text.startup,"ax",@progbits
.LHOTB18:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4789:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4789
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
	sub	rsp, 120	#,
	.cfi_def_cfa_offset 176
# src/bfs_levels.cpp:10: int main(int argc, char* argv[]) {
	mov	rax, QWORD PTR fs:40	# tmp247, MEM[(<address-space-1> long unsigned int *)40B]
	mov	QWORD PTR 104[rsp], rax	# D.107054, tmp247
	xor	eax, eax	# tmp247
# src/bfs_levels.cpp:13:     if (argc > 1) {
	cmp	edi, 1	# tmp225,
	jle	.L186	#,
# src/bfs_levels.cpp:15:             n = std::stoi(argv[1]);
	mov	rbp, QWORD PTR 8[rsi]	# _2, MEM[(char * *)argv_14(D) + 8B]
# /usr/include/c++/13/bits/basic_string.h:189: 	: allocator_type(__a), _M_p(__dat) { }
	lea	r12, 80[rsp]	# _87,
	lea	r13, 64[rsp]	# tmp216,
	mov	QWORD PTR 64[rsp], r12	# MEM[(struct _Alloc_hider *)&D.96618]._M_p, _87
# /usr/include/c++/13/bits/basic_string.h:645: 	if (__s == 0)
	test	rbp, rbp	# _2
	je	.L207	#,
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rdi, rbp	#, _2
	call	strlen@PLT	#
# /usr/include/c++/13/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	mov	QWORD PTR 32[rsp], rax	# MEM[(long unsigned int *)_59], tmp143
# /usr/include/c++/13/bits/char_traits.h:399: 	return __builtin_strlen(__s);
	mov	rbx, rax	# tmp143, tmp227
# /usr/include/c++/13/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmp	rax, 15	# tmp143,
	ja	.L208	#,
# /usr/include/c++/13/bits/basic_string.h:427: 	if (__n == 1)
	cmp	rax, 1	# tmp143,
	jne	.L159	#,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	movzx	eax, BYTE PTR 0[rbp]	# _95, MEM[(const char_type &)_2]
	lea	r14, 32[rsp]	# tmp215,
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR 80[rsp], al	# MEM[(char_type &)&D.96618 + 16], _95
.L160:
# /usr/include/c++/13/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	mov	rax, QWORD PTR 32[rsp]	# __dnew.2_96, MEM[(long unsigned int *)_59]
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	rdx, QWORD PTR 64[rsp]	# D.96618._M_dataplus._M_p, D.96618._M_dataplus._M_p
# /usr/include/c++/13/bits/basic_string.h:218:       { _M_string_length = __length; }
	mov	QWORD PTR 72[rsp], rax	# D.96618._M_string_length, __dnew.2_96
# /usr/include/c++/13/bits/char_traits.h:358: 	__c1 = __c2;
	mov	BYTE PTR [rdx+rax], 0	# MEM[(char_type &)_98],
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	call	__errno_location@PLT	#
# /usr/include/c++/13/bits/basic_string.h:223:       { return _M_dataplus._M_p; }
	mov	rbp, QWORD PTR 64[rsp]	# _33, D.96618._M_dataplus._M_p
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	edx, 10	#,
	mov	rsi, r14	#, tmp215
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	r15d, DWORD PTR [rax]	# _100, *_99
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	mov	rbx, rax	# _99, tmp229
# /usr/include/c++/13/ext/string_conversions.h:65: 	_Save_errno() : _M_errno(errno) { errno = 0; }
	xor	eax, eax	#
	mov	DWORD PTR [rbx], eax	# *_99,
# /usr/include/c++/13/ext/string_conversions.h:82:       const _TRet __tmp = __convf(__str, &__endptr, __base...);
	mov	rdi, rbp	#, _33
	call	__isoc23_strtol@PLT	#
	mov	r12, rax	# _101, tmp230
# /usr/include/c++/13/ext/string_conversions.h:84:       if (__endptr == __str)
	cmp	rbp, QWORD PTR 32[rsp]	# _33, MEM[(char * *)_59]
	je	.L209	#,
# /usr/include/c++/13/ext/string_conversions.h:86:       else if (errno == ERANGE
	mov	edx, DWORD PTR [rbx]	# _103, *_99
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	edx, 34	# _103,
	je	.L163	#,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	mov	eax, 2147483648	# tmp158,
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	mov	ecx, 4294967295	# tmp159,
# /usr/include/c++/13/ext/string_conversions.h:78: 	      || __val > _TRet(__numeric_traits<int>::__max);
	add	rax, r12	# tmp157, _101
# /usr/include/c++/13/ext/string_conversions.h:87: 	  || _Range_chk::_S_chk(__tmp, std::is_same<_Ret, int>{}))
	cmp	rcx, rax	# tmp159, tmp157
	jb	.L163	#,
# /usr/include/c++/13/ext/string_conversions.h:90: 	__ret = __tmp;
	mov	ebp, r12d	# __ret, _101
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	test	edx, edx	# _103
	jne	.L166	#,
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_99, _100
.L166:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r13	#, tmp216
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
# src/bfs_levels.cpp:22:     if (n <= 0) {
	test	r12d, r12d	# _101
	jle	.L210	#,
.L154:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	vmovsd	xmm0, QWORD PTR .LC11[rip]	#,
	mov	edx, 42	#,
	mov	esi, ebp	#, __ret
	mov	rdi, r14	#, tmp215
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	mov	r12, rsp	# tmp214,
.LEHB6:
# src/bfs_levels.cpp:31:     Graph graph = generate_graph(n, probability, seed);
	call	_Z14generate_graphidj	#
.LEHE6:
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	xor	edx, edx	#
	mov	rsi, r14	#, tmp215
	mov	rdi, r12	#, tmp214
# src/bfs_levels.cpp:33:     double start_time = omp_get_wtime();
	vmovq	rbx, xmm0	# start_time, tmp233
.LEHB7:
# src/bfs_levels.cpp:35:     std::vector<int> distance = bfs_levels(graph, start);
	call	_Z10bfs_levelsRK5Graphi	#
.LEHE7:
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	call	omp_get_wtime@PLT	#
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vmovq	xmm2, rbx	# start_time, start_time
# /usr/include/c++/13/bits/stl_iterator.h:1077:       : _M_current(__i) { }
	mov	rcx, QWORD PTR 8[rsp]	# _64, MEM[(int * const &)&distance + 8]
	mov	rdi, QWORD PTR [rsp]	# SR.209, MEM[(int * const &)&distance]
# src/bfs_levels.cpp:37:     double elapsed_time = omp_get_wtime() - start_time;
	vsubsd	xmm1, xmm0, xmm2	# elapsed_time, tmp234, start_time
	vmovq	rbx, xmm1	# elapsed_time, elapsed_time
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	cmp	rdi, rcx	# SR.209, _64
	je	.L187	#,
	mov	rax, rdi	# ivtmp.477, SR.209
# /usr/include/c++/13/bits/stl_algobase.h:2126:       typename iterator_traits<_InputIterator>::difference_type __n = 0;
	xor	edx, edx	# __n
	.p2align 4,,10
	.p2align 3
.L174:
# /usr/include/c++/13/bits/stl_algobase.h:2129: 	  ++__n;
	cmp	DWORD PTR [rax], -2147483648	# MEM[(int &)_133],
	adc	rdx, 0	# __n,
# /usr/include/c++/13/bits/stl_algobase.h:2127:       for (; __first != __last; ++__first)
	add	rax, 4	# ivtmp.477,
	cmp	rax, rcx	# ivtmp.477, _64
	jne	.L174	#,
# /usr/include/c++/13/bits/stl_iterator.h:1111: 	++_M_current;
	lea	rax, 4[rdi]	# _89,
# src/bfs_levels.cpp:48:     );
	mov	esi, DWORD PTR [rdi]	# prephitmp_54, *_63
# src/bfs_levels.cpp:43:     );
	mov	r13d, edx	# visited_count, __n
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	cmp	rcx, rax	# _64, _89
	je	.L172	#,
	.p2align 4,,10
	.p2align 3
.L176:
# /usr/include/c++/13/bits/predefined_ops.h:45:       { return *__it1 < *__it2; }
	mov	edx, DWORD PTR [rax]	# _53, MEM[(int &)_111]
# /usr/include/c++/13/bits/stl_algo.h:5715: 	if (__comp(__result, __first))
	cmp	edx, esi	# _53, prephitmp_54
	jle	.L175	#,
	mov	esi, edx	# prephitmp_54, _53
# /usr/include/c++/13/bits/stl_algo.h:5716: 	  __result = __first;
	mov	rdi, rax	# SR.209, ivtmp.470
.L175:
# /usr/include/c++/13/bits/stl_algo.h:5714:       while (++__first != __last)
	add	rax, 4	# ivtmp.470,
	cmp	rax, rcx	# ivtmp.470, _64
	jne	.L176	#,
.L172:
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	lea	r14, _ZSt4cout[rip]	# tmp218,
# src/bfs_levels.cpp:48:     );
	mov	r15d, DWORD PTR [rdi]	# max_distance, *SR.209_55
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 35	#,
	lea	rsi, .LC12[rip]	# tmp176,
	mov	rdi, r14	#, tmp218
.LEHB8:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, ebp	#, __ret
	mov	rdi, r14	#, tmp218
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _36, tmp235
# src/bfs_levels.cpp:50:     std::cout << "Количество вершин: " << n << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 31	#,
	lea	rsi, .LC13[rip]	# tmp179,
	mov	rdi, r14	#, tmp218
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, r13d	#, visited_count
	mov	rdi, r14	#, tmp218
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _39, tmp236
# src/bfs_levels.cpp:51:     std::cout << "Посещено вершин: " << visited_count << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 47	#,
	lea	rsi, .LC14[rip]	# tmp182,
	mov	rdi, r14	#, tmp218
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, r15d	#, max_distance
	mov	rdi, r14	#, tmp218
	call	_ZNSolsEi@PLT	#
	mov	rdi, rax	# _42, tmp237
# src/bfs_levels.cpp:52:     std::cout << "Максимальное расстояние: " << max_distance << '\n';
	mov	esi, 10	#,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c.isra.0	#
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rax, QWORD PTR _ZSt4cout[rip]	# cout._vptr.basic_ostream, cout._vptr.basic_ostream
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	lea	rsi, .LC15[rip]	# tmp192,
	mov	rdi, r14	#, tmp218
# /usr/include/c++/13/ostream:134: 	__pf(*this);
	mov	rdx, QWORD PTR -24[rax]	# _68, MEM[(long int *)_65 + -24B]
	add	rdx, r14	# _68, tmp218
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	mov	eax, DWORD PTR 24[rdx]	# tmp189, _68->_M_flags
# /usr/include/c++/13/bits/ios_base.h:744:       _M_precision = __prec;
	mov	QWORD PTR 8[rdx], 9	# _68->_M_precision,
# /usr/include/c++/13/bits/ios_base.h:84:   { return _Ios_Fmtflags(static_cast<int>(__a) & static_cast<int>(__b)); }
	and	eax, -261	# tmp189,
# /usr/include/c++/13/bits/ios_base.h:88:   { return _Ios_Fmtflags(static_cast<int>(__a) | static_cast<int>(__b)); }
	or	eax, 4	# tmp191,
	mov	DWORD PTR 24[rdx], eax	# MEM[(_Ios_Fmtflags &)_68 + 24], tmp191
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 25	#,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
# /usr/include/c++/13/ostream:223:       { return _M_insert(__f); }
	vmovq	xmm0, rbx	#, elapsed_time
	mov	rdi, r14	#, tmp218
	call	_ZNSo9_M_insertIdEERSoT_@PLT	#
	mov	rdi, rax	# _69, tmp238
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 4	#,
	lea	rsi, .LC16[rip]	# tmp195,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE8:
# src/bfs_levels.cpp:58: }
	mov	rdi, r12	#, tmp214
	call	_ZNSt6vectorIiSaIiEED1Ev	#
# src/graph.hpp:8: struct Graph {
	lea	rdi, 40[rsp]	# tmp198,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
# src/bfs_levels.cpp:57:     return 0;
	xor	eax, eax	# <retval>
.L153:
# src/bfs_levels.cpp:58: }
	mov	rdx, QWORD PTR 104[rsp]	# tmp254, D.107054
	sub	rdx, QWORD PTR fs:40	# tmp254, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L204	#,
	add	rsp, 120	#,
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
.L186:
	.cfi_restore_state
# src/bfs_levels.cpp:11:     int n = 5000;
	mov	ebp, 5000	# __ret,
	lea	r14, 32[rsp]	# tmp215,
	jmp	.L154	#
.L208:
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	lea	r14, 32[rsp]	# tmp215,
	xor	edx, edx	#
	mov	rdi, r13	#, tmp216
	mov	rsi, r14	#, tmp215
.LEHB9:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT	#
.LEHE9:
# /usr/include/c++/13/bits/basic_string.h:213:       { _M_dataplus._M_p = __p; }
	mov	QWORD PTR 64[rsp], rax	# D.96618._M_dataplus._M_p, _87
# /usr/include/c++/13/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	mov	rdi, rax	# _87, tmp228
# /usr/include/c++/13/bits/basic_string.h:250:       { _M_allocated_capacity = __capacity; }
	mov	rax, QWORD PTR 32[rsp]	# MEM[(long unsigned int *)_59], MEM[(long unsigned int *)_59]
	mov	QWORD PTR 80[rsp], rax	# D.96618.D.38863._M_allocated_capacity, MEM[(long unsigned int *)_59]
.L158:
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	mov	rdx, rbx	#, tmp143
	mov	rsi, rbp	#, _2
	call	memcpy@PLT	#
# /usr/include/c++/13/bits/char_traits.h:435: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	jmp	.L160	#
.L159:
	lea	r14, 32[rsp]	# tmp215,
# /usr/include/c++/13/bits/char_traits.h:429: 	if (__n == 0)
	test	rax, rax	# tmp143
	je	.L160	#,
	mov	rdi, r12	# _87, _87
	jmp	.L158	#
.L187:
# src/bfs_levels.cpp:43:     );
	xor	r13d, r13d	# visited_count
	jmp	.L172	#
.L210:
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 83	#,
	lea	rsi, .LC10[rip]	# tmp170,
	lea	rdi, _ZSt4cerr[rip]	# tmp171,
.LEHB10:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE10:
.L171:
# src/bfs_levels.cpp:24:         return 1;
	mov	eax, 1	# <retval>,
	jmp	.L153	#
.L163:
# /usr/include/c++/13/ext/string_conversions.h:88: 	std::__throw_out_of_range(__name);
	mov	rax, QWORD PTR 104[rsp]	# tmp250, D.107054
	sub	rax, QWORD PTR fs:40	# tmp250, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L204	#,
	lea	rdi, .LC9[rip]	# tmp161,
.LEHB11:
	call	_ZSt20__throw_out_of_rangePKc@PLT	#
.LEHE11:
.L207:
# /usr/include/c++/13/bits/basic_string.h:646: 	  std::__throw_logic_error(__N("basic_string: "
	mov	rax, QWORD PTR 104[rsp]	# tmp248, D.107054
	sub	rax, QWORD PTR fs:40	# tmp248, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L204	#,
	lea	rdi, .LC8[rip]	# tmp141,
.LEHB12:
	call	_ZSt19__throw_logic_errorPKc@PLT	#
.LEHE12:
.L204:
# src/bfs_levels.cpp:58: }
	call	__stack_chk_fail@PLT	#
.L209:
# /usr/include/c++/13/ext/string_conversions.h:85: 	std::__throw_invalid_argument(__name);
	mov	rax, QWORD PTR 104[rsp]	# tmp249, D.107054
	sub	rax, QWORD PTR fs:40	# tmp249, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L204	#,
	lea	rdi, .LC9[rip]	# tmp156,
.LEHB13:
	call	_ZSt24__throw_invalid_argumentPKc@PLT	#
.LEHE13:
.L189:
	endbr64	
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	mov	rdi, rax	# tmp168, tmp239
	mov	rax, rdx	# tmp169, tmp240
	vzeroupper
	jmp	.L170	#
.L191:
	endbr64	
# src/graph.hpp:8: struct Graph {
	mov	rbx, rax	# tmp206, tmp243
	vzeroupper
	jmp	.L183	#
.L193:
	endbr64	
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	rbp, rax	# tmp164, tmp231
	mov	r12, rdx	# tmp166, tmp232
	jmp	.L168	#
.L192:
	endbr64	
# src/bfs_levels.cpp:58: }
	mov	rbx, rax	# tmp207, tmp242
	jmp	.L182	#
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
	.uleb128 .L191-.LFB4789
	.uleb128 0
	.uleb128 .LEHB8-.LFB4789
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L192-.LFB4789
	.uleb128 0
	.uleb128 .LEHB9-.LFB4789
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L189-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB10-.LFB4789
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB4789
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L193-.LFB4789
	.uleb128 0x3
	.uleb128 .LEHB12-.LFB4789
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L189-.LFB4789
	.uleb128 0x1
	.uleb128 .LEHB13-.LFB4789
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L193-.LFB4789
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
.L168:
	.cfi_def_cfa_offset 176
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	cmp	DWORD PTR [rbx], 0	# *_99,
	je	.L211	#,
.L169:
# /usr/include/c++/13/bits/basic_string.h:804:       { _M_dispose(); }
	mov	rdi, r13	#, tmp216
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT	#
	mov	rdi, rbp	# tmp168, tmp164
	mov	rax, r12	# tmp169, tmp166
.L170:
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	dec	rax	# tmp169
	jne	.L212	#,
# src/bfs_levels.cpp:16:         } catch (const std::exception&) {
	call	__cxa_begin_catch@PLT	#
# /usr/include/c++/13/ostream:667: 	__ostream_insert(__out, __s,
	mov	edx, 59	#,
	lea	rsi, .LC17[rip]	# tmp201,
	lea	rdi, _ZSt4cerr[rip]	# tmp202,
.LEHB14:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT	#
.LEHE14:
# src/bfs_levels.cpp:19:         }
	call	__cxa_end_catch@PLT	#
	jmp	.L171	#
.L182:
# src/bfs_levels.cpp:58: }
	mov	rdi, r12	#, tmp214
	vzeroupper
	call	_ZNSt6vectorIiSaIiEED1Ev	#
.L183:
# src/graph.hpp:8: struct Graph {
	lea	rdi, 40[rsp]	# tmp211,
	call	_ZNSt6vectorIhSaIhEED1Ev	#
	mov	rax, QWORD PTR 104[rsp]	# tmp253, D.107054
	sub	rax, QWORD PTR fs:40	# tmp253, MEM[(<address-space-1> long unsigned int *)40B]
	jne	.L205	#,
.L184:
	mov	rdi, rbx	#, tmp206
.L206:
.LEHB15:
	call	_Unwind_Resume@PLT	#
.LEHE15:
.L212:
	mov	rax, QWORD PTR 104[rsp]	# tmp251, D.107054
	sub	rax, QWORD PTR fs:40	# tmp251, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L206	#,
.L205:
	call	__stack_chk_fail@PLT	#
.L190:
	endbr64	
# src/bfs_levels.cpp:19:         }
	mov	rbx, rax	# tmp203, tmp241
	vzeroupper
	call	__cxa_end_catch@PLT	#
	mov	rax, QWORD PTR 104[rsp]	# tmp252, D.107054
	sub	rax, QWORD PTR fs:40	# tmp252, MEM[(<address-space-1> long unsigned int *)40B]
	je	.L184	#,
	jmp	.L205	#
.L211:
# /usr/include/c++/13/ext/string_conversions.h:66: 	~_Save_errno() { if (errno == 0) errno = _M_errno; }
	mov	DWORD PTR [rbx], r15d	# *_99, _100
	jmp	.L169	#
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
	.uleb128 .LEHB14-.LCOLDB18
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L190-.LCOLDB18
	.uleb128 0
	.uleb128 .LEHB15-.LCOLDB18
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
.LCOLDE18:
	.section	.text.startup
.LHOTE18:
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	-1
	.long	1072693247
	.align 8
.LC5:
	.long	0
	.long	1106247680
	.align 8
.LC6:
	.long	0
	.long	1005584384
	.align 8
.LC7:
	.long	0
	.long	1072693248
	.align 8
.LC11:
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
