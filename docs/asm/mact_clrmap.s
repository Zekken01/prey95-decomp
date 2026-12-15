
RGB_TO_YIQ_:  ; 1AFC0
  01AFC0  dd 40 08                 fld     qword ptr [eax+8]
  01AFC3  dc 0d f0 08 04 00        fmul    dbl_408F0
  01AFC9  dd 00                    fld     qword ptr [eax]
  01AFCB  dc 0d f8 08 04 00        fmul    dbl_408F8
  01AFD1  de c1                    faddp   st(1), st
  01AFD3  dd 40 10                 fld     qword ptr [eax+10h]
  01AFD6  dc 0d 00 09 04 00        fmul    dbl_40900
  01AFDC  de c1                    faddp   st(1), st
  01AFDE  dd 1a                    fstp    qword ptr [edx]
  01AFE0  dd 40 08                 fld     qword ptr [eax+8]
  01AFE3  dc 0d 08 09 04 00        fmul    dbl_40908
  01AFE9  dd 00                    fld     qword ptr [eax]
  01AFEB  dc 0d 10 09 04 00        fmul    dbl_40910
  01AFF1  de e1                    fsubrp  st(1), st
  01AFF3  dd 40 10                 fld     qword ptr [eax+10h]
  01AFF6  dc 0d 18 09 04 00        fmul    dbl_40918
  01AFFC  de e9                    fsubp   st(1), st
  01AFFE  dd 5a 08                 fstp    qword ptr [edx+8]
  01B001  dd 40 08                 fld     qword ptr [eax+8]
  01B004  dc 0d 20 09 04 00        fmul    dbl_40920
  01B00A  dd 00                    fld     qword ptr [eax]
  01B00C  dc 0d 28 09 04 00        fmul    dbl_40928
  01B012  de e1                    fsubrp  st(1), st
  01B014  dd 40 10                 fld     qword ptr [eax+10h]
  01B017  dc 0d 30 09 04 00        fmul    dbl_40930
  01B01D  de c1                    faddp   st(1), st
  01B01F  dd 5a 10                 fstp    qword ptr [edx+10h]
  01B022  c3                       retn
  01B023  90                       nop

YIQ_TO_RGB_:  ; 1B024
  01B024  dd 40 08                 fld     qword ptr [eax+8]
  01B027  dc 0d 38 09 04 00        fmul    dbl_40938
  01B02D  dc 00                    fadd    qword ptr [eax]
  01B02F  dd 40 10                 fld     qword ptr [eax+10h]
  01B032  dc 0d 40 09 04 00        fmul    dbl_40940
  01B038  de c1                    faddp   st(1), st
  01B03A  dd 1a                    fstp    qword ptr [edx]
  01B03C  dd 40 08                 fld     qword ptr [eax+8]
  01B03F  dc 0d 48 09 04 00        fmul    dbl_40948
  01B045  dc 28                    fsubr   qword ptr [eax]
  01B047  dd 40 10                 fld     qword ptr [eax+10h]
  01B04A  dc 0d 50 09 04 00        fmul    dbl_40950
  01B050  de e9                    fsubp   st(1), st
  01B052  dd 5a 08                 fstp    qword ptr [edx+8]
  01B055  dd 40 08                 fld     qword ptr [eax+8]
  01B058  dc 0d 58 09 04 00        fmul    dbl_40958
  01B05E  dc 28                    fsubr   qword ptr [eax]
  01B060  dd 40 10                 fld     qword ptr [eax+10h]
  01B063  dc 0d 60 09 04 00        fmul    dbl_40960
  01B069  de c1                    faddp   st(1), st
  01B06B  dd 5a 10                 fstp    qword ptr [edx+10h]
  01B06E  c3                       retn
  01B06F  90                       nop

CMAP_BuildYIQPalette_:  ; 1B070
  01B070  56                       push    esi
  01B071  57                       push    edi
  01B072  83 ec 20                 sub     esp, 20h
  01B075  89 c7                    mov     edi, eax
  01B077  89 d6                    mov     esi, edx
  01B079  88 4c 24 1c              mov     [esp+28h+var_C], cl
  01B07D  31 c0                    xor     eax, eax
  01B07F  88 c8                    mov     al, cl
  01B081  31 c9                    xor     ecx, ecx
  01B083  88 d9                    mov     cl, bl
  01B085  29 c8                    sub     eax, ecx
  01B087  8d 58 01                 lea     ebx, [eax+1]
  01B08A  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  01B091  29 d8                    sub     eax, ebx
  01B093  c1 e0 03                 shl     eax, 3
  01B096  e8 b9 0e 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01B09B  89 07                    mov     [edi], eax
  01B09D  8d 04 8d 00 00 00 00     lea     eax, ds:0[ecx*4]
  01B0A4  29 c8                    sub     eax, ecx
  01B0A6  8b 1f                    mov     ebx, [edi]
  01B0A8  8d 34 02                 lea     esi, [edx+eax]
  01B0AB  31 c0                    xor     eax, eax
  01B0AD  8a 44 24 1c              mov     al, [esp+28h+var_C]
  01B0B1  39 c1                    cmp     ecx, eax
  01B0B3  7c 06                    jl      short loc_1B0BB
  01B0B5  83 c4 20                 add     esp, 20h
  01B0B8  5f                       pop     edi
  01B0B9  5e                       pop     esi
  01B0BA  c3                       retn
  01B0BB  31 c0                    xor     eax, eax
  01B0BD  8a 06                    mov     al, [esi]
  01B0BF  89 44 24 18              mov     [esp+28h+var_10], eax
  01B0C3  dd 05 68 09 04 00        fld     dbl_40968
  01B0C9  df 44 24 18              fild    word ptr [esp+28h+var_10]
  01B0CD  d8 c9                    fmul    st, st(1)
  01B0CF  31 c0                    xor     eax, eax
  01B0D1  dd 1c 24                 fstp    [esp+28h+var_28]
  01B0D4  8a 46 01                 mov     al, [esi+1]
  01B0D7  89 44 24 18              mov     [esp+28h+var_10], eax
  01B0DB  df 44 24 18              fild    word ptr [esp+28h+var_10]
  01B0DF  d8 c9                    fmul    st, st(1)
  01B0E1  31 c0                    xor     eax, eax
  01B0E3  dd 5c 24 08              fstp    [esp+28h+var_20]
  01B0E7  8a 46 02                 mov     al, [esi+2]
  01B0EA  89 44 24 18              mov     [esp+28h+var_10], eax
  01B0EE  df 44 24 18              fild    word ptr [esp+28h+var_10]
  01B0F2  de c9                    fmulp   st(1), st
  01B0F4  89 da                    mov     edx, ebx
  01B0F6  41                       inc     ecx
  01B0F7  83 c6 03                 add     esi, 3
  01B0FA  83 c3 18                 add     ebx, 18h
  01B0FD  89 e0                    mov     eax, esp
  01B0FF  dd 5c 24 10              fstp    [esp+28h+var_18]
  01B103  e8 b8 fe ff ff           call    RGB_TO_YIQ_; P:\LIBMACT\clrmap.c
  01B108  31 c0                    xor     eax, eax
  01B10A  8a 44 24 1c              mov     al, [esp+28h+var_C]
  01B10E  39 c1                    cmp     ecx, eax
  01B110  7c a9                    jl      short loc_1B0BB
  01B112  83 c4 20                 add     esp, 20h
  01B115  5f                       pop     edi
  01B116  5e                       pop     esi
  01B117  c3                       retn

CMAP_GetBestColor_:  ; 1B118
  01B118  56                       push    esi
  01B119  57                       push    edi
  01B11A  55                       push    ebp
  01B11B  83 ec 44                 sub     esp, 44h
  01B11E  89 c6                    mov     esi, eax
  01B120  89 d5                    mov     ebp, edx
  01B122  89 cf                    mov     edi, ecx
  01B124  89 d8                    mov     eax, ebx
  01B126  b9 18 d0 07 41           mov     ecx, 4107D018h
  01B12B  8d 14 9d 00 00 00 00     lea     edx, ds:0[ebx*4]
  01B132  89 4c 24 3c              mov     dword ptr [esp+50h+var_18+4], ecx
  01B136  29 da                    sub     edx, ebx
  01B138  89 c1                    mov     ecx, eax
  01B13A  31 db                    xor     ebx, ebx
  01B13C  01 ea                    add     edx, ebp
  01B13E  89 5c 24 38              mov     dword ptr [esp+50h+var_18], ebx
  01B142  89 c3                    mov     ebx, eax
  01B144  39 f8                    cmp     eax, edi
  01B146  0f 8f 8d 00 00 00        jg      loc_1B1D9
  01B14C  31 c0                    xor     eax, eax
  01B14E  8a 02                    mov     al, [edx]
  01B150  89 44 24 40              mov     [esp+50h+var_10], eax
  01B154  df 44 24 40              fild    word ptr [esp+50h+var_10]
  01B158  31 c0                    xor     eax, eax
  01B15A  dd 05 70 09 04 00        fld     dbl_40970
  01B160  d9 c9                    fxch    st(1)
  01B162  d8 c9                    fmul    st, st(1)
  01B164  8a 42 01                 mov     al, [edx+1]
  01B167  89 44 24 40              mov     [esp+50h+var_10], eax
  01B16B  dd 1c 24                 fstp    [esp+50h+var_50]
  01B16E  df 44 24 40              fild    word ptr [esp+50h+var_10]
  01B172  31 c0                    xor     eax, eax
  01B174  d8 c9                    fmul    st, st(1)
  01B176  8a 42 02                 mov     al, [edx+2]
  01B179  89 44 24 40              mov     [esp+50h+var_10], eax
  01B17D  dd 5c 24 08              fstp    [esp+50h+var_48]
  01B181  df 44 24 40              fild    word ptr [esp+50h+var_10]
  01B185  de c9                    fmulp   st(1), st
  01B187  dd 5c 24 10              fstp    [esp+50h+var_40]
  01B18B  dd 06                    fld     qword ptr [esi]
  01B18D  dc 24 24                 fsub    [esp+50h+var_50]
  01B190  dd 46 08                 fld     qword ptr [esi+8]
  01B193  dc 64 24 08              fsub    [esp+50h+var_48]
  01B197  dd 46 10                 fld     qword ptr [esi+10h]
  01B19A  dc 64 24 10              fsub    [esp+50h+var_40]
  01B19E  d9 c2                    fld     st(2)
  01B1A0  de cb                    fmulp   st(3), st
  01B1A2  d9 c1                    fld     st(1)
  01B1A4  de ca                    fmulp   st(2), st
  01B1A6  d9 c9                    fxch    st(1)
  01B1A8  de c2                    faddp   st(2), st
  01B1AA  dc c8                    fmul    st, st
  01B1AC  de c1                    faddp   st(1), st
  01B1AE  dd 54 24 30              fst     [esp+50h+var_20]
  01B1B2  dc 5c 24 38              fcomp   [esp+50h+var_18]
  01B1B6  df e0                    fnstsw  ax
  01B1B8  9e                       sahf
  01B1B9  73 12                    jnb     short loc_1B1CD
  01B1BB  8b 44 24 30              mov     eax, dword ptr [esp+50h+var_20]
  01B1BF  89 44 24 38              mov     dword ptr [esp+50h+var_18], eax
  01B1C3  8b 44 24 34              mov     eax, dword ptr [esp+50h+var_20+4]
  01B1C7  89 d9                    mov     ecx, ebx
  01B1C9  89 44 24 3c              mov     dword ptr [esp+50h+var_18+4], eax
  01B1CD  43                       inc     ebx
  01B1CE  83 c2 03                 add     edx, 3
  01B1D1  39 fb                    cmp     ebx, edi
  01B1D3  0f 8e 73 ff ff ff        jle     loc_1B14C
  01B1D9  88 c8                    mov     al, cl
  01B1DB  83 c4 44                 add     esp, 44h
  01B1DE  5d                       pop     ebp
  01B1DF  5f                       pop     edi
  01B1E0  5e                       pop     esi
  01B1E1  c3                       retn
  01B1E2  8b c0                    mov     eax, eax

CMAP_GetBestYIQColor_:  ; 1B1E4
  01B1E4  56                       push    esi
  01B1E5  57                       push    edi
  01B1E6  83 ec 28                 sub     esp, 28h
  01B1E9  89 c6                    mov     esi, eax
  01B1EB  89 cf                    mov     edi, ecx
  01B1ED  89 d8                    mov     eax, ebx
  01B1EF  31 db                    xor     ebx, ebx
  01B1F1  b9 18 d0 07 41           mov     ecx, 4107D018h
  01B1F6  89 5c 24 18              mov     dword ptr [esp+30h+var_18], ebx
  01B1FA  89 4c 24 1c              mov     dword ptr [esp+30h+var_18+4], ecx
  01B1FE  89 c1                    mov     ecx, eax
  01B200  89 c3                    mov     ebx, eax
  01B202  39 f8                    cmp     eax, edi
  01B204  7f 47                    jg      short loc_1B24D
  01B206  dd 06                    fld     qword ptr [esi]
  01B208  dc 22                    fsub    qword ptr [edx]
  01B20A  dd 46 08                 fld     qword ptr [esi+8]
  01B20D  dc 62 08                 fsub    qword ptr [edx+8]
  01B210  dd 46 10                 fld     qword ptr [esi+10h]
  01B213  dc 62 10                 fsub    qword ptr [edx+10h]
  01B216  d9 c2                    fld     st(2)
  01B218  de cb                    fmulp   st(3), st
  01B21A  d9 c1                    fld     st(1)
  01B21C  de ca                    fmulp   st(2), st
  01B21E  d9 c9                    fxch    st(1)
  01B220  de c2                    faddp   st(2), st
  01B222  dc c8                    fmul    st, st
  01B224  de c1                    faddp   st(1), st
  01B226  dd 54 24 20              fst     [esp+30h+var_10]
  01B22A  dc 5c 24 18              fcomp   [esp+30h+var_18]
  01B22E  df e0                    fnstsw  ax
  01B230  9e                       sahf
  01B231  73 12                    jnb     short loc_1B245
  01B233  8b 44 24 20              mov     eax, dword ptr [esp+30h+var_10]
  01B237  89 44 24 18              mov     dword ptr [esp+30h+var_18], eax
  01B23B  8b 44 24 24              mov     eax, dword ptr [esp+30h+var_10+4]
  01B23F  89 d9                    mov     ecx, ebx
  01B241  89 44 24 1c              mov     dword ptr [esp+30h+var_18+4], eax
  01B245  43                       inc     ebx
  01B246  83 c2 18                 add     edx, 18h
  01B249  39 fb                    cmp     ebx, edi
  01B24B  7e b9                    jle     short loc_1B206
  01B24D  88 c8                    mov     al, cl
  01B24F  83 c4 28                 add     esp, 28h
  01B252  5f                       pop     edi
  01B253  5e                       pop     esi
  01B254  c3                       retn
  01B255  8d 40 00                 lea     eax, [eax+0]

CMAP_BestColor_:  ; 1B258
  01B258  53                       push    ebx
  01B259  51                       push    ecx
  01B25A  52                       push    edx
  01B25B  83 ec 18                 sub     esp, 18h
  01B25E  8b 44 24 28              mov     eax, dword ptr [esp+24h+arg_0]
  01B262  89 04 24                 mov     [esp+24h+var_24], eax
  01B265  8b 44 24 2c              mov     eax, dword ptr [esp+24h+arg_0+4]
  01B269  89 44 24 04              mov     [esp+24h+var_20], eax
  01B26D  8b 44 24 30              mov     eax, [esp+24h+arg_8]
  01B271  89 44 24 08              mov     [esp+24h+var_1C], eax
  01B275  8b 44 24 34              mov     eax, [esp+24h+arg_C]
  01B279  8b 4c 24 48              mov     ecx, [esp+24h+arg_20]
  01B27D  89 44 24 0c              mov     [esp+24h+var_18], eax
  01B281  8b 44 24 38              mov     eax, [esp+24h+arg_10]
  01B285  8b 5c 24 44              mov     ebx, [esp+24h+arg_1C]
  01B289  89 44 24 10              mov     [esp+24h+var_14], eax
  01B28D  8b 44 24 3c              mov     eax, [esp+24h+arg_14]
  01B291  8b 54 24 40              mov     edx, [esp+24h+arg_18]
  01B295  89 44 24 14              mov     [esp+24h+var_10], eax
  01B299  89 e0                    mov     eax, esp
  01B29B  e8 78 fe ff ff           call    CMAP_GetBestColor_; P:\LIBMACT\clrmap.c
  01B2A0  83 c4 18                 add     esp, 18h
  01B2A3  5a                       pop     edx
  01B2A4  59                       pop     ecx
  01B2A5  5b                       pop     ebx
  01B2A6  c2 24 00                 retn    24h ; '$'
  01B2A9  8d 40 00                 lea     eax, [eax+0]

CMAP_CalculateColorMap_:  ; 1B2AC
  01B2AC  56                       push    esi
  01B2AD  57                       push    edi
  01B2AE  55                       push    ebp
  01B2AF  83 ec 58                 sub     esp, 58h
  01B2B2  89 c5                    mov     ebp, eax
  01B2B4  89 54 24 44              mov     [esp+64h+var_20], edx
  01B2B8  88 5c 24 54              mov     [esp+64h+var_10], bl
  01B2BC  89 4c 24 48              mov     [esp+64h+var_1C], ecx
  01B2C0  83 7c 24 7c 01           cmp     [esp+64h+arg_14], 1
  01B2C5  75 13                    jnz     short loc_1B2DA
  01B2C7  31 c0                    xor     eax, eax
  01B2C9  be ff ff ff ff           mov     esi, 0FFFFFFFFh
  01B2CE  88 d8                    mov     al, bl
  01B2D0  89 74 24 3c              mov     [esp+64h+var_28], esi
  01B2D4  89 44 24 4c              mov     [esp+64h+var_18], eax
  01B2D8  eb 0d                    jmp     short loc_1B2E7
  01B2DA  bb 01 00 00 00           mov     ebx, 1
  01B2DF  89 5c 24 4c              mov     [esp+64h+var_18], ebx
  01B2E3  89 5c 24 3c              mov     [esp+64h+var_28], ebx
  01B2E7  31 ff                    xor     edi, edi
  01B2E9  89 7c 24 40              mov     [esp+64h+var_24], edi
  01B2ED  e9 2c 01 00 00           jmp     loc_1B41E
  01B2F2  0f b6 7c 24 6c           movzx   edi, [esp+64h+arg_4]
  01B2F7  8b 5c 24 44              mov     ebx, [esp+64h+var_20]
  01B2FB  8d 34 7f                 lea     esi, [edi+edi*2]
  01B2FE  01 de                    add     esi, ebx
  01B300  e9 f4 00 00 00           jmp     loc_1B3F9
  01B305  31 c0                    xor     eax, eax
  01B307  8a 06                    mov     al, [esi]
  01B309  89 44 24 50              mov     [esp+64h+var_14], eax
  01B30D  dd 05 78 09 04 00        fld     dbl_40978
  01B313  df 44 24 50              fild    word ptr [esp+64h+var_14]
  01B317  d8 c9                    fmul    st, st(1)
  01B319  31 c0                    xor     eax, eax
  01B31B  dd 1c 24                 fstp    [esp+64h+var_64]
  01B31E  8a 46 01                 mov     al, [esi+1]
  01B321  89 44 24 50              mov     [esp+64h+var_14], eax
  01B325  df 44 24 50              fild    word ptr [esp+64h+var_14]
  01B329  d8 c9                    fmul    st, st(1)
  01B32B  31 c0                    xor     eax, eax
  01B32D  dd 5c 24 08              fstp    [esp+64h+var_5C]
  01B331  8a 46 02                 mov     al, [esi+2]
  01B334  89 44 24 50              mov     [esp+64h+var_14], eax
  01B338  df 44 24 50              fild    word ptr [esp+64h+var_14]
  01B33C  de c9                    fmulp   st(1), st
  01B33E  8b 44 24 48              mov     eax, [esp+64h+var_1C]
  01B342  dd 5c 24 10              fstp    [esp+64h+var_54]
  01B346  dd 00                    fld     qword ptr [eax]
  01B348  31 c0                    xor     eax, eax
  01B34A  8a 44 24 68              mov     al, [esp+64h+arg_0]
  01B34E  dc 24 24                 fsub    [esp+64h+var_64]
  01B351  89 44 24 50              mov     [esp+64h+var_14], eax
  01B355  df 44 24 50              fild    word ptr [esp+64h+var_14]
  01B359  d9 c1                    fld     st(1)
  01B35B  d8 c9                    fmul    st, st(1)
  01B35D  dd 05 80 09 04 00        fld     dbl_40980
  01B363  d9 c9                    fxch    st(1)
  01B365  d8 c9                    fmul    st, st(1)
  01B367  8b 44 24 48              mov     eax, [esp+64h+var_1C]
  01B36B  dd db                    fstp    st(3)
  01B36D  dd 40 08                 fld     qword ptr [eax+8]
  01B370  dc 64 24 08              fsub    [esp+64h+var_5C]
  01B374  d9 c0                    fld     st
  01B376  d8 cb                    fmul    st, st(3)
  01B378  d8 ca                    fmul    st, st(2)
  01B37A  dd d9                    fstp    st(1)
  01B37C  dd 40 10                 fld     qword ptr [eax+10h]
  01B37F  dc 64 24 10              fsub    [esp+64h+var_54]
  01B383  31 c0                    xor     eax, eax
  01B385  dc cb                    fmul    st(3), st
  01B387  8a 44 24 54              mov     al, [esp+64h+var_10]
  01B38B  8b 54 24 4c              mov     edx, [esp+64h+var_18]
  01B38F  89 c3                    mov     ebx, eax
  01B391  d9 cb                    fxch    st(3)
  01B393  de ca                    fmulp   st(2), st
  01B395  29 d3                    sub     ebx, edx
  01B397  48                       dec     eax
  01B398  89 5c 24 38              mov     [esp+64h+var_2C], ebx
  01B39C  d9 c9                    fxch    st(1)
  01B39E  dd da                    fstp    st(2)
  01B3A0  db 44 24 38              fild    [esp+64h+var_2C]
  01B3A4  d9 cb                    fxch    st(3)
  01B3A6  d8 cb                    fmul    st, st(3)
  01B3A8  89 44 24 38              mov     [esp+64h+var_2C], eax
  01B3AC  db 44 24 38              fild    [esp+64h+var_2C]
  01B3B0  d9 e8                    fld1
  01B3B2  de f1                    fdivrp  st(1), st
  01B3B4  d9 c9                    fxch    st(1)
  01B3B6  d8 c9                    fmul    st, st(1)
  01B3B8  dc 04 24                 fadd    [esp+64h+var_64]
  01B3BB  dd 1c 24                 fstp    [esp+64h+var_64]
  01B3BE  d9 c9                    fxch    st(1)
  01B3C0  d8 cb                    fmul    st, st(3)
  01B3C2  d8 c9                    fmul    st, st(1)
  01B3C4  dc 44 24 08              fadd    [esp+64h+var_5C]
  01B3C8  dd 5c 24 08              fstp    [esp+64h+var_5C]
  01B3CC  d9 c9                    fxch    st(1)
  01B3CE  de ca                    fmulp   st(2), st
  01B3D0  de c9                    fmulp   st(1), st
  01B3D2  47                       inc     edi
  01B3D3  83 c6 03                 add     esi, 3
  01B3D6  31 c9                    xor     ecx, ecx
  01B3D8  45                       inc     ebp
  01B3D9  8a 4c 24 78              mov     cl, [esp+64h+arg_10]
  01B3DD  8b 54 24 44              mov     edx, [esp+64h+var_20]
  01B3E1  89 e0                    mov     eax, esp
  01B3E3  31 db                    xor     ebx, ebx
  01B3E5  dc 44 24 10              fadd    [esp+64h+var_54]
  01B3E9  8a 5c 24 74              mov     bl, [esp+64h+arg_C]
  01B3ED  dd 5c 24 10              fstp    [esp+64h+var_54]
  01B3F1  e8 22 fd ff ff           call    CMAP_GetBestColor_; P:\LIBMACT\clrmap.c
  01B3F6  88 45 ff                 mov     [ebp-1], al
  01B3F9  31 c0                    xor     eax, eax
  01B3FB  8a 44 24 70              mov     al, [esp+64h+arg_8]
  01B3FF  39 c7                    cmp     edi, eax
  01B401  0f 8e fe fe ff ff        jle     loc_1B305
  01B407  8b 44 24 3c              mov     eax, [esp+64h+var_28]
  01B40B  8b 4c 24 4c              mov     ecx, [esp+64h+var_18]
  01B40F  8b 74 24 40              mov     esi, [esp+64h+var_24]
  01B413  01 c1                    add     ecx, eax
  01B415  46                       inc     esi
  01B416  89 4c 24 4c              mov     [esp+64h+var_18], ecx
  01B41A  89 74 24 40              mov     [esp+64h+var_24], esi
  01B41E  31 c0                    xor     eax, eax
  01B420  8b 54 24 40              mov     edx, [esp+64h+var_24]
  01B424  8a 44 24 54              mov     al, [esp+64h+var_10]
  01B428  39 d0                    cmp     eax, edx
  01B42A  0f 8f c2 fe ff ff        jg      loc_1B2F2
  01B430  83 c4 58                 add     esp, 58h
  01B433  5d                       pop     ebp
  01B434  5f                       pop     edi
  01B435  5e                       pop     esi
  01B436  c2 18 00                 retn    18h
  01B439  8d 40 00                 lea     eax, [eax+0]

CMAP_BuildColorMap_:  ; 1B43C
  01B43C  56                       push    esi
  01B43D  57                       push    edi
  01B43E  55                       push    ebp
  01B43F  83 ec 18                 sub     esp, 18h
  01B442  8b 6c 24 48              mov     ebp, [esp+24h+arg_20]
  01B446  89 c7                    mov     edi, eax
  01B448  89 d6                    mov     esi, edx
  01B44A  88 5c 24 10              mov     [esp+24h+var_14], bl
  01B44E  88 4c 24 14              mov     [esp+24h+var_10], cl
  01B452  31 d2                    xor     edx, edx
  01B454  31 db                    xor     ebx, ebx
  01B456  8a 54 24 3c              mov     dl, [esp+24h+arg_14]
  01B45A  8a 5c 24 38              mov     bl, [esp+24h+arg_10]
  01B45E  89 d0                    mov     eax, edx
  01B460  31 c9                    xor     ecx, ecx
  01B462  29 d8                    sub     eax, ebx
  01B464  8a 4c 24 10              mov     cl, [esp+24h+var_14]
  01B468  40                       inc     eax
  01B469  0f af c1                 imul    eax, ecx
  01B46C  e8 e3 0a 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01B471  89 07                    mov     [edi], eax
  01B473  83 fd 01                 cmp     ebp, 1
  01B476  0f 85 9f 00 00 00        jnz     loc_1B51B
  01B47C  85 ed                    test    ebp, ebp
  01B47E  0f 94 c0                 setz    al
  01B481  25 ff 00 00 00           and     eax, 0FFh
  01B486  50                       push    eax
  01B487  31 c0                    xor     eax, eax
  01B489  8a 44 24 48              mov     al, [esp+28h+arg_1C]
  01B48D  89 44 24 04              mov     [esp+28h+var_24], eax
  01B491  50                       push    eax
  01B492  31 c0                    xor     eax, eax
  01B494  8a 44 24 48              mov     al, [esp+2Ch+arg_18]
  01B498  89 44 24 0c              mov     [esp+2Ch+var_20], eax
  01B49C  50                       push    eax
  01B49D  31 c0                    xor     eax, eax
  01B49F  88 d0                    mov     al, dl
  01B4A1  89 44 24 14              mov     [esp+30h+var_1C], eax
  01B4A5  50                       push    eax
  01B4A6  31 c0                    xor     eax, eax
  01B4A8  88 d8                    mov     al, bl
  01B4AA  89 44 24 1c              mov     [esp+34h+var_18], eax
  01B4AE  50                       push    eax
  01B4AF  31 c0                    xor     eax, eax
  01B4B1  8a 44 24 40              mov     al, [esp+38h+arg_4]
  01B4B5  89 f2                    mov     edx, esi
  01B4B7  50                       push    eax
  01B4B8  88 c8                    mov     al, cl
  01B4BA  8a 4c 24 2c              mov     cl, [esp+3Ch+var_10]
  01B4BE  31 db                    xor     ebx, ebx
  01B4C0  28 c8                    sub     al, cl
  01B4C2  8b 4c 24 4c              mov     ecx, [esp+3Ch+arg_C]
  01B4C6  88 c3                    mov     bl, al
  01B4C8  8b 07                    mov     eax, [edi]
  01B4CA  e8 dd fd ff ff           call    CMAP_CalculateColorMap_; P:\LIBMACT\clrmap.c
  01B4CF  55                       push    ebp
  01B4D0  8b 6c 24 04              mov     ebp, [esp+28h+var_24]
  01B4D4  55                       push    ebp
  01B4D5  8b 44 24 0c              mov     eax, [esp+2Ch+var_20]
  01B4D9  50                       push    eax
  01B4DA  8b 54 24 14              mov     edx, [esp+30h+var_1C]
  01B4DE  8b 5c 24 18              mov     ebx, [esp+30h+var_18]
  01B4E2  52                       push    edx
  01B4E3  8b 4c 24 1c              mov     ecx, [esp+34h+var_18]
  01B4E7  31 c0                    xor     eax, eax
  01B4E9  53                       push    ebx
  01B4EA  8a 44 24 3c              mov     al, [esp+38h+arg_0]
  01B4EE  29 ca                    sub     edx, ecx
  01B4F0  50                       push    eax
  01B4F1  31 db                    xor     ebx, ebx
  01B4F3  31 c0                    xor     eax, eax
  01B4F5  8a 5c 24 2c              mov     bl, [esp+3Ch+var_10]
  01B4F9  8a 44 24 28              mov     al, [esp+3Ch+var_14]
  01B4FD  42                       inc     edx
  01B4FE  29 d8                    sub     eax, ebx
  01B500  0f af c2                 imul    eax, edx
  01B503  8b 17                    mov     edx, [edi]
  01B505  8b 4c 24 48              mov     ecx, [esp+3Ch+arg_8]
  01B509  01 d0                    add     eax, edx
  01B50B  89 f2                    mov     edx, esi
  01B50D  e8 9a fd ff ff           call    CMAP_CalculateColorMap_; P:\LIBMACT\clrmap.c
  01B512  83 c4 18                 add     esp, 18h
  01B515  5d                       pop     ebp
  01B516  5f                       pop     edi
  01B517  5e                       pop     esi
  01B518  c2 24 00                 retn    24h ; '$'
  01B51B  31 c0                    xor     eax, eax
  01B51D  55                       push    ebp
  01B51E  8a 44 24 48              mov     al, [esp+28h+arg_1C]
  01B522  50                       push    eax
  01B523  31 c0                    xor     eax, eax
  01B525  8a 44 24 48              mov     al, [esp+2Ch+arg_18]
  01B529  50                       push    eax
  01B52A  52                       push    edx
  01B52B  31 c0                    xor     eax, eax
  01B52D  8b 4c 24 40              mov     ecx, [esp+34h+arg_8]
  01B531  8a 44 24 38              mov     al, [esp+34h+arg_0]
  01B535  53                       push    ebx
  01B536  89 f2                    mov     edx, esi
  01B538  31 db                    xor     ebx, ebx
  01B53A  50                       push    eax
  01B53B  8a 5c 24 2c              mov     bl, [esp+3Ch+var_10]
  01B53F  8b 07                    mov     eax, [edi]
  01B541  e8 66 fd ff ff           call    CMAP_CalculateColorMap_; P:\LIBMACT\clrmap.c
  01B546  85 ed                    test    ebp, ebp
  01B548  0f 94 c0                 setz    al
  01B54B  25 ff 00 00 00           and     eax, 0FFh
  01B550  50                       push    eax
  01B551  31 c0                    xor     eax, eax
  01B553  8a 44 24 48              mov     al, [esp+28h+arg_1C]
  01B557  50                       push    eax
  01B558  31 c0                    xor     eax, eax
  01B55A  8a 44 24 48              mov     al, [esp+2Ch+arg_18]
  01B55E  31 d2                    xor     edx, edx
  01B560  50                       push    eax
  01B561  8a 54 24 48              mov     dl, [esp+30h+arg_14]
  01B565  31 c0                    xor     eax, eax
  01B567  52                       push    edx
  01B568  8a 44 24 48              mov     al, [esp+34h+arg_10]
  01B56C  31 db                    xor     ebx, ebx
  01B56E  50                       push    eax
  01B56F  8a 5c 24 40              mov     bl, [esp+38h+arg_4]
  01B573  53                       push    ebx
  01B574  8a 5c 24 28              mov     bl, [esp+3Ch+var_14]
  01B578  2a 5c 24 2c              sub     bl, [esp+3Ch+var_10]
  01B57C  29 c2                    sub     edx, eax
  01B57E  89 d0                    mov     eax, edx
  01B580  31 d2                    xor     edx, edx
  01B582  40                       inc     eax
  01B583  8a 54 24 2c              mov     dl, [esp+3Ch+var_10]
  01B587  0f af c2                 imul    eax, edx
  01B58A  8b 4c 24 4c              mov     ecx, [esp+3Ch+arg_C]
  01B58E  8b 17                    mov     edx, [edi]
  01B590  81 e3 ff 00 00 00        and     ebx, 0FFh
  01B596  01 d0                    add     eax, edx
  01B598  89 f2                    mov     edx, esi
  01B59A  e8 0d fd ff ff           call    CMAP_CalculateColorMap_; P:\LIBMACT\clrmap.c
  01B59F  83 c4 18                 add     esp, 18h
  01B5A2  5d                       pop     ebp
  01B5A3  5f                       pop     edi
  01B5A4  5e                       pop     esi
  01B5A5  c2 24 00                 retn    24h ; '$'

CMAP_BuildMonochromeMap_:  ; 1B5A8
  01B5A8  56                       push    esi
  01B5A9  57                       push    edi
  01B5AA  55                       push    ebp
  01B5AB  83 ec 68                 sub     esp, 68h
  01B5AE  89 44 24 54              mov     [esp+74h+var_20], eax
  01B5B2  89 d5                    mov     ebp, edx
  01B5B4  88 5c 24 64              mov     [esp+74h+var_10], bl
  01B5B8  88 4c 24 60              mov     [esp+74h+var_14], cl
  01B5BC  31 c0                    xor     eax, eax
  01B5BE  31 db                    xor     ebx, ebx
  01B5C0  8a 84 24 80 00 00 00     mov     al, [esp+74h+arg_8]
  01B5C7  8a 5c 24 7c              mov     bl, [esp+74h+arg_4]
  01B5CB  8b 4c 24 54              mov     ecx, [esp+74h+var_20]
  01B5CF  29 d8                    sub     eax, ebx
  01B5D1  89 df                    mov     edi, ebx
  01B5D3  40                       inc     eax
  01B5D4  8d 34 9d 00 00 00 00     lea     esi, ds:0[ebx*4]
  01B5DB  e8 74 09 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01B5E0  29 de                    sub     esi, ebx
  01B5E2  89 01                    mov     [ecx], eax
  01B5E4  01 d6                    add     esi, edx
  01B5E6  e9 0e 01 00 00           jmp     loc_1B6F9
  01B5EB  31 c0                    xor     eax, eax
  01B5ED  89 fb                    mov     ebx, edi
  01B5EF  8a 44 24 7c              mov     al, [esp+74h+arg_4]
  01B5F3  29 c3                    sub     ebx, eax
  01B5F5  89 d8                    mov     eax, ebx
  01B5F7  8b 5c 24 54              mov     ebx, [esp+74h+var_20]
  01B5FB  8b 1b                    mov     ebx, [ebx]
  01B5FD  01 c3                    add     ebx, eax
  01B5FF  31 c0                    xor     eax, eax
  01B601  8a 06                    mov     al, [esi]
  01B603  89 44 24 58              mov     [esp+74h+var_1C], eax
  01B607  31 c0                    xor     eax, eax
  01B609  8a 46 01                 mov     al, [esi+1]
  01B60C  df 44 24 58              fild    word ptr [esp+74h+var_1C]
  01B610  89 44 24 5c              mov     [esp+74h+var_18], eax
  01B614  31 c0                    xor     eax, eax
  01B616  dd 5c 24 20              fstp    [esp+74h+var_54]
  01B61A  8a 46 02                 mov     al, [esi+2]
  01B61D  df 44 24 5c              fild    word ptr [esp+74h+var_18]
  01B621  89 44 24 58              mov     [esp+74h+var_1C], eax
  01B625  dd 5c 24 18              fstp    [esp+74h+var_5C]
  01B629  df 44 24 58              fild    word ptr [esp+74h+var_1C]
  01B62D  dd 5c 24 48              fstp    [esp+74h+var_2C]
  01B631  dd 05 88 09 04 00        fld     dbl_40988
  01B637  dd 44 24 20              fld     [esp+74h+var_54]
  01B63B  d8 c9                    fmul    st, st(1)
  01B63D  dd 44 24 18              fld     [esp+74h+var_5C]
  01B641  d8 ca                    fmul    st, st(2)
  01B643  dd 44 24 48              fld     [esp+74h+var_2C]
  01B647  de cb                    fmulp   st(3), st
  01B649  31 c0                    xor     eax, eax
  01B64B  d9 c9                    fxch    st(1)
  01B64D  dc 0d 90 09 04 00        fmul    dbl_40990
  01B653  8a 44 24 64              mov     al, [esp+74h+var_10]
  01B657  d9 c9                    fxch    st(1)
  01B659  dc 0d 98 09 04 00        fmul    dbl_40998
  01B65F  89 44 24 58              mov     [esp+74h+var_1C], eax
  01B663  31 c0                    xor     eax, eax
  01B665  de c1                    faddp   st(1), st
  01B667  8a 44 24 60              mov     al, [esp+74h+var_14]
  01B66B  d9 c9                    fxch    st(1)
  01B66D  dc 0d a0 09 04 00        fmul    dbl_409A0
  01B673  89 44 24 5c              mov     [esp+74h+var_18], eax
  01B677  de c1                    faddp   st(1), st
  01B679  31 c0                    xor     eax, eax
  01B67B  df 44 24 58              fild    word ptr [esp+74h+var_1C]
  01B67F  d8 c9                    fmul    st, st(1)
  01B681  8a 44 24 78              mov     al, [esp+74h+arg_0]
  01B685  dd 5c 24 20              fstp    [esp+74h+var_54]
  01B689  df 44 24 5c              fild    word ptr [esp+74h+var_18]
  01B68D  d8 c9                    fmul    st, st(1)
  01B68F  89 44 24 5c              mov     [esp+74h+var_18], eax
  01B693  dd 5c 24 18              fstp    [esp+74h+var_5C]
  01B697  df 44 24 5c              fild    word ptr [esp+74h+var_18]
  01B69B  de c9                    fmulp   st(1), st
  01B69D  89 ea                    mov     edx, ebp
  01B69F  8b 44 24 20              mov     eax, dword ptr [esp+74h+var_54]
  01B6A3  31 c9                    xor     ecx, ecx
  01B6A5  89 04 24                 mov     dword ptr [esp+74h+var_74], eax
  01B6A8  8b 44 24 24              mov     eax, dword ptr [esp+74h+var_54+4]
  01B6AC  8a 8c 24 88 00 00 00     mov     cl, [esp+74h+arg_10]
  01B6B3  89 44 24 04              mov     dword ptr [esp+74h+var_74+4], eax
  01B6B7  8b 44 24 18              mov     eax, dword ptr [esp+74h+var_5C]
  01B6BB  89 5c 24 50              mov     [esp+74h+var_24], ebx
  01B6BF  89 44 24 08              mov     dword ptr [esp+74h+var_6C], eax
  01B6C3  8b 44 24 1c              mov     eax, dword ptr [esp+74h+var_5C+4]
  01B6C7  dd 5c 24 48              fstp    [esp+74h+var_2C]
  01B6CB  89 44 24 0c              mov     dword ptr [esp+74h+var_6C+4], eax
  01B6CF  8b 44 24 48              mov     eax, dword ptr [esp+74h+var_2C]
  01B6D3  31 db                    xor     ebx, ebx
  01B6D5  89 44 24 10              mov     dword ptr [esp+74h+var_64], eax
  01B6D9  8b 44 24 4c              mov     eax, dword ptr [esp+74h+var_2C+4]
  01B6DD  8a 9c 24 84 00 00 00     mov     bl, [esp+74h+arg_C]
  01B6E4  89 44 24 14              mov     dword ptr [esp+74h+var_64+4], eax
  01B6E8  89 e0                    mov     eax, esp
  01B6EA  e8 29 fa ff ff           call    CMAP_GetBestColor_; P:\LIBMACT\clrmap.c
  01B6EF  8b 5c 24 50              mov     ebx, [esp+74h+var_24]
  01B6F3  83 c6 03                 add     esi, 3
  01B6F6  47                       inc     edi
  01B6F7  88 03                    mov     [ebx], al
  01B6F9  31 c0                    xor     eax, eax
  01B6FB  8a 84 24 80 00 00 00     mov     al, [esp+74h+arg_8]
  01B702  39 c7                    cmp     edi, eax
  01B704  0f 8e e1 fe ff ff        jle     loc_1B5EB
  01B70A  83 c4 68                 add     esp, 68h
  01B70D  5d                       pop     ebp
  01B70E  5f                       pop     edi
  01B70F  5e                       pop     esi
  01B710  c2 14 00                 retn    14h
  01B713  90                       nop

CMAP_GetIntensity_:  ; 1B714
  01B714  56                       push    esi
  01B715  57                       push    edi
  01B716  83 ec 54                 sub     esp, 54h
  01B719  88 54 24 50              mov     [esp+5Ch+var_C], dl
  01B71D  31 d2                    xor     edx, edx
  01B71F  88 c2                    mov     dl, al
  01B721  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01B728  29 d0                    sub     eax, edx
  01B72A  8d 14 03                 lea     edx, [ebx+eax]
  01B72D  31 c0                    xor     eax, eax
  01B72F  8a 02                    mov     al, [edx]
  01B731  89 44 24 34              mov     [esp+5Ch+var_28], eax
  01B735  31 c0                    xor     eax, eax
  01B737  8a 42 01                 mov     al, [edx+1]
  01B73A  89 44 24 30              mov     [esp+5Ch+var_2C], eax
  01B73E  31 c0                    xor     eax, eax
  01B740  8a 42 02                 mov     al, [edx+2]
  01B743  31 d2                    xor     edx, edx
  01B745  8a 54 24 50              mov     dl, [esp+5Ch+var_C]
  01B749  89 44 24 44              mov     [esp+5Ch+var_18], eax
  01B74D  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01B754  29 d0                    sub     eax, edx
  01B756  8d 14 03                 lea     edx, [ebx+eax]
  01B759  31 c0                    xor     eax, eax
  01B75B  8a 02                    mov     al, [edx]
  01B75D  89 44 24 38              mov     [esp+5Ch+var_24], eax
  01B761  31 c0                    xor     eax, eax
  01B763  be 18 d0 07 41           mov     esi, 4107D018h
  01B768  8a 42 01                 mov     al, [edx+1]
  01B76B  89 74 24 2c              mov     dword ptr [esp+5Ch+var_34+4], esi
  01B76F  89 44 24 40              mov     [esp+5Ch+var_1C], eax
  01B773  31 c0                    xor     eax, eax
  01B775  31 db                    xor     ebx, ebx
  01B777  8a 42 02                 mov     al, [edx+2]
  01B77A  89 5c 24 28              mov     dword ptr [esp+5Ch+var_34], ebx
  01B77E  89 44 24 48              mov     [esp+5Ch+var_14], eax
  01B782  31 d2                    xor     edx, edx
  01B784  85 c9                    test    ecx, ecx
  01B786  0f 8e 7e 00 00 00        jle     loc_1B80A
  01B78C  8d 41 ff                 lea     eax, [ecx-1]
  01B78F  89 44 24 3c              mov     [esp+5Ch+var_20], eax
  01B793  89 4c 24 4c              mov     [esp+5Ch+var_10], ecx
  01B797  db 44 24 4c              fild    [esp+5Ch+var_10]
  01B79B  db 44 24 34              fild    [esp+5Ch+var_28]
  01B79F  d8 c9                    fmul    st, st(1)
  01B7A1  db 44 24 3c              fild    [esp+5Ch+var_20]
  01B7A5  d9 e8                    fld1
  01B7A7  de f1                    fdivrp  st(1), st
  01B7A9  d9 c9                    fxch    st(1)
  01B7AB  d8 c9                    fmul    st, st(1)
  01B7AD  db 44 24 30              fild    [esp+5Ch+var_2C]
  01B7B1  d8 cb                    fmul    st, st(3)
  01B7B3  d8 ca                    fmul    st, st(2)
  01B7B5  db 44 24 44              fild    [esp+5Ch+var_18]
  01B7B9  de cc                    fmulp   st(4), st
  01B7BB  d9 cb                    fxch    st(3)
  01B7BD  de ca                    fmulp   st(2), st
  01B7BF  db 44 24 38              fild    [esp+5Ch+var_24]
  01B7C3  de e1                    fsubrp  st(1), st
  01B7C5  d8 c8                    fmul    st, st
  01B7C7  db 44 24 40              fild    [esp+5Ch+var_1C]
  01B7CB  de e3                    fsubrp  st(3), st
  01B7CD  d9 ca                    fxch    st(2)
  01B7CF  d8 c8                    fmul    st, st
  01B7D1  de c2                    faddp   st(2), st
  01B7D3  db 44 24 48              fild    [esp+5Ch+var_14]
  01B7D7  de e1                    fsubrp  st(1), st
  01B7D9  d8 c8                    fmul    st, st
  01B7DB  de c1                    faddp   st(1), st
  01B7DD  dd 54 24 20              fst     [esp+5Ch+var_3C]
  01B7E1  dc 5c 24 28              fcomp   [esp+5Ch+var_34]
  01B7E5  df e0                    fnstsw  ax
  01B7E7  9e                       sahf
  01B7E8  73 12                    jnb     short loc_1B7FC
  01B7EA  8b 44 24 20              mov     eax, dword ptr [esp+5Ch+var_3C]
  01B7EE  89 44 24 28              mov     dword ptr [esp+5Ch+var_34], eax
  01B7F2  8b 44 24 24              mov     eax, dword ptr [esp+5Ch+var_3C+4]
  01B7F6  89 d3                    mov     ebx, edx
  01B7F8  89 44 24 2c              mov     dword ptr [esp+5Ch+var_34+4], eax
  01B7FC  8b 7c 24 4c              mov     edi, [esp+5Ch+var_10]
  01B800  4f                       dec     edi
  01B801  42                       inc     edx
  01B802  89 7c 24 4c              mov     [esp+5Ch+var_10], edi
  01B806  39 ca                    cmp     edx, ecx
  01B808  7c 8d                    jl      short loc_1B797
  01B80A  88 d8                    mov     al, bl
  01B80C  83 c4 54                 add     esp, 54h
  01B80F  5f                       pop     edi
  01B810  5e                       pop     esi
  01B811  c3                       retn
  01B812  8b c0                    mov     eax, eax

CMAP_FindEGAColors_:  ; 1B814
  01B814  53                       push    ebx
  01B815  51                       push    ecx
  01B816  52                       push    edx
  01B817  83 ec 04                 sub     esp, 4
  01B81A  89 c1                    mov     ecx, eax
  01B81C  31 db                    xor     ebx, ebx
  01B81E  31 d2                    xor     edx, edx
  01B820  31 c0                    xor     eax, eax
  01B822  68 ff 00 00 00           push    0FFh
  01B827  8a 82 f6 26 04 00        mov     al, byte_426F6[edx]
  01B82D  6a 00                    push    0
  01B82F  89 44 24 08              mov     [esp+18h+var_10], eax
  01B833  51                       push    ecx
  01B834  df 44 24 0c              fild    word ptr [esp+1Ch+var_10]
  01B838  dc 0d a8 09 04 00        fmul    dbl_409A8
  01B83E  83 ec 08                 sub     esp, 8
  01B841  31 c0                    xor     eax, eax
  01B843  dd 1c 24                 fstp    [esp+24h+var_24]
  01B846  8a 82 f5 26 04 00        mov     al, byte_426F5[edx]
  01B84C  89 44 24 14              mov     [esp+24h+var_10], eax
  01B850  df 44 24 14              fild    word ptr [esp+24h+var_10]
  01B854  dc 0d a8 09 04 00        fmul    dbl_409A8
  01B85A  83 ec 08                 sub     esp, 8
  01B85D  31 c0                    xor     eax, eax
  01B85F  dd 1c 24                 fstp    [esp+2Ch+var_2C]
  01B862  8a 82 f4 26 04 00        mov     al, _egargb[edx]; P:\LIBMACT\clrmap.c
  01B868  89 44 24 1c              mov     [esp+2Ch+var_10], eax
  01B86C  df 44 24 1c              fild    word ptr [esp+2Ch+var_10]
  01B870  dc 0d a8 09 04 00        fmul    dbl_409A8
  01B876  83 ec 08                 sub     esp, 8
  01B879  43                       inc     ebx
  01B87A  dd 1c 24                 fstp    [esp+34h+var_34]
  01B87D  83 c2 03                 add     edx, 3
  01B880  e8 d3 f9 ff ff           call    CMAP_BestColor_; P:\LIBMACT\clrmap.c
  01B885  88 83 bf 44 0d 00        mov     byte_D44BF[ebx], al
  01B88B  83 fb 10                 cmp     ebx, 10h
  01B88E  7c 90                    jl      short loc_1B820
  01B890  83 c4 04                 add     esp, 4
  01B893  5a                       pop     edx
  01B894  59                       pop     ecx
  01B895  5b                       pop     ebx
  01B896  c3                       retn
