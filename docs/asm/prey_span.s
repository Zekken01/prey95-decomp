
GetSpan_:  ; 17280
  017280  52                       push    edx
  017281  a1 44 40 0d 00           mov     eax, _spancache; D:\SOURCE\PREY\span.c
  017286  8b 15 40 40 0d 00        mov     edx, _spannodeptr; D:\SOURCE\PREY\span.c
  01728C  05 a0 86 01 00           add     eax, (offset loc_1869E+2)
  017291  39 d0                    cmp     eax, edx
  017293  77 0d                    ja      short loc_172A2
  017295  68 fc 04 04 00           push    offset aSpanDepletedSp; "SPAN: Depleted Span Cache\n"
  01729A  e8 95 49 00 00           call    Error_; P:\LIBMACT\util_lib.c
  01729F  83 c4 04                 add     esp, 4
  0172A2  a1 40 40 0d 00           mov     eax, _spannodeptr; D:\SOURCE\PREY\span.c
  0172A7  8d 50 10                 lea     edx, [eax+10h]
  0172AA  89 15 40 40 0d 00        mov     _spannodeptr, edx; D:\SOURCE\PREY\span.c
  0172B0  5a                       pop     edx
  0172B1  c3                       retn
  0172B2  8b c0                    mov     eax, eax

InitSpanBuffer_:  ; 172B4
  0172B4  53                       push    ebx
  0172B5  52                       push    edx
  0172B6  8b 15 44 26 04 00        mov     edx, _spanbufferstarted; D:\SOURCE\PREY\span.c
  0172BC  85 d2                    test    edx, edx
  0172BE  74 08                    jz      short loc_172C8
  0172C0  e8 8f 00 00 00           call    ResetSpanBuffer_; D:\SOURCE\PREY\span.c
  0172C5  5a                       pop     edx
  0172C6  5b                       pop     ebx
  0172C7  c3                       retn
  0172C8  bb 01 00 00 00           mov     ebx, 1
  0172CD  b8 a0 86 01 00           mov     eax, (offset loc_1869E+2)
  0172D2  89 1d 44 26 04 00        mov     _spanbufferstarted, ebx; D:\SOURCE\PREY\span.c
  0172D8  e8 77 4c 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0172DD  a3 44 40 0d 00           mov     _spancache, eax; D:\SOURCE\PREY\span.c
  0172E2  b8 10 00 00 00           mov     eax, 10h
  0172E7  e8 68 4c 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0172EC  89 82 20 3d 0d 00        mov     _spanbuffer[edx], eax; D:\SOURCE\PREY\span.c
  0172F2  c7 00 fe ff ff ff        mov     dword ptr [eax], 0FFFFFFFEh
  0172F8  89 40 0c                 mov     [eax+0Ch], eax
  0172FB  89 40 08                 mov     [eax+8], eax
  0172FE  8b 82 20 3d 0d 00        mov     eax, _spanbuffer[edx]; D:\SOURCE\PREY\span.c
  017304  83 c2 04                 add     edx, 4
  017307  c7 40 04 fe ff ff ff     mov     dword ptr [eax+4], 0FFFFFFFEh
  01730E  81 fa 20 03 00 00        cmp     edx, 320h
  017314  75 cc                    jnz     short loc_172E2
  017316  5a                       pop     edx
  017317  5b                       pop     ebx
  017318  c3                       retn
  017319  8d 40 00                 lea     eax, [eax+0]

FreeSpanBuffer_:  ; 1731C
  01731C  53                       push    ebx
  01731D  52                       push    edx
  01731E  83 3d 44 26 04 00 00     cmp     _spanbufferstarted, 0; D:\SOURCE\PREY\span.c
  017325  74 2a                    jz      short loc_17351
  017327  31 db                    xor     ebx, ebx
  017329  31 d2                    xor     edx, edx
  01732B  89 1d 44 26 04 00        mov     _spanbufferstarted, ebx; D:\SOURCE\PREY\span.c
  017331  8b 82 20 3d 0d 00        mov     eax, _spanbuffer[edx]; D:\SOURCE\PREY\span.c
  017337  83 c2 04                 add     edx, 4
  01733A  e8 5d 4c 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01733F  81 fa 20 03 00 00        cmp     edx, 320h
  017345  75 ea                    jnz     short loc_17331
  017347  a1 44 40 0d 00           mov     eax, _spancache; D:\SOURCE\PREY\span.c
  01734C  e8 4b 4c 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017351  5a                       pop     edx
  017352  5b                       pop     ebx
  017353  c3                       retn

ResetSpanBuffer_:  ; 17354
  017354  52                       push    edx
  017355  a1 44 40 0d 00           mov     eax, _spancache; D:\SOURCE\PREY\span.c
  01735A  a3 40 40 0d 00           mov     _spannodeptr, eax; D:\SOURCE\PREY\span.c
  01735F  31 c0                    xor     eax, eax
  017361  8b 90 20 3d 0d 00        mov     edx, _spanbuffer[eax]; D:\SOURCE\PREY\span.c
  017367  89 52 0c                 mov     [edx+0Ch], edx
  01736A  83 c0 04                 add     eax, 4
  01736D  89 52 08                 mov     [edx+8], edx
  017370  3d 20 03 00 00           cmp     eax, 320h
  017375  75 ea                    jnz     short loc_17361
  017377  5a                       pop     edx
  017378  c3                       retn
  017379  8d 40 00                 lea     eax, [eax+0]

SpanDepth_:  ; 1737C
  01737C  53                       push    ebx
  01737D  51                       push    ecx
  01737E  52                       push    edx
  01737F  56                       push    esi
  017380  57                       push    edi
  017381  55                       push    ebp
  017382  89 c6                    mov     esi, eax
  017384  b9 fe ff ff ff           mov     ecx, 0FFFFFFFEh
  017389  8b 50 08                 mov     edx, [eax+8]
  01738C  31 db                    xor     ebx, ebx
  01738E  39 c2                    cmp     edx, eax
  017390  74 34                    jz      short loc_173C6
  017392  8b 7a 04                 mov     edi, [edx+4]
  017395  57                       push    edi
  017396  8b 2a                    mov     ebp, [edx]
  017398  55                       push    ebp
  017399  53                       push    ebx
  01739A  68 18 05 04 00           push    offset aSpanLdStartxLd; "span%ld startx=%ld endx=%ld\n"
  01739F  41                       inc     ecx
  0173A0  e8 ca 5b 00 00           call    printf_; printf
  0173A5  43                       inc     ebx
  0173A6  8b 02                    mov     eax, [edx]
  0173A8  83 c4 10                 add     esp, 10h
  0173AB  39 c1                    cmp     ecx, eax
  0173AD  75 0d                    jnz     short loc_173BC
  0173AF  68 38 05 04 00           push    offset aNonMergedSpan; "Non-merged span\n"
  0173B4  e8 7b 48 00 00           call    Error_; P:\LIBMACT\util_lib.c
  0173B9  83 c4 04                 add     esp, 4
  0173BC  8b 4a 04                 mov     ecx, [edx+4]
  0173BF  8b 52 08                 mov     edx, [edx+8]
  0173C2  39 f2                    cmp     edx, esi
  0173C4  75 cc                    jnz     short loc_17392
  0173C6  89 d8                    mov     eax, ebx
  0173C8  5d                       pop     ebp
  0173C9  5f                       pop     edi
  0173CA  5e                       pop     esi
  0173CB  5a                       pop     edx
  0173CC  59                       pop     ecx
  0173CD  5b                       pop     ebx
  0173CE  c3                       retn
  0173CF  90                       nop

AddSpan_:  ; 173D0
  0173D0  56                       push    esi
  0173D1  57                       push    edi
  0173D2  55                       push    ebp
  0173D3  83 ec 18                 sub     esp, 18h
  0173D6  89 c5                    mov     ebp, eax
  0173D8  89 d7                    mov     edi, edx
  0173DA  89 5c 24 04              mov     [esp+24h+var_20], ebx
  0173DE  89 0c 24                 mov     [esp+24h+var_24], ecx
  0173E1  89 c2                    mov     edx, eax
  0173E3  89 d8                    mov     eax, ebx
  0173E5  c1 f8 10                 sar     eax, 10h
  0173E8  89 44 24 10              mov     [esp+24h+var_14], eax
  0173EC  89 f8                    mov     eax, edi
  0173EE  c1 fa 10                 sar     edx, 10h
  0173F1  c1 f8 10                 sar     eax, 10h
  0173F4  31 db                    xor     ebx, ebx
  0173F6  8b 04 85 20 3d 0d 00     mov     eax, _spanbuffer[eax*4]; D:\SOURCE\PREY\span.c
  0173FD  89 54 24 0c              mov     [esp+24h+var_18], edx
  017401  89 5c 24 08              mov     [esp+24h+var_1C], ebx
  017405  8b 70 08                 mov     esi, [eax+8]
  017408  89 44 24 14              mov     [esp+24h+var_10], eax
  01740C  39 c6                    cmp     esi, eax
  01740E  74 48                    jz      short loc_17458
  017410  3b 16                    cmp     edx, [esi]
  017412  7d 1c                    jge     short loc_17430
  017414  e8 67 fe ff ff           call    GetSpan_; D:\SOURCE\PREY\span.c
  017419  89 70 08                 mov     [eax+8], esi
  01741C  8b 5e 0c                 mov     ebx, [esi+0Ch]
  01741F  89 58 0c                 mov     [eax+0Ch], ebx
  017422  89 43 08                 mov     [ebx+8], eax
  017425  89 46 0c                 mov     [esi+0Ch], eax
  017428  89 44 24 08              mov     [esp+24h+var_1C], eax
  01742C  89 10                    mov     [eax], edx
  01742E  eb 28                    jmp     short loc_17458
  017430  8b 46 04                 mov     eax, [esi+4]
  017433  40                       inc     eax
  017434  39 c2                    cmp     edx, eax
  017436  7f 15                    jg      short loc_1744D
  017438  8b 54 24 10              mov     edx, [esp+24h+var_14]
  01743C  3b 56 04                 cmp     edx, [esi+4]
  01743F  0f 8e 53 01 00 00        jle     loc_17598
  017445  89 c2                    mov     edx, eax
  017447  89 74 24 08              mov     [esp+24h+var_1C], esi
  01744B  eb 0b                    jmp     short loc_17458
  01744D  8b 44 24 14              mov     eax, [esp+24h+var_10]
  017451  8b 76 08                 mov     esi, [esi+8]
  017454  39 c6                    cmp     esi, eax
  017456  75 b8                    jnz     short loc_17410
  017458  8b 74 24 08              mov     esi, [esp+24h+var_1C]
  01745C  85 f6                    test    esi, esi
  01745E  75 42                    jnz     short loc_174A2
  017460  8b 5c 24 14              mov     ebx, [esp+24h+var_10]
  017464  e8 17 fe ff ff           call    GetSpan_; D:\SOURCE\PREY\span.c
  017469  89 58 08                 mov     [eax+8], ebx
  01746C  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  01746F  89 58 0c                 mov     [eax+0Ch], ebx
  017472  8b 5c 24 14              mov     ebx, [esp+24h+var_10]
  017476  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  017479  89 43 08                 mov     [ebx+8], eax
  01747C  8b 5c 24 14              mov     ebx, [esp+24h+var_10]
  017480  89 43 0c                 mov     [ebx+0Ch], eax
  017483  8b 0c 24                 mov     ecx, [esp+24h+var_24]
  017486  89 10                    mov     [eax], edx
  017488  8b 54 24 10              mov     edx, [esp+24h+var_14]
  01748C  8b 5c 24 04              mov     ebx, [esp+24h+var_20]
  017490  89 50 04                 mov     [eax+4], edx
  017493  89 fa                    mov     edx, edi
  017495  89 e8                    mov     eax, ebp
  017497  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  01749D  e9 f6 00 00 00           jmp     loc_17598
  0174A2  8b 76 08                 mov     esi, [esi+8]
  0174A5  e9 c3 00 00 00           jmp     loc_1756D
  0174AA  8b 1e                    mov     ebx, [esi]
  0174AC  8b 4c 24 10              mov     ecx, [esp+24h+var_14]
  0174B0  4b                       dec     ebx
  0174B1  39 cb                    cmp     ebx, ecx
  0174B3  7e 3f                    jle     short loc_174F4
  0174B5  89 cb                    mov     ebx, ecx
  0174B7  8b 4c 24 08              mov     ecx, [esp+24h+var_1C]
  0174BB  8b 74 24 0c              mov     esi, [esp+24h+var_18]
  0174BF  89 59 04                 mov     [ecx+4], ebx
  0174C2  39 f2                    cmp     edx, esi
  0174C4  75 18                    jnz     short loc_174DE
  0174C6  8b 0c 24                 mov     ecx, [esp+24h+var_24]
  0174C9  8b 5c 24 04              mov     ebx, [esp+24h+var_20]
  0174CD  89 fa                    mov     edx, edi
  0174CF  89 e8                    mov     eax, ebp
  0174D1  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  0174D7  83 c4 18                 add     esp, 18h
  0174DA  5d                       pop     ebp
  0174DB  5f                       pop     edi
  0174DC  5e                       pop     esi
  0174DD  c3                       retn
  0174DE  8b 0c 24                 mov     ecx, [esp+24h+var_24]
  0174E1  8b 5c 24 04              mov     ebx, [esp+24h+var_20]
  0174E5  89 fa                    mov     edx, edi
  0174E7  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  0174ED  83 c4 18                 add     esp, 18h
  0174F0  5d                       pop     ebp
  0174F1  5f                       pop     edi
  0174F2  5e                       pop     esi
  0174F3  c3                       retn
  0174F4  c1 e3 10                 shl     ebx, 10h
  0174F7  3b 4e 04                 cmp     ecx, [esi+4]
  0174FA  7f 3e                    jg      short loc_1753A
  0174FC  3b 54 24 0c              cmp     edx, [esp+24h+var_18]
  017500  75 08                    jnz     short loc_1750A
  017502  89 f9                    mov     ecx, edi
  017504  89 fa                    mov     edx, edi
  017506  89 e8                    mov     eax, ebp
  017508  eb 04                    jmp     short loc_1750E
  01750A  89 f9                    mov     ecx, edi
  01750C  89 fa                    mov     edx, edi
  01750E  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  017514  8b 54 24 08              mov     edx, [esp+24h+var_1C]
  017518  8b 46 04                 mov     eax, [esi+4]
  01751B  89 42 04                 mov     [edx+4], eax
  01751E  8b 56 0c                 mov     edx, [esi+0Ch]
  017521  8b 46 08                 mov     eax, [esi+8]
  017524  89 42 08                 mov     [edx+8], eax
  017527  8b 56 0c                 mov     edx, [esi+0Ch]
  01752A  89 50 0c                 mov     [eax+0Ch], edx
  01752D  89 76 08                 mov     [esi+8], esi
  017530  89 76 0c                 mov     [esi+0Ch], esi
  017533  83 c4 18                 add     esp, 18h
  017536  5d                       pop     ebp
  017537  5f                       pop     edi
  017538  5e                       pop     esi
  017539  c3                       retn
  01753A  3b 54 24 0c              cmp     edx, [esp+24h+var_18]
  01753E  75 08                    jnz     short loc_17548
  017540  89 f9                    mov     ecx, edi
  017542  89 fa                    mov     edx, edi
  017544  89 e8                    mov     eax, ebp
  017546  eb 04                    jmp     short loc_1754C
  017548  89 f9                    mov     ecx, edi
  01754A  89 fa                    mov     edx, edi
  01754C  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  017552  8b 5e 0c                 mov     ebx, [esi+0Ch]
  017555  8b 46 08                 mov     eax, [esi+8]
  017558  8b 56 04                 mov     edx, [esi+4]
  01755B  89 43 08                 mov     [ebx+8], eax
  01755E  8b 4e 0c                 mov     ecx, [esi+0Ch]
  017561  89 48 0c                 mov     [eax+0Ch], ecx
  017564  89 76 08                 mov     [esi+8], esi
  017567  42                       inc     edx
  017568  89 76 0c                 mov     [esi+0Ch], esi
  01756B  89 c6                    mov     esi, eax
  01756D  89 d0                    mov     eax, edx
  01756F  8b 5c 24 14              mov     ebx, [esp+24h+var_10]
  017573  c1 e0 10                 shl     eax, 10h
  017576  39 de                    cmp     esi, ebx
  017578  0f 85 2c ff ff ff        jnz     loc_174AA
  01757E  8b 0c 24                 mov     ecx, [esp+24h+var_24]
  017581  8b 5c 24 04              mov     ebx, [esp+24h+var_20]
  017585  89 fa                    mov     edx, edi
  017587  ff 15 74 24 0d 00        call    __span_function; D:\SOURCE\PREY\engine.c
  01758D  8b 54 24 08              mov     edx, [esp+24h+var_1C]
  017591  8b 44 24 10              mov     eax, [esp+24h+var_14]
  017595  89 42 04                 mov     [edx+4], eax
  017598  83 c4 18                 add     esp, 18h
  01759B  5d                       pop     ebp
  01759C  5f                       pop     edi
  01759D  5e                       pop     esi
  01759E  c3                       retn
  01759F  00                       align 10h
