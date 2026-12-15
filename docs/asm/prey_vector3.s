
VECTOR3_VectorAdd_:  ; 175A0
  0175A0  d9 02                    fld     dword ptr [edx]
  0175A2  d8 03                    fadd    dword ptr [ebx]
  0175A4  d9 18                    fstp    dword ptr [eax]
  0175A6  d9 42 04                 fld     dword ptr [edx+4]
  0175A9  d8 43 04                 fadd    dword ptr [ebx+4]
  0175AC  d9 58 04                 fstp    dword ptr [eax+4]
  0175AF  d9 42 08                 fld     dword ptr [edx+8]
  0175B2  d8 43 08                 fadd    dword ptr [ebx+8]
  0175B5  d9 58 08                 fstp    dword ptr [eax+8]
  0175B8  c3                       retn
  0175B9  8d 40 00                 lea     eax, [eax+0]

VECTOR3_VectorSub_:  ; 175BC
  0175BC  d9 02                    fld     dword ptr [edx]
  0175BE  d8 23                    fsub    dword ptr [ebx]
  0175C0  d9 18                    fstp    dword ptr [eax]
  0175C2  d9 42 04                 fld     dword ptr [edx+4]
  0175C5  d8 63 04                 fsub    dword ptr [ebx+4]
  0175C8  d9 58 04                 fstp    dword ptr [eax+4]
  0175CB  d9 42 08                 fld     dword ptr [edx+8]
  0175CE  d8 63 08                 fsub    dword ptr [ebx+8]
  0175D1  d9 58 08                 fstp    dword ptr [eax+8]
  0175D4  c3                       retn
  0175D5  8d 40 00                 lea     eax, [eax+0]

VECTOR3_ScaleVector_:  ; 175D8
  0175D8  d9 44 24 04              fld     [esp+arg_0]
  0175DC  d9 02                    fld     dword ptr [edx]
  0175DE  d8 c9                    fmul    st, st(1)
  0175E0  d9 18                    fstp    dword ptr [eax]
  0175E2  d9 42 04                 fld     dword ptr [edx+4]
  0175E5  d8 c9                    fmul    st, st(1)
  0175E7  d9 58 04                 fstp    dword ptr [eax+4]
  0175EA  d8 4a 08                 fmul    dword ptr [edx+8]
  0175ED  d9 58 08                 fstp    dword ptr [eax+8]
  0175F0  c2 04 00                 retn    4
  0175F3  90                       nop

VECTOR3_VectorLength_:  ; 175F4
  0175F4  55                       push    ebp
  0175F5  89 e5                    mov     ebp, esp
  0175F7  83 ec 04                 sub     esp, 4
  0175FA  83 e4 f8                 and     esp, 0FFFFFFF8h
  0175FD  d9 40 04                 fld     dword ptr [eax+4]
  017600  d8 c8                    fmul    st, st
  017602  d9 00                    fld     dword ptr [eax]
  017604  d8 c8                    fmul    st, st
  017606  de c1                    faddp   st(1), st
  017608  d9 40 08                 fld     dword ptr [eax+8]
  01760B  d8 c8                    fmul    st, st
  01760D  de c1                    faddp   st(1), st
  01760F  d9 fa                    fsqrt
  017611  d9 1c 24                 fstp    [esp+4+var_4]
  017614  e8 83 9a 00 00           call    __get_errno_ptr_; errno
  017619  d9 04 24                 fld     [esp+4+var_4]
  01761C  89 ec                    mov     esp, ebp
  01761E  5d                       pop     ebp
  01761F  c3                       retn

VECTOR3_NormalizeVector_:  ; 17620
  017620  52                       push    edx
  017621  83 ec 08                 sub     esp, 8
  017624  89 c2                    mov     edx, eax
  017626  d9 40 04                 fld     dword ptr [eax+4]
  017629  d8 c8                    fmul    st, st
  01762B  d9 00                    fld     dword ptr [eax]
  01762D  d8 c8                    fmul    st, st
  01762F  de c1                    faddp   st(1), st
  017631  d9 40 08                 fld     dword ptr [eax+8]
  017634  d8 c8                    fmul    st, st
  017636  de c1                    faddp   st(1), st
  017638  d9 fa                    fsqrt
  01763A  d9 5c 24 04              fstp    [esp+0Ch+var_8]
  01763E  e8 59 9a 00 00           call    __get_errno_ptr_; errno
  017643  d9 e8                    fld1
  017645  d9 02                    fld     dword ptr [edx]
  017647  d9 c9                    fxch    st(1)
  017649  d8 74 24 04              fdiv    [esp+0Ch+var_8]
  01764D  d9 c9                    fxch    st(1)
  01764F  d8 c9                    fmul    st, st(1)
  017651  d9 42 04                 fld     dword ptr [edx+4]
  017654  d8 ca                    fmul    st, st(2)
  017656  d9 42 08                 fld     dword ptr [edx+8]
  017659  de cb                    fmulp   st(3), st
  01765B  d9 c9                    fxch    st(1)
  01765D  d9 1a                    fstp    dword ptr [edx]
  01765F  d9 5a 04                 fstp    dword ptr [edx+4]
  017662  d9 5a 08                 fstp    dword ptr [edx+8]
  017665  83 c4 08                 add     esp, 8
  017668  5a                       pop     edx
  017669  c3                       retn
  01766A  8b c0                    mov     eax, eax

VECTOR3_2x2Det_:  ; 1766C
  01766C  d9 44 24 04              fld     [esp+arg_0]
  017670  d8 4c 24 10              fmul    [esp+arg_C]
  017674  d9 44 24 0c              fld     [esp+arg_8]
  017678  d8 4c 24 08              fmul    [esp+arg_4]
  01767C  de e9                    fsubp   st(1), st
  01767E  c2 10 00                 retn    10h
  017681  8d 40 00                 lea     eax, [eax+0]

VECTOR3_CrossProduct_:  ; 17684
  017684  51                       push    ecx
  017685  83 ec 08                 sub     esp, 8
  017688  8b 4a 04                 mov     ecx, [edx+4]
  01768B  d9 43 08                 fld     dword ptr [ebx+8]
  01768E  89 0c 24                 mov     [esp+0Ch+var_C], ecx
  017691  8b 4a 08                 mov     ecx, [edx+8]
  017694  d8 0c 24                 fmul    [esp+0Ch+var_C]
  017697  89 4c 24 04              mov     [esp+0Ch+var_8], ecx
  01769B  8b 4b 04                 mov     ecx, [ebx+4]
  01769E  89 0c 24                 mov     [esp+0Ch+var_C], ecx
  0176A1  d9 04 24                 fld     [esp+0Ch+var_C]
  0176A4  d8 4c 24 04              fmul    [esp+0Ch+var_8]
  0176A8  de e9                    fsubp   st(1), st
  0176AA  d9 18                    fstp    dword ptr [eax]
  0176AC  8b 0a                    mov     ecx, [edx]
  0176AE  d9 43 08                 fld     dword ptr [ebx+8]
  0176B1  89 0c 24                 mov     [esp+0Ch+var_C], ecx
  0176B4  8b 4a 08                 mov     ecx, [edx+8]
  0176B7  d8 0c 24                 fmul    [esp+0Ch+var_C]
  0176BA  89 4c 24 04              mov     [esp+0Ch+var_8], ecx
  0176BE  8b 0b                    mov     ecx, [ebx]
  0176C0  89 0c 24                 mov     [esp+0Ch+var_C], ecx
  0176C3  d9 04 24                 fld     [esp+0Ch+var_C]
  0176C6  d8 4c 24 04              fmul    [esp+0Ch+var_8]
  0176CA  de e9                    fsubp   st(1), st
  0176CC  d9 e0                    fchs
  0176CE  d9 58 04                 fstp    dword ptr [eax+4]
  0176D1  8b 0a                    mov     ecx, [edx]
  0176D3  d9 43 04                 fld     dword ptr [ebx+4]
  0176D6  89 0c 24                 mov     [esp+0Ch+var_C], ecx
  0176D9  8b 52 04                 mov     edx, [edx+4]
  0176DC  d8 0c 24                 fmul    [esp+0Ch+var_C]
  0176DF  89 14 24                 mov     [esp+0Ch+var_C], edx
  0176E2  8b 13                    mov     edx, [ebx]
  0176E4  89 54 24 04              mov     [esp+0Ch+var_8], edx
  0176E8  d9 44 24 04              fld     [esp+0Ch+var_8]
  0176EC  d8 0c 24                 fmul    [esp+0Ch+var_C]
  0176EF  de e9                    fsubp   st(1), st
  0176F1  d9 58 08                 fstp    dword ptr [eax+8]
  0176F4  83 c4 08                 add     esp, 8
  0176F7  59                       pop     ecx
  0176F8  c3                       retn
  0176F9  8d 40 00                 lea     eax, [eax+0]

VECTOR3_TripleProduct_:  ; 176FC
  0176FC  51                       push    ecx
  0176FD  83 ec 0c                 sub     esp, 0Ch
  017700  89 c1                    mov     ecx, eax
  017702  89 e0                    mov     eax, esp
  017704  e8 7b ff ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  017709  d9 41 04                 fld     dword ptr [ecx+4]
  01770C  d8 4c 24 04              fmul    [esp+10h+var_C]
  017710  d9 01                    fld     dword ptr [ecx]
  017712  d8 0c 24                 fmul    [esp+10h+var_10]
  017715  de c1                    faddp   st(1), st
  017717  d9 41 08                 fld     dword ptr [ecx+8]
  01771A  d8 4c 24 08              fmul    [esp+10h+var_8]
  01771E  de c1                    faddp   st(1), st
  017720  83 c4 0c                 add     esp, 0Ch
  017723  59                       pop     ecx
  017724  c3                       retn
  017725  8d 40 00                 lea     eax, [eax+0]

VECTOR3_DecomposeVector_:  ; 17728
  017728  51                       push    ecx
  017729  83 ec 08                 sub     esp, 8
  01772C  89 c1                    mov     ecx, eax
  01772E  d9 40 04                 fld     dword ptr [eax+4]
  017731  d8 c8                    fmul    st, st
  017733  d9 00                    fld     dword ptr [eax]
  017735  d8 c8                    fmul    st, st
  017737  de c1                    faddp   st(1), st
  017739  d9 40 08                 fld     dword ptr [eax+8]
  01773C  d8 c8                    fmul    st, st
  01773E  de c1                    faddp   st(1), st
  017740  d9 fa                    fsqrt
  017742  d9 5c 24 04              fstp    [esp+0Ch+var_8]
  017746  e8 51 99 00 00           call    __get_errno_ptr_; errno
  01774B  8b 44 24 04              mov     eax, [esp+0Ch+var_8]
  01774F  89 03                    mov     [ebx], eax
  017751  d9 e8                    fld1
  017753  d9 01                    fld     dword ptr [ecx]
  017755  d9 c9                    fxch    st(1)
  017757  d8 33                    fdiv    dword ptr [ebx]
  017759  d9 c9                    fxch    st(1)
  01775B  d8 c9                    fmul    st, st(1)
  01775D  d9 1a                    fstp    dword ptr [edx]
  01775F  d9 41 04                 fld     dword ptr [ecx+4]
  017762  d8 c9                    fmul    st, st(1)
  017764  d9 5a 04                 fstp    dword ptr [edx+4]
  017767  d8 49 08                 fmul    dword ptr [ecx+8]
  01776A  d9 5a 08                 fstp    dword ptr [edx+8]
  01776D  83 c4 08                 add     esp, 8
  017770  59                       pop     ecx
  017771  c3                       retn
  017772  8b c0                    mov     eax, eax

VECTOR3_RotateVAV_:  ; 17774
  017774  53                       push    ebx
  017775  51                       push    ecx
  017776  57                       push    edi
  017777  55                       push    ebp
  017778  83 ec 34                 sub     esp, 34h
  01777B  89 f5                    mov     ebp, esi
  01777D  89 d1                    mov     ecx, edx
  01777F  89 c6                    mov     esi, eax
  017781  d9 00                    fld     dword ptr [eax]
  017783  d8 4c 24 48              fmul    [esp+44h+arg_0]
  017787  d9 40 04                 fld     dword ptr [eax+4]
  01778A  d8 4c 24 48              fmul    [esp+44h+arg_0]
  01778E  d9 40 08                 fld     dword ptr [eax+8]
  017791  d8 4c 24 48              fmul    [esp+44h+arg_0]
  017795  89 c3                    mov     ebx, eax
  017797  89 e0                    mov     eax, esp
  017799  d9 ca                    fxch    st(2)
  01779B  d9 5c 24 24              fstp    [esp+44h+var_20]
  01779F  d9 5c 24 28              fstp    [esp+44h+var_1C]
  0177A3  d9 5c 24 2c              fstp    [esp+44h+var_18]
  0177A7  e8 d8 fe ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  0177AC  d9 44 24 4c              fld     [esp+44h+arg_4]
  0177B0  d9 04 24                 fld     [esp+44h+var_44]
  0177B3  d8 c9                    fmul    st, st(1)
  0177B5  d9 44 24 04              fld     [esp+44h+var_40]
  0177B9  d8 ca                    fmul    st, st(2)
  0177BB  d9 44 24 08              fld     [esp+44h+var_3C]
  0177BF  de cb                    fmulp   st(3), st
  0177C1  d9 c9                    fxch    st(1)
  0177C3  d9 1c 24                 fstp    [esp+44h+var_44]
  0177C6  d9 5c 24 04              fstp    [esp+44h+var_40]
  0177CA  d9 5c 24 08              fstp    [esp+44h+var_3C]
  0177CE  d9 41 04                 fld     dword ptr [ecx+4]
  0177D1  d8 4e 04                 fmul    dword ptr [esi+4]
  0177D4  d9 01                    fld     dword ptr [ecx]
  0177D6  d8 0e                    fmul    dword ptr [esi]
  0177D8  de c1                    faddp   st(1), st
  0177DA  d9 41 08                 fld     dword ptr [ecx+8]
  0177DD  d8 4e 08                 fmul    dword ptr [esi+8]
  0177E0  de c1                    faddp   st(1), st
  0177E2  d9 e8                    fld1
  0177E4  d8 64 24 48              fsub    [esp+44h+arg_0]
  0177E8  de c9                    fmulp   st(1), st
  0177EA  d9 01                    fld     dword ptr [ecx]
  0177EC  d8 c9                    fmul    st, st(1)
  0177EE  d9 41 04                 fld     dword ptr [ecx+4]
  0177F1  d8 ca                    fmul    st, st(2)
  0177F3  d9 41 08                 fld     dword ptr [ecx+8]
  0177F6  de cb                    fmulp   st(3), st
  0177F8  89 ef                    mov     edi, ebp
  0177FA  d9 44 24 24              fld     [esp+44h+var_20]
  0177FE  d9 44 24 28              fld     [esp+44h+var_1C]
  017802  d9 44 24 2c              fld     [esp+44h+var_18]
  017806  d9 ca                    fxch    st(2)
  017808  d8 04 24                 fadd    [esp+44h+var_44]
  01780B  d9 c9                    fxch    st(1)
  01780D  d8 44 24 04              fadd    [esp+44h+var_40]
  017811  d9 ca                    fxch    st(2)
  017813  d8 44 24 08              fadd    [esp+44h+var_3C]
  017817  8d 74 24 0c              lea     esi, [esp+44h+var_38]
  01781B  d9 cc                    fxch    st(4)
  01781D  d9 5c 24 18              fstp    [esp+44h+var_2C]
  017821  d9 ca                    fxch    st(2)
  017823  d9 5c 24 1c              fstp    [esp+44h+var_28]
  017827  d9 cb                    fxch    st(3)
  017829  d9 5c 24 20              fstp    [esp+44h+var_24]
  01782D  d8 44 24 18              fadd    [esp+44h+var_2C]
  017831  d9 ca                    fxch    st(2)
  017833  d8 44 24 1c              fadd    [esp+44h+var_28]
  017837  d9 c9                    fxch    st(1)
  017839  d8 44 24 20              fadd    [esp+44h+var_24]
  01783D  d9 ca                    fxch    st(2)
  01783F  d9 5c 24 0c              fstp    [esp+44h+var_38]
  017843  d9 5c 24 10              fstp    [esp+44h+var_34]
  017847  d9 5c 24 14              fstp    [esp+44h+var_30]
  01784B  a5                       movsd
  01784C  a5                       movsd
  01784D  a5                       movsd
  01784E  89 e8                    mov     eax, ebp
  017850  83 c4 34                 add     esp, 34h
  017853  5d                       pop     ebp
  017854  5f                       pop     edi
  017855  59                       pop     ecx
  017856  5b                       pop     ebx
  017857  c2 08 00                 retn    8
  01785A  00 00 00 00 00 00        align 10h
