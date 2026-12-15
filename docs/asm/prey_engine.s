
ENGINE_Init_:  ; 10010
  010010  53                       push    ebx
  010011  51                       push    ecx
  010012  52                       push    edx
  010013  56                       push    esi
  010014  57                       push    edi
  010015  55                       push    ebp
  010016  89 c1                    mov     ecx, eax
  010018  e8 ff 61 00 00           call    SURFACE_Startup_; D:\SOURCE\PREY\surface.c
  01001D  68 ff 00 00 00           push    0FFh
  010022  6a 00                    push    0
  010024  8b 15 10 3d 0d 00        mov     edx, _Palette; D:\SOURCE\PREY\preymain.c
  01002A  52                       push    edx
  01002B  6a 00                    push    0
  01002D  6a 00                    push    0
  01002F  6a 00                    push    0
  010031  6a 00                    push    0
  010033  68 00 00 f0 3f           push    3FF00000h
  010038  6a 00                    push    0
  01003A  b3 0a                    mov     bl, 0Ah
  01003C  e8 17 b2 00 00           call    CMAP_BestColor_; P:\LIBMACT\clrmap.c
  010041  68 ff 00 00 00           push    0FFh
  010046  6a 00                    push    0
  010048  8b 35 10 3d 0d 00        mov     esi, _Palette; D:\SOURCE\PREY\preymain.c
  01004E  56                       push    esi
  01004F  6a 00                    push    0
  010051  6a 00                    push    0
  010053  68 99 99 e9 3f           push    3FE99999h
  010058  68 9a 99 99 99           push    9999999Ah
  01005D  68 33 33 d3 3f           push    3FD33333h
  010062  25 ff 00 00 00           and     eax, 0FFh
  010067  68 33 33 33 33           push    33333333h
  01006C  a3 90 24 0d 00           mov     _Red, eax; D:\SOURCE\PREY\engine.c
  010071  e8 e2 b1 00 00           call    CMAP_BestColor_; P:\LIBMACT\clrmap.c
  010076  68 ff 00 00 00           push    0FFh
  01007B  6a 00                    push    0
  01007D  8b 3d 10 3d 0d 00        mov     edi, _Palette; D:\SOURCE\PREY\preymain.c
  010083  57                       push    edi
  010084  68 00 00 f0 3f           push    3FF00000h
  010089  6a 00                    push    0
  01008B  6a 00                    push    0
  01008D  6a 00                    push    0
  01008F  6a 00                    push    0
  010091  25 ff 00 00 00           and     eax, 0FFh
  010096  6a 00                    push    0
  010098  a3 84 24 0d 00           mov     _Green, eax; D:\SOURCE\PREY\engine.c
  01009D  e8 b6 b1 00 00           call    CMAP_BestColor_; P:\LIBMACT\clrmap.c
  0100A2  68 ff 00 00 00           push    0FFh
  0100A7  6a 00                    push    0
  0100A9  8b 2d 10 3d 0d 00        mov     ebp, _Palette; D:\SOURCE\PREY\preymain.c
  0100AF  55                       push    ebp
  0100B0  68 00 00 f0 3f           push    3FF00000h
  0100B5  6a 00                    push    0
  0100B7  68 00 00 f0 3f           push    3FF00000h
  0100BC  6a 00                    push    0
  0100BE  68 00 00 f0 3f           push    3FF00000h
  0100C3  25 ff 00 00 00           and     eax, 0FFh
  0100C8  6a 00                    push    0
  0100CA  a3 98 24 0d 00           mov     _Blue, eax; D:\SOURCE\PREY\engine.c
  0100CF  e8 84 b1 00 00           call    CMAP_BestColor_; P:\LIBMACT\clrmap.c
  0100D4  25 ff 00 00 00           and     eax, 0FFh
  0100D9  ba 04 00 04 00           mov     edx, offset unk_40004
  0100DE  a3 8c 24 0d 00           mov     _White, eax; D:\SOURCE\PREY\engine.c
  0100E3  b8 08 00 04 00           mov     eax, offset aClipDat; "clip.dat"
  0100E8  e8 41 b9 00 00           call    fopen_; fopen
  0100ED  a3 a8 24 0d 00           mov     _outp, eax; D:\SOURCE\PREY\engine.c
  0100F2  e8 69 00 00 00           call    InitScanConversion_; D:\SOURCE\PREY\engine.c
  0100F7  8b 01                    mov     eax, [ecx]
  0100F9  31 d2                    xor     edx, edx
  0100FB  85 c0                    test    eax, eax
  0100FD  7e 1f                    jle     short loc_1011E
  0100FF  31 c0                    xor     eax, eax
  010101  88 df                    mov     bh, bl
  010103  05 b0 00 00 00           add     eax, 0B0h
  010108  8b 71 30                 mov     esi, [ecx+30h]
  01010B  80 e7 80                 and     bh, 80h
  01010E  88 bc 06 50 ff ff ff     mov     [esi+eax-0B0h], bh
  010115  42                       inc     edx
  010116  8b 31                    mov     esi, [ecx]
  010118  fe c3                    inc     bl
  01011A  39 f2                    cmp     edx, esi
  01011C  7c e3                    jl      short loc_10101
  01011E  31 d2                    xor     edx, edx
  010120  31 c0                    xor     eax, eax
  010122  89 90 20 3f 08 00        mov     _ylookup[eax], edx; D:\SOURCE\PREY\engine.c
  010128  83 c0 04                 add     eax, 4
  01012B  81 c2 40 01 00 00        add     edx, 140h
  010131  3d 20 03 00 00           cmp     eax, 320h
  010136  75 ea                    jnz     short loc_10122
  010138  5d                       pop     ebp
  010139  5f                       pop     edi
  01013A  5e                       pop     esi
  01013B  5a                       pop     edx
  01013C  59                       pop     ecx
  01013D  5b                       pop     ebx
  01013E  c3                       retn
  01013F  90                       nop

ENGINE_Shutdown_:  ; 10140
  010140  e8 57 61 00 00           call    SURFACE_Shutdown_; D:\SOURCE\PREY\surface.c
  010145  e8 d2 71 00 00           call    FreeSpanBuffer_; D:\SOURCE\PREY\span.c
  01014A  a1 a8 24 0d 00           mov     eax, _outp; D:\SOURCE\PREY\engine.c
  01014F  e8 70 b9 00 00           call    fclose_; fclose
  010154  31 c0                    xor     eax, eax
  010156  40                       inc     eax
  010157  3d 00 08 00 00           cmp     eax, 800h
  01015C  7c f8                    jl      short loc_10156
  01015E  c3                       retn
  01015F  90                       nop

InitScanConversion_:  ; 10160
  010160  53                       push    ebx
  010161  52                       push    edx
  010162  bb 90 01 00 00           mov     ebx, 190h
  010167  b8 00 34 04 00           mov     eax, offset __left; D:\SOURCE\PREY\engine.c
  01016C  31 d2                    xor     edx, edx
  01016E  e8 9d ba 00 00           call    memset_; set386
  010173  bb 90 01 00 00           mov     ebx, 190h
  010178  b8 90 35 04 00           mov     eax, offset __right; D:\SOURCE\PREY\engine.c
  01017D  31 d2                    xor     edx, edx
  01017F  e8 8c ba 00 00           call    memset_; set386
  010184  e8 2b 71 00 00           call    InitSpanBuffer_; D:\SOURCE\PREY\span.c
  010189  b8 14 00 00 00           mov     eax, 14h
  01018E  e8 c1 bd 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  010193  89 40 10                 mov     [eax+10h], eax
  010196  a3 40 24 0d 00           mov     __leftedgelist, eax; D:\SOURCE\PREY\engine.c
  01019B  89 40 0c                 mov     [eax+0Ch], eax
  01019E  b8 14 00 00 00           mov     eax, 14h
  0101A3  e8 ac bd 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0101A8  89 40 10                 mov     [eax+10h], eax
  0101AB  a3 48 24 0d 00           mov     __rightedgelist, eax; D:\SOURCE\PREY\engine.c
  0101B0  89 40 0c                 mov     [eax+0Ch], eax
  0101B3  b8 14 00 00 00           mov     eax, 14h
  0101B8  e8 97 bd 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0101BD  89 40 10                 mov     [eax+10h], eax
  0101C0  a3 9c 24 0d 00           mov     __currentlbrep, eax; D:\SOURCE\PREY\engine.c
  0101C5  89 40 0c                 mov     [eax+0Ch], eax
  0101C8  5a                       pop     edx
  0101C9  5b                       pop     ebx
  0101CA  c3                       retn
  0101CB  90                       nop

ENGINE_DrawScene_:  ; 101CC
  0101CC  51                       push    ecx
  0101CD  56                       push    esi
  0101CE  57                       push    edi
  0101CF  55                       push    ebp
  0101D0  89 d7                    mov     edi, edx
  0101D2  89 de                    mov     esi, ebx
  0101D4  a3 ac 24 0d 00           mov     _display_buffer, eax; D:\SOURCE\PREY\engine.c
  0101D9  80 3d b5 24 0d 00 02     cmp     _currdrawmode, 2; D:\SOURCE\PREY\engine.c
  0101E0  74 07                    jz      short loc_101E9
  0101E2  31 c0                    xor     eax, eax
  0101E4  e8 a3 bf 00 00           call    VID_ClearViewBuffer_; P:\LIBMACT\vidmsdos.c
  0101E9  83 3d 7c 26 04 00 00     cmp     _float_precision, 0; D:\SOURCE\PREY\cli.c
  0101F0  75 05                    jnz     short loc_101F7
  0101F2  e8 8c ff 01 00           call    PRECISION_Low_
  0101F7  8d 5e 18                 lea     ebx, [esi+18h]
  0101FA  89 da                    mov     edx, ebx
  0101FC  89 d8                    mov     eax, ebx
  0101FE  ff 35 0c 33 0d 00        push    __aspect_ratio; float
  010204  e8 cf 73 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  010209  89 f2                    mov     edx, esi
  01020B  89 f8                    mov     eax, edi
  01020D  e8 d6 0f 00 00           call    TransformVertices_; D:\SOURCE\PREY\engine.c
  010212  89 da                    mov     edx, ebx
  010214  89 d8                    mov     eax, ebx
  010216  ff 35 28 33 0d 00        push    __inv_aspect_ratio; float
  01021C  e8 b7 73 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  010221  bb 40 42 08 00           mov     ebx, offset _EmptyTreeVertex; D:\SOURCE\PREY\engine.c
  010226  89 fa                    mov     edx, edi
  010228  89 f0                    mov     eax, esi
  01022A  89 1d a0 24 0d 00        mov     __newpcvertptr, ebx; D:\SOURCE\PREY\engine.c
  010230  e8 ab 21 00 00           call    ViewerIncell_; D:\SOURCE\PREY\engine.c
  010235  8b 15 88 24 0d 00        mov     edx, __zbias; D:\SOURCE\PREY\engine.c
  01023B  42                       inc     edx
  01023C  83 e2 03                 and     edx, 3
  01023F  a3 08 33 0d 00           mov     __currincell, eax; D:\SOURCE\PREY\loader.c
  010244  89 15 88 24 0d 00        mov     __zbias, edx; D:\SOURCE\PREY\engine.c
  01024A  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01024D  0f 84 90 00 00 00        jz      loc_102E3
  010253  c1 e0 05                 shl     eax, 5
  010256  8b 6f 3c                 mov     ebp, [edi+3Ch]
  010259  b9 ff 00 00 00           mov     ecx, 0FFh
  01025E  01 c5                    add     ebp, eax
  010260  8b 1d 10 33 0d 00        mov     ebx, __numincellbytes; D:\SOURCE\PREY\loader.c
  010266  8b 15 18 33 0d 00        mov     edx, __currincellvis; D:\SOURCE\PREY\loader.c
  01026C  8b 45 1c                 mov     eax, [ebp+1Ch]
  01026F  e8 04 22 00 00           call    RLE_Decompress_; D:\SOURCE\PREY\engine.c
  010274  b9 ff 00 00 00           mov     ecx, 0FFh
  010279  8b 1d 00 33 0d 00        mov     ebx, __numnodebytes; D:\SOURCE\PREY\loader.c
  01027F  8b 15 04 33 0d 00        mov     edx, __currnodevis; D:\SOURCE\PREY\loader.c
  010285  8b 45 18                 mov     eax, [ebp+18h]
  010288  e8 eb 21 00 00           call    RLE_Decompress_; D:\SOURCE\PREY\engine.c
  01028D  e8 c2 70 00 00           call    ResetSpanBuffer_; D:\SOURCE\PREY\span.c
  010292  83 3d 64 25 04 00 01     cmp     __ftob, 1; D:\SOURCE\PREY\engine.c
  010299  75 11                    jnz     short loc_102AC
  01029B  e8 b4 70 00 00           call    ResetSpanBuffer_; D:\SOURCE\PREY\span.c
  0102A0  89 f2                    mov     edx, esi
  0102A2  8b 47 2c                 mov     eax, [edi+2Ch]
  0102A5  e8 42 20 00 00           call    RenderBSPTreeFrontToBack_; D:\SOURCE\PREY\engine.c
  0102AA  eb 0a                    jmp     short loc_102B6
  0102AC  89 f2                    mov     edx, esi
  0102AE  8b 47 2c                 mov     eax, [edi+2Ch]
  0102B1  e8 02 1f 00 00           call    RenderBSPTreeBackToFront_; D:\SOURCE\PREY\engine.c
  0102B6  83 3d 54 25 04 00 00     cmp     __volume_render, 0; D:\SOURCE\PREY\engine.c
  0102BD  74 14                    jz      short loc_102D3
  0102BF  a1 08 33 0d 00           mov     eax, __currincell; D:\SOURCE\PREY\loader.c
  0102C4  8b 57 3c                 mov     edx, [edi+3Ch]
  0102C7  c1 e0 05                 shl     eax, 5
  0102CA  01 d0                    add     eax, edx
  0102CC  89 f2                    mov     edx, esi
  0102CE  e8 f9 1b 00 00           call    RenderIncell_; D:\SOURCE\PREY\engine.c
  0102D3  80 3d b5 24 0d 00 00     cmp     _currdrawmode, 0; D:\SOURCE\PREY\engine.c
  0102DA  74 07                    jz      short loc_102E3
  0102DC  89 f0                    mov     eax, esi
  0102DE  e8 39 00 00 00           call    RenderSky_; D:\SOURCE\PREY\engine.c
  0102E3  89 f0                    mov     eax, esi
  0102E5  e8 ba 0a 00 00           call    CheckTransformAngles_; D:\SOURCE\PREY\engine.c
  0102EA  8b 15 80 24 0d 00        mov     edx, __mulindex; D:\SOURCE\PREY\engine.c
  0102F0  a1 a4 24 0d 00           mov     eax, __mulcount; D:\SOURCE\PREY\engine.c
  0102F5  89 04 95 20 37 04 00     mov     _Muls[edx*4], eax; D:\SOURCE\PREY\engine.c
  0102FC  8d 42 01                 lea     eax, [edx+1]
  0102FF  25 ff 07 00 00           and     eax, 7FFh
  010304  a3 80 24 0d 00           mov     __mulindex, eax; D:\SOURCE\PREY\engine.c
  010309  31 c0                    xor     eax, eax
  01030B  a3 a4 24 0d 00           mov     __mulcount, eax; D:\SOURCE\PREY\engine.c
  010310  e8 4b fe 01 00           call    PRECISION_High_
  010315  5d                       pop     ebp
  010316  5f                       pop     edi
  010317  5e                       pop     esi
  010318  59                       pop     ecx
  010319  c3                       retn
  01031A  8b c0                    mov     eax, eax

RenderSky_:  ; 1031C
  01031C  53                       push    ebx
  01031D  51                       push    ecx
  01031E  52                       push    edx
  01031F  56                       push    esi
  010320  89 c6                    mov     esi, eax
  010322  bb 01 00 00 00           mov     ebx, 1
  010327  b8 14 00 04 00           mov     eax, (offset aPrey22+3); "prey22"
  01032C  8b 15 18 3d 0d 00        mov     edx, _mainzone; D:\SOURCE\PREY\preymain.c
  010332  e8 51 c5 00 00           call    WAD_CacheLumpName_; P:\LIBMACT\wad.c
  010337  d9 05 1b 00 04 00        fld     flt_4001B
  01033D  d9 46 0c                 fld     dword ptr [esi+0Ch]
  010340  d8 c9                    fmul    st, st(1)
  010342  d9 46 10                 fld     dword ptr [esi+10h]
  010345  d8 ca                    fmul    st, st(2)
  010347  d9 46 14                 fld     dword ptr [esi+14h]
  01034A  d8 cb                    fmul    st, st(3)
  01034C  d9 46 18                 fld     dword ptr [esi+18h]
  01034F  d8 cc                    fmul    st, st(4)
  010351  d9 46 1c                 fld     dword ptr [esi+1Ch]
  010354  d8 cd                    fmul    st, st(5)
  010356  d9 46 20                 fld     dword ptr [esi+20h]
  010359  de ce                    fmulp   st(6), st
  01035B  a3 5c 24 0d 00           mov     _miptexture, eax; D:\SOURCE\PREY\engine.c
  010360  8b 50 02                 mov     edx, [eax+2]
  010363  89 35 7c 24 0d 00        mov     __viewer, esi; D:\SOURCE\PREY\engine.c
  010369  c1 fa 10                 sar     edx, 10h
  01036C  31 f6                    xor     esi, esi
  01036E  d9 cc                    fxch    st(4)
  010370  d9 1d 50 24 0d 00        fstp    _rowinc; D:\SOURCE\PREY\engine.c
  010376  d9 ca                    fxch    st(2)
  010378  d9 1d 54 24 0d 00        fstp    dword_D2454
  01037E  d9 1d 58 24 0d 00        fstp    dword_D2458
  010384  d9 1d 60 24 0d 00        fstp    _colinc; D:\SOURCE\PREY\engine.c
  01038A  d9 1d 64 24 0d 00        fstp    flt_D2464
  010390  d9 1d 68 24 0d 00        fstp    flt_D2468
  010396  01 d0                    add     eax, edx
  010398  ba 6c 08 01 00           mov     edx, offset SkyTextureSpan_; D:\SOURCE\PREY\engine.c
  01039D  a3 4c 24 0d 00           mov     _skytexture, eax; D:\SOURCE\PREY\engine.c
  0103A2  a0 90 24 0d 00           mov     al, byte ptr _Red; D:\SOURCE\PREY\engine.c
  0103A7  89 15 74 24 0d 00        mov     __span_function, edx; D:\SOURCE\PREY\engine.c
  0103AD  a2 b4 24 0d 00           mov     _currcolor, al; D:\SOURCE\PREY\engine.c
  0103B2  bb 00 00 3f 01           mov     ebx, 13F0000h
  0103B7  89 f1                    mov     ecx, esi
  0103B9  89 f2                    mov     edx, esi
  0103BB  31 c0                    xor     eax, eax
  0103BD  81 c6 00 00 01 00        add     esi, offset sub_10000
  0103C3  e8 08 70 00 00           call    AddSpan_; D:\SOURCE\PREY\span.c
  0103C8  81 fe 00 00 c7 00        cmp     esi, 0C70000h
  0103CE  75 e2                    jnz     short loc_103B2
  0103D0  5e                       pop     esi
  0103D1  5a                       pop     edx
  0103D2  59                       pop     ecx
  0103D3  5b                       pop     ebx
  0103D4  c3                       retn
  0103D5  8d 40 00                 lea     eax, [eax+0]

BlockTextureSky_:  ; 103D8
  0103D8  53                       push    ebx
  0103D9  51                       push    ecx
  0103DA  52                       push    edx
  0103DB  56                       push    esi
  0103DC  57                       push    edi
  0103DD  55                       push    ebp
  0103DE  81 ec ac 00 00 00        sub     esp, 0ACh
  0103E4  d9 05 5e 00 04 00        fld     flt_4005E
  0103EA  d9 40 34                 fld     dword ptr [eax+34h]
  0103ED  d8 c9                    fmul    st, st(1)
  0103EF  ba 00 00 20 c3           mov     edx, 0C3200000h
  0103F4  d9 05 62 00 04 00        fld     flt_40062
  0103FA  d9 40 30                 fld     dword ptr [eax+30h]
  0103FD  d8 c9                    fmul    st, st(1)
  0103FF  89 54 24 0c              mov     [esp+0C4h+var_B8], edx
  010403  8b 90 84 00 00 00        mov     edx, [eax+84h]
  010409  de c2                    faddp   st(2), st
  01040B  89 54 24 14              mov     [esp+0C4h+var_B0], edx
  01040F  d9 40 38                 fld     dword ptr [eax+38h]
  010412  d8 4c 24 14              fmul    [esp+0C4h+var_B0]
  010416  de c2                    faddp   st(2), st
  010418  d9 c9                    fxch    st(1)
  01041A  d9 5c 24 48              fstp    [esp+0C4h+var_7C]
  01041E  d9 40 40                 fld     dword ptr [eax+40h]
  010421  d8 ca                    fmul    st, st(2)
  010423  d9 40 3c                 fld     dword ptr [eax+3Ch]
  010426  d8 ca                    fmul    st, st(2)
  010428  de c1                    faddp   st(1), st
  01042A  d9 40 44                 fld     dword ptr [eax+44h]
  01042D  d8 4c 24 14              fmul    [esp+0C4h+var_B0]
  010431  de c1                    faddp   st(1), st
  010433  d9 5c 24 4c              fstp    [esp+0C4h+var_78]
  010437  d9 40 4c                 fld     dword ptr [eax+4Ch]
  01043A  de ca                    fmulp   st(2), st
  01043C  d8 48 48                 fmul    dword ptr [eax+48h]
  01043F  de c1                    faddp   st(1), st
  010441  bb 00 00 c8 c2           mov     ebx, 0C2C80000h
  010446  d9 40 50                 fld     dword ptr [eax+50h]
  010449  d8 4c 24 14              fmul    [esp+0C4h+var_B0]
  01044D  89 5c 24 10              mov     [esp+0C4h+var_B4], ebx
  010451  bb 50 24 0d 00           mov     ebx, offset _rowinc; D:\SOURCE\PREY\engine.c
  010456  8d 54 24 48              lea     edx, [esp+0C4h+var_7C]
  01045A  de c1                    faddp   st(1), st
  01045C  8d 44 24 3c              lea     eax, [esp+0C4h+var_88]
  010460  d9 5c 24 50              fstp    [esp+0C4h+var_74]
  010464  e8 37 71 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  010469  bb 60 24 0d 00           mov     ebx, offset _colinc; D:\SOURCE\PREY\engine.c
  01046E  8d 54 24 48              lea     edx, [esp+0C4h+var_7C]
  010472  8d 44 24 24              lea     eax, [esp+0C4h+var_A0]
  010476  e8 25 71 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  01047B  bb 50 24 0d 00           mov     ebx, offset _rowinc; D:\SOURCE\PREY\engine.c
  010480  8d 54 24 24              lea     edx, [esp+0C4h+var_A0]
  010484  8d 44 24 18              lea     eax, [esp+0C4h+var_AC]
  010488  e8 13 71 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  01048D  d9 44 24 4c              fld     [esp+0C4h+var_78]
  010491  d8 c8                    fmul    st, st
  010493  d9 44 24 48              fld     [esp+0C4h+var_7C]
  010497  d8 c8                    fmul    st, st
  010499  de c1                    faddp   st(1), st
  01049B  d9 44 24 50              fld     [esp+0C4h+var_74]
  01049F  d8 c8                    fmul    st, st
  0104A1  de c1                    faddp   st(1), st
  0104A3  d9 fa                    fsqrt
  0104A5  d9 44 24 40              fld     [esp+0C4h+var_84]
  0104A9  d8 c8                    fmul    st, st
  0104AB  d9 44 24 3c              fld     [esp+0C4h+var_88]
  0104AF  d8 c8                    fmul    st, st
  0104B1  de c1                    faddp   st(1), st
  0104B3  d9 44 24 44              fld     [esp+0C4h+var_80]
  0104B7  d8 c8                    fmul    st, st
  0104B9  de c1                    faddp   st(1), st
  0104BB  d9 fa                    fsqrt
  0104BD  d9 44 24 28              fld     [esp+0C4h+var_9C]
  0104C1  d8 c8                    fmul    st, st
  0104C3  d9 44 24 24              fld     [esp+0C4h+var_A0]
  0104C7  d8 c8                    fmul    st, st
  0104C9  de c1                    faddp   st(1), st
  0104CB  d9 44 24 2c              fld     [esp+0C4h+var_98]
  0104CF  d8 c8                    fmul    st, st
  0104D1  de c1                    faddp   st(1), st
  0104D3  d9 fa                    fsqrt
  0104D5  d9 ca                    fxch    st(2)
  0104D7  dd 05 66 00 04 00        fld     dbl_40066
  0104DD  d9 c9                    fxch    st(1)
  0104DF  d8 f9                    fdivr   st, st(1)
  0104E1  d9 ca                    fxch    st(2)
  0104E3  d8 f9                    fdivr   st, st(1)
  0104E5  d9 cb                    fxch    st(3)
  0104E7  de f9                    fdivp   st(1), st
  0104E9  d9 c9                    fxch    st(1)
  0104EB  d9 54 24 64              fst     [esp+0C4h+var_60]
  0104EF  d8 4c 24 48              fmul    [esp+0C4h+var_7C]
  0104F3  d9 44 24 64              fld     [esp+0C4h+var_60]
  0104F7  d8 4c 24 50              fmul    [esp+0C4h+var_74]
  0104FB  d9 cb                    fxch    st(3)
  0104FD  d9 54 24 64              fst     [esp+0C4h+var_60]
  010501  d8 4c 24 3c              fmul    [esp+0C4h+var_88]
  010505  d9 44 24 64              fld     [esp+0C4h+var_60]
  010509  d8 4c 24 44              fmul    [esp+0C4h+var_80]
  01050D  d9 cb                    fxch    st(3)
  01050F  d9 5c 24 64              fstp    [esp+0C4h+var_60]
  010513  d9 c9                    fxch    st(1)
  010515  e8 38 ca 00 00           call    __CHP; fchop
  01051A  d9 cb                    fxch    st(3)
  01051C  e8 31 ca 00 00           call    __CHP; fchop
  010521  d9 cb                    fxch    st(3)
  010523  db 5c 24 68              fistp   [esp+0C4h+var_5C]
  010527  d9 ca                    fxch    st(2)
  010529  db 5c 24 6c              fistp   [esp+0C4h+var_58]
  01052D  d9 c9                    fxch    st(1)
  01052F  e8 1e ca 00 00           call    __CHP; fchop
  010534  d9 c9                    fxch    st(1)
  010536  e8 17 ca 00 00           call    __CHP; fchop
  01053B  d9 c9                    fxch    st(1)
  01053D  db 5c 24 74              fistp   [esp+0C4h+var_50]
  010541  db 5c 24 70              fistp   [esp+0C4h+var_54]
  010545  d9 44 24 1c              fld     [esp+0C4h+var_A8]
  010549  d8 c8                    fmul    st, st
  01054B  d9 44 24 18              fld     [esp+0C4h+var_AC]
  01054F  d8 c8                    fmul    st, st
  010551  de c1                    faddp   st(1), st
  010553  d9 44 24 20              fld     [esp+0C4h+var_A4]
  010557  d8 c8                    fmul    st, st
  010559  de c1                    faddp   st(1), st
  01055B  d9 fa                    fsqrt
  01055D  dc 3d 66 00 04 00        fdivr   dbl_40066
  010563  d9 44 24 64              fld     [esp+0C4h+var_60]
  010567  d8 4c 24 24              fmul    [esp+0C4h+var_A0]
  01056B  d9 44 24 64              fld     [esp+0C4h+var_60]
  01056F  d8 4c 24 2c              fmul    [esp+0C4h+var_98]
  010573  d9 ca                    fxch    st(2)
  010575  d9 54 24 64              fst     [esp+0C4h+var_60]
  010579  d8 4c 24 18              fmul    [esp+0C4h+var_AC]
  01057D  d9 44 24 64              fld     [esp+0C4h+var_60]
  010581  d8 4c 24 20              fmul    [esp+0C4h+var_A4]
  010585  89 e7                    mov     edi, esp
  010587  8b 44 24 70              mov     eax, [esp+0C4h+var_54]
  01058B  8d 74 24 24              lea     esi, [esp+0C4h+var_A0]
  01058F  c1 f8 10                 sar     eax, 10h
  010592  a5                       movsd
  010593  a5                       movsd
  010594  a5                       movsd
  010595  50                       push    eax
  010596  8b 44 24 78              mov     eax, [esp+0C8h+var_50]
  01059A  d9 ca                    fxch    st(2)
  01059C  e8 b1 c9 00 00           call    __CHP; fchop
  0105A1  c1 f8 10                 sar     eax, 10h
  0105A4  d9 cb                    fxch    st(3)
  0105A6  e8 a7 c9 00 00           call    __CHP; fchop
  0105AB  50                       push    eax
  0105AC  8b 44 24 74              mov     eax, [esp+0CCh+var_58]
  0105B0  8d 7c 24 38              lea     edi, [esp+0CCh+var_94]
  0105B4  c1 f8 10                 sar     eax, 10h
  0105B7  8d 74 24 20              lea     esi, [esp+0CCh+var_AC]
  0105BB  50                       push    eax
  0105BC  8b 44 24 74              mov     eax, [esp+0D0h+var_5C]
  0105C0  d9 cb                    fxch    st(3)
  0105C2  db 5c 24 60              fistp   [esp+0D0h+var_70]
  0105C6  c1 f8 10                 sar     eax, 10h
  0105C9  d9 ca                    fxch    st(2)
  0105CB  db 5c 24 64              fistp   [esp+0D0h+var_6C]
  0105CF  50                       push    eax
  0105D0  a5                       movsd
  0105D1  a5                       movsd
  0105D2  a5                       movsd
  0105D3  68 20 00 04 00           push    (offset aU1LdV1LdU2LdV2+1); "\n u1 %ld v1 %ld u2 %ld v2 %ld"
  0105D8  d9 c9                    fxch    st(1)
  0105DA  e8 73 c9 00 00           call    __CHP; fchop
  0105DF  d9 c9                    fxch    st(1)
  0105E1  e8 6c c9 00 00           call    __CHP; fchop
  0105E6  d9 c9                    fxch    st(1)
  0105E8  db 5c 24 70              fistp   [esp+0D8h+var_68]
  0105EC  db 5c 24 74              fistp   [esp+0D8h+var_64]
  0105F0  e8 7a c9 00 00           call    printf_; printf
  0105F5  83 c4 14                 add     esp, 14h
  0105F8  8b 44 24 60              mov     eax, [esp+0C4h+var_64]
  0105FC  c1 f8 10                 sar     eax, 10h
  0105FF  50                       push    eax
  010600  8b 44 24 60              mov     eax, [esp+0C8h+var_68]
  010604  c1 f8 10                 sar     eax, 10h
  010607  50                       push    eax
  010608  8b 44 24 60              mov     eax, [esp+0CCh+var_6C]
  01060C  c1 f8 10                 sar     eax, 10h
  01060F  50                       push    eax
  010610  8b 44 24 60              mov     eax, [esp+0D0h+var_70]
  010614  c1 f8 10                 sar     eax, 10h
  010617  50                       push    eax
  010618  68 40 00 04 00           push    (offset aU3LdV3LdU4LdV4+2); "\n u3 %ld v3 %ld u4 %ld v4 %ld"
  01061D  e8 4d c9 00 00           call    printf_; printf
  010622  83 c4 14                 add     esp, 14h
  010625  8b 44 24 54              mov     eax, [esp+0C4h+var_70]
  010629  8b 4c 24 68              mov     ecx, [esp+0C4h+var_5C]
  01062D  29 c8                    sub     eax, ecx
  01062F  c1 f8 06                 sar     eax, 6
  010632  8b 74 24 6c              mov     esi, [esp+0C4h+var_58]
  010636  89 44 24 78              mov     [esp+0C4h+var_4C], eax
  01063A  8b 44 24 58              mov     eax, [esp+0C4h+var_6C]
  01063E  ba 00 01 00 00           mov     edx, 100h
  010643  29 f0                    sub     eax, esi
  010645  8b 7c 24 74              mov     edi, [esp+0C4h+var_50]
  010649  c1 f8 06                 sar     eax, 6
  01064C  8b 6c 24 70              mov     ebp, [esp+0C4h+var_54]
  010650  89 44 24 7c              mov     [esp+0C4h+var_48], eax
  010654  8b 44 24 5c              mov     eax, [esp+0C4h+var_68]
  010658  89 94 24 80 00 00 00     mov     [esp+0C4h+var_44], edx
  01065F  29 f8                    sub     eax, edi
  010661  89 e6                    mov     esi, esp
  010663  c1 f8 06                 sar     eax, 6
  010666  8d 7c 24 24              lea     edi, [esp+0C4h+var_A0]
  01066A  89 84 24 84 00 00 00     mov     [esp+0C4h+var_40], eax
  010671  8b 44 24 60              mov     eax, [esp+0C4h+var_64]
  010675  a5                       movsd
  010676  a5                       movsd
  010677  a5                       movsd
  010678  29 e8                    sub     eax, ebp
  01067A  8d 7c 24 18              lea     edi, [esp+0C4h+var_AC]
  01067E  c1 f8 06                 sar     eax, 6
  010681  8d 74 24 30              lea     esi, [esp+0C4h+var_94]
  010685  89 84 24 88 00 00 00     mov     [esp+0C4h+var_3C], eax
  01068C  31 c0                    xor     eax, eax
  01068E  a5                       movsd
  01068F  a5                       movsd
  010690  a5                       movsd
  010691  89 84 24 8c 00 00 00     mov     [esp+0C4h+var_38], eax
  010698  8b 44 24 6c              mov     eax, [esp+0C4h+var_58]
  01069C  89 ac 24 90 00 00 00     mov     [esp+0C4h+var_34], ebp
  0106A3  89 8c 24 98 00 00 00     mov     [esp+0C4h+var_2C], ecx
  0106AA  31 db                    xor     ebx, ebx
  0106AC  89 84 24 9c 00 00 00     mov     [esp+0C4h+var_28], eax
  0106B3  8b 44 24 74              mov     eax, [esp+0C4h+var_50]
  0106B7  89 9c 24 a0 00 00 00     mov     [esp+0C4h+var_24], ebx
  0106BE  89 84 24 94 00 00 00     mov     [esp+0C4h+var_30], eax
  0106C5  8b 84 24 94 00 00 00     mov     eax, [esp+0C4h+var_30]
  0106CC  8b 9c 24 98 00 00 00     mov     ebx, [esp+0C4h+var_2C]
  0106D3  29 d8                    sub     eax, ebx
  0106D5  c1 f8 06                 sar     eax, 6
  0106D8  8b 8c 24 9c 00 00 00     mov     ecx, [esp+0C4h+var_28]
  0106DF  89 84 24 a8 00 00 00     mov     [esp+0C4h+var_1C], eax
  0106E6  8b 84 24 90 00 00 00     mov     eax, [esp+0C4h+var_34]
  0106ED  29 c8                    sub     eax, ecx
  0106EF  c1 f8 06                 sar     eax, 6
  0106F2  89 84 24 a4 00 00 00     mov     [esp+0C4h+var_20], eax
  0106F9  8b 84 24 a0 00 00 00     mov     eax, [esp+0C4h+var_24]
  010700  8b ac 24 8c 00 00 00     mov     ebp, [esp+0C4h+var_38]
  010707  8b 35 ac 24 0d 00        mov     esi, _display_buffer; D:\SOURCE\PREY\engine.c
  01070D  8b b8 20 3f 08 00        mov     edi, _ylookup[eax]; D:\SOURCE\PREY\engine.c
  010713  89 ca                    mov     edx, ecx
  010715  01 fe                    add     esi, edi
  010717  31 c0                    xor     eax, eax
  010719  01 ee                    add     esi, ebp
  01071B  89 d7                    mov     edi, edx
  01071D  89 d9                    mov     ecx, ebx
  01071F  c1 ff 10                 sar     edi, 10h
  010722  c1 f9 10                 sar     ecx, 10h
  010725  c1 e7 06                 shl     edi, 6
  010728  83 e1 3f                 and     ecx, 3Fh
  01072B  01 cf                    add     edi, ecx
  01072D  8b 0d 4c 24 0d 00        mov     ecx, _skytexture; D:\SOURCE\PREY\engine.c
  010733  81 e7 ff 0f 00 00        and     edi, 0FFFh
  010739  46                       inc     esi
  01073A  40                       inc     eax
  01073B  8a 0c 39                 mov     cl, [ecx+edi]
  01073E  8b bc 24 a4 00 00 00     mov     edi, [esp+0C4h+var_20]
  010745  88 4e ff                 mov     [esi-1], cl
  010748  8b 8c 24 a8 00 00 00     mov     ecx, [esp+0C4h+var_1C]
  01074F  01 fa                    add     edx, edi
  010751  01 cb                    add     ebx, ecx
  010753  83 f8 40                 cmp     eax, 40h ; '@'
  010756  7c c3                    jl      short loc_1071B
  010758  8b 44 24 78              mov     eax, [esp+0C4h+var_4C]
  01075C  8b 8c 24 98 00 00 00     mov     ecx, [esp+0C4h+var_2C]
  010763  8b b4 24 9c 00 00 00     mov     esi, [esp+0C4h+var_28]
  01076A  8b bc 24 94 00 00 00     mov     edi, [esp+0C4h+var_30]
  010771  8b ac 24 90 00 00 00     mov     ebp, [esp+0C4h+var_34]
  010778  01 c1                    add     ecx, eax
  01077A  8b 44 24 7c              mov     eax, [esp+0C4h+var_48]
  01077E  8b 94 24 80 00 00 00     mov     edx, [esp+0C4h+var_44]
  010785  01 c6                    add     esi, eax
  010787  8b 84 24 84 00 00 00     mov     eax, [esp+0C4h+var_40]
  01078E  89 8c 24 98 00 00 00     mov     [esp+0C4h+var_2C], ecx
  010795  01 c7                    add     edi, eax
  010797  8b 84 24 88 00 00 00     mov     eax, [esp+0C4h+var_3C]
  01079E  89 b4 24 9c 00 00 00     mov     [esp+0C4h+var_28], esi
  0107A5  01 c5                    add     ebp, eax
  0107A7  8b 84 24 a0 00 00 00     mov     eax, [esp+0C4h+var_24]
  0107AE  89 bc 24 94 00 00 00     mov     [esp+0C4h+var_30], edi
  0107B5  83 c0 04                 add     eax, 4
  0107B8  89 ac 24 90 00 00 00     mov     [esp+0C4h+var_34], ebp
  0107BF  89 84 24 a0 00 00 00     mov     [esp+0C4h+var_24], eax
  0107C6  39 d0                    cmp     eax, edx
  0107C8  0f 85 f7 fe ff ff        jnz     loc_106C5
  0107CE  bb 50 24 0d 00           mov     ebx, offset _rowinc; D:\SOURCE\PREY\engine.c
  0107D3  8d 54 24 3c              lea     edx, [esp+0C4h+var_88]
  0107D7  8d 44 24 3c              lea     eax, [esp+0C4h+var_88]
  0107DB  e8 c0 6d 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  0107E0  bb 50 24 0d 00           mov     ebx, offset _rowinc; D:\SOURCE\PREY\engine.c
  0107E5  8d 54 24 18              lea     edx, [esp+0C4h+var_AC]
  0107E9  8d 44 24 18              lea     eax, [esp+0C4h+var_AC]
  0107ED  e8 ae 6d 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  0107F2  bb 60 24 0d 00           mov     ebx, offset _colinc; D:\SOURCE\PREY\engine.c
  0107F7  89 e2                    mov     edx, esp
  0107F9  89 e0                    mov     eax, esp
  0107FB  e8 a0 6d 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  010800  bb 60 24 0d 00           mov     ebx, offset _colinc; D:\SOURCE\PREY\engine.c
  010805  8d 54 24 30              lea     edx, [esp+0C4h+var_94]
  010809  8d 44 24 30              lea     eax, [esp+0C4h+var_94]
  01080D  e8 8e 6d 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  010812  81 c4 ac 00 00 00        add     esp, 0ACh
  010818  5d                       pop     ebp
  010819  5f                       pop     edi
  01081A  5e                       pop     esi
  01081B  5a                       pop     edx
  01081C  59                       pop     ecx
  01081D  5b                       pop     ebx
  01081E  c3                       retn
  01081F  90                       nop

GetSkyUV_:  ; 10820
  010820  83 ec 04                 sub     esp, 4
  010823  d9 44 24 08              fld     [esp+4+arg_0]
  010827  d9 c0                    fld     st
  010829  d8 c9                    fmul    st, st(1)
  01082B  d9 44 24 0c              fld     [esp+4+arg_4]
  01082F  dc c8                    fmul    st, st
  010831  de c1                    faddp   st(1), st
  010833  d9 44 24 10              fld     [esp+4+arg_8]
  010837  d9 c0                    fld     st
  010839  d8 c9                    fmul    st, st(1)
  01083B  de c2                    faddp   st(2), st
  01083D  d9 c9                    fxch    st(1)
  01083F  d9 fa                    fsqrt
  010841  dc 3d 6e 00 04 00        fdivr   dbl_4006E
  010847  dc ca                    fmul    st(2), st
  010849  de c9                    fmulp   st(1), st
  01084B  8b 44 24 14              mov     eax, [esp+4+arg_C]
  01084F  d9 c9                    fxch    st(1)
  010851  e8 fc c6 00 00           call    __CHP; fchop
  010856  db 18                    fistp   dword ptr [eax]
  010858  8b 44 24 18              mov     eax, [esp+4+arg_10]
  01085C  e8 f1 c6 00 00           call    __CHP; fchop
  010861  db 18                    fistp   dword ptr [eax]
  010863  83 c4 04                 add     esp, 4
  010866  c2 14 00                 retn    14h
  010869  8d 40 00                 lea     eax, [eax+0]

SkyTextureSpan_:  ; 1086C
  01086C  56                       push    esi
  01086D  57                       push    edi
  01086E  55                       push    ebp
  01086F  89 e5                    mov     ebp, esp
  010871  81 ec 9c 00 00 00        sub     esp, 9Ch
  010877  83 e4 f8                 and     esp, 0FFFFFFF8h
  01087A  8b 35 4c 24 0d 00        mov     esi, _skytexture; D:\SOURCE\PREY\engine.c
  010880  89 c7                    mov     edi, eax
  010882  c1 ff 10                 sar     edi, 10h
  010885  89 f8                    mov     eax, edi
  010887  24 c0                    and     al, 0C0h
  010889  c1 fa 10                 sar     edx, 10h
  01088C  89 44 24 3c              mov     [esp+9Ch+var_60], eax
  010890  2d a0 00 00 00           sub     eax, 0A0h
  010895  89 54 24 34              mov     [esp+9Ch+var_68], edx
  010899  89 44 24 20              mov     [esp+9Ch+var_7C], eax
  01089D  8d 42 9c                 lea     eax, [edx-64h]
  0108A0  89 44 24 2c              mov     [esp+9Ch+var_70], eax
  0108A4  db 44 24 2c              fild    [esp+9Ch+var_70]
  0108A8  a1 7c 24 0d 00           mov     eax, __viewer; D:\SOURCE\PREY\engine.c
  0108AD  d9 5c 24 10              fstp    [esp+9Ch+var_8C]
  0108B1  d9 40 34                 fld     dword ptr [eax+34h]
  0108B4  d8 4c 24 10              fmul    [esp+9Ch+var_8C]
  0108B8  d9 40 40                 fld     dword ptr [eax+40h]
  0108BB  d8 4c 24 10              fmul    [esp+9Ch+var_8C]
  0108BF  d9 40 4c                 fld     dword ptr [eax+4Ch]
  0108C2  d8 4c 24 10              fmul    [esp+9Ch+var_8C]
  0108C6  db 44 24 20              fild    [esp+9Ch+var_7C]
  0108CA  d9 5c 24 0c              fstp    [esp+9Ch+var_90]
  0108CE  d9 40 30                 fld     dword ptr [eax+30h]
  0108D1  d8 4c 24 0c              fmul    [esp+9Ch+var_90]
  0108D5  d9 40 3c                 fld     dword ptr [eax+3Ch]
  0108D8  d8 4c 24 0c              fmul    [esp+9Ch+var_90]
  0108DC  8b 90 84 00 00 00        mov     edx, [eax+84h]
  0108E2  d9 40 48                 fld     dword ptr [eax+48h]
  0108E5  d8 4c 24 0c              fmul    [esp+9Ch+var_90]
  0108E9  89 54 24 14              mov     [esp+9Ch+var_88], edx
  0108ED  d9 ca                    fxch    st(2)
  0108EF  de c5                    faddp   st(5), st
  0108F1  de c3                    faddp   st(3), st
  0108F3  de c1                    faddp   st(1), st
  0108F5  d9 40 38                 fld     dword ptr [eax+38h]
  0108F8  d9 40 50                 fld     dword ptr [eax+50h]
  0108FB  d9 40 44                 fld     dword ptr [eax+44h]
  0108FE  a1 50 24 0d 00           mov     eax, _rowinc; D:\SOURCE\PREY\engine.c
  010903  d8 4c 24 14              fmul    [esp+9Ch+var_88]
  010907  89 44 24 4c              mov     [esp+9Ch+var_50], eax
  01090B  de c4                    faddp   st(4), st
  01090D  a1 54 24 0d 00           mov     eax, dword_D2454
  010912  d9 cb                    fxch    st(3)
  010914  d9 5c 24 04              fstp    [esp+9Ch+var_98]
  010918  89 44 24 48              mov     [esp+9Ch+var_54], eax
  01091C  a1 58 24 0d 00           mov     eax, dword_D2458
  010921  d9 44 24 04              fld     [esp+9Ch+var_98]
  010925  89 44 24 44              mov     [esp+9Ch+var_58], eax
  010929  d9 e1                    fabs
  01092B  d9 c9                    fxch    st(1)
  01092D  d8 4c 24 14              fmul    [esp+9Ch+var_88]
  010931  c1 fb 10                 sar     ebx, 10h
  010934  d9 cb                    fxch    st(3)
  010936  d8 4c 24 14              fmul    [esp+9Ch+var_88]
  01093A  89 5c 24 50              mov     [esp+9Ch+var_4C], ebx
  01093E  d9 cb                    fxch    st(3)
  010940  de c4                    faddp   st(4), st
  010942  d9 ca                    fxch    st(2)
  010944  de c1                    faddp   st(1), st
  010946  d9 ca                    fxch    st(2)
  010948  d9 1c 24                 fstp    [esp+9Ch+var_9C]
  01094B  dc 05 76 00 04 00        fadd    dbl_40076
  010951  d9 c9                    fxch    st(1)
  010953  d9 5c 24 08              fstp    [esp+9Ch+var_94]
  010957  d9 5c 24 68              fstp    [esp+9Ch+var_34]
  01095B  d9 04 24                 fld     [esp+9Ch+var_9C]
  01095E  d8 c8                    fmul    st, st
  010960  d9 44 24 68              fld     [esp+9Ch+var_34]
  010964  d8 c8                    fmul    st, st
  010966  de c1                    faddp   st(1), st
  010968  d9 44 24 08              fld     [esp+9Ch+var_94]
  01096C  d8 c8                    fmul    st, st
  01096E  de c1                    faddp   st(1), st
  010970  d9 fa                    fsqrt
  010972  d9 44 24 68              fld     [esp+9Ch+var_34]
  010976  d9 04 24                 fld     [esp+9Ch+var_9C]
  010979  d8 44 24 4c              fadd    [esp+9Ch+var_50]
  01097D  d9 c9                    fxch    st(1)
  01097F  d8 44 24 48              fadd    [esp+9Ch+var_54]
  010983  d9 c9                    fxch    st(1)
  010985  d9 54 24 64              fst     [esp+9Ch+var_38]
  010989  d8 4c 24 64              fmul    [esp+9Ch+var_38]
  01098D  d9 c9                    fxch    st(1)
  01098F  d9 54 24 68              fst     [esp+9Ch+var_34]
  010993  d8 4c 24 68              fmul    [esp+9Ch+var_34]
  010997  d9 44 24 08              fld     [esp+9Ch+var_94]
  01099B  d8 44 24 44              fadd    [esp+9Ch+var_58]
  01099F  d9 c9                    fxch    st(1)
  0109A1  de c2                    faddp   st(2), st
  0109A3  d9 54 24 60              fst     [esp+9Ch+var_3C]
  0109A7  d8 4c 24 60              fmul    [esp+9Ch+var_3C]
  0109AB  de c1                    faddp   st(1), st
  0109AD  d9 fa                    fsqrt
  0109AF  d9 c9                    fxch    st(1)
  0109B1  dd 05 7e 00 04 00        fld     dbl_4007E
  0109B7  d9 c9                    fxch    st(1)
  0109B9  d8 f9                    fdivr   st, st(1)
  0109BB  d9 c0                    fld     st
  0109BD  d8 0c 24                 fmul    [esp+9Ch+var_9C]
  0109C0  d9 c9                    fxch    st(1)
  0109C2  d8 4c 24 08              fmul    [esp+9Ch+var_94]
  0109C6  d9 cb                    fxch    st(3)
  0109C8  de fa                    fdivp   st(2), st
  0109CA  d9 c1                    fld     st(1)
  0109CC  d8 4c 24 64              fmul    [esp+9Ch+var_38]
  0109D0  d9 ca                    fxch    st(2)
  0109D2  d8 4c 24 60              fmul    [esp+9Ch+var_3C]
  0109D6  d9 c9                    fxch    st(1)
  0109D8  e8 75 c5 00 00           call    __CHP; fchop
  0109DD  d9 cb                    fxch    st(3)
  0109DF  e8 6e c5 00 00           call    __CHP; fchop
  0109E4  d9 cb                    fxch    st(3)
  0109E6  db 9c 24 94 00 00 00     fistp   [esp+9Ch+var_8]
  0109ED  d9 ca                    fxch    st(2)
  0109EF  db 9c 24 90 00 00 00     fistp   [esp+9Ch+var_C]
  0109F6  8b 94 24 94 00 00 00     mov     edx, [esp+9Ch+var_8]
  0109FD  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010A04  e8 49 c5 00 00           call    __CHP; fchop
  010A09  d9 c9                    fxch    st(1)
  010A0B  e8 42 c5 00 00           call    __CHP; fchop
  010A10  d9 c9                    fxch    st(1)
  010A12  db 5c 24 30              fistp   [esp+9Ch+var_6C]
  010A16  db 5c 24 38              fistp   [esp+9Ch+var_64]
  010A1A  8b 44 24 38              mov     eax, [esp+9Ch+var_64]
  010A1E  8b 4c 24 30              mov     ecx, [esp+9Ch+var_6C]
  010A22  29 d8                    sub     eax, ebx
  010A24  29 d1                    sub     ecx, edx
  010A26  c1 f8 06                 sar     eax, 6
  010A29  8b 54 24 3c              mov     edx, [esp+9Ch+var_60]
  010A2D  89 44 24 5c              mov     [esp+9Ch+var_40], eax
  010A31  89 f8                    mov     eax, edi
  010A33  29 d0                    sub     eax, edx
  010A35  c1 f9 06                 sar     ecx, 6
  010A38  c1 e0 10                 shl     eax, 10h
  010A3B  89 cb                    mov     ebx, ecx
  010A3D  89 44 24 20              mov     [esp+9Ch+var_7C], eax
  010A41  f7 eb                    imul    ebx
  010A43  05 00 80 00 00           add     eax, 8000h
  010A48  83 d2 00                 adc     edx, 0
  010A4B  0f ac d0 10              shrd    eax, edx, 10h
  010A4F  8b 9c 24 94 00 00 00     mov     ebx, [esp+9Ch+var_8]
  010A56  01 c3                    add     ebx, eax
  010A58  8b 44 24 20              mov     eax, [esp+9Ch+var_7C]
  010A5C  89 9c 24 94 00 00 00     mov     [esp+9Ch+var_8], ebx
  010A63  8b 5c 24 5c              mov     ebx, [esp+9Ch+var_40]
  010A67  f7 eb                    imul    ebx
  010A69  05 00 80 00 00           add     eax, 8000h
  010A6E  83 d2 00                 adc     edx, 0
  010A71  0f ac d0 10              shrd    eax, edx, 10h
  010A75  8b 94 24 90 00 00 00     mov     edx, [esp+9Ch+var_C]
  010A7C  01 c2                    add     edx, eax
  010A7E  8b 44 24 34              mov     eax, [esp+9Ch+var_68]
  010A82  89 94 24 90 00 00 00     mov     [esp+9Ch+var_C], edx
  010A89  8b 15 ac 24 0d 00        mov     edx, _display_buffer; D:\SOURCE\PREY\engine.c
  010A8F  8b 1c 85 20 3f 08 00     mov     ebx, _ylookup[eax*4]; D:\SOURCE\PREY\engine.c
  010A96  8b 44 24 3c              mov     eax, [esp+9Ch+var_60]
  010A9A  01 da                    add     edx, ebx
  010A9C  8b 5c 24 50              mov     ebx, [esp+9Ch+var_4C]
  010AA0  83 c0 40                 add     eax, 40h ; '@'
  010AA3  01 fa                    add     edx, edi
  010AA5  39 d8                    cmp     eax, ebx
  010AA7  7e 12                    jle     short loc_10ABB
  010AA9  8b 35 4c 24 0d 00        mov     esi, _skytexture; D:\SOURCE\PREY\engine.c
  010AAF  89 bc 24 84 00 00 00     mov     [esp+9Ch+var_18], edi
  010AB6  e9 ce 02 00 00           jmp     loc_10D89
  010ABB  8b 35 4c 24 0d 00        mov     esi, _skytexture; D:\SOURCE\PREY\engine.c
  010AC1  89 44 24 40              mov     [esp+9Ch+var_5C], eax
  010AC5  89 bc 24 84 00 00 00     mov     [esp+9Ch+var_18], edi
  010ACC  39 c7                    cmp     edi, eax
  010ACE  7d 66                    jge     short loc_10B36
  010AD0  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010AD7  8b 84 24 94 00 00 00     mov     eax, [esp+9Ch+var_8]
  010ADE  c1 fb 10                 sar     ebx, 10h
  010AE1  c1 f8 10                 sar     eax, 10h
  010AE4  c1 e3 06                 shl     ebx, 6
  010AE7  83 e0 3f                 and     eax, 3Fh
  010AEA  8b bc 24 94 00 00 00     mov     edi, [esp+9Ch+var_8]
  010AF1  01 c3                    add     ebx, eax
  010AF3  01 cf                    add     edi, ecx
  010AF5  81 e3 ff 0f 00 00        and     ebx, 0FFFh
  010AFB  89 f0                    mov     eax, esi
  010AFD  42                       inc     edx
  010AFE  89 bc 24 94 00 00 00     mov     [esp+9Ch+var_8], edi
  010B05  8a 04 03                 mov     al, [ebx+eax]
  010B08  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010B0F  88 42 ff                 mov     [edx-1], al
  010B12  8b 44 24 5c              mov     eax, [esp+9Ch+var_40]
  010B16  8b bc 24 84 00 00 00     mov     edi, [esp+9Ch+var_18]
  010B1D  01 c3                    add     ebx, eax
  010B1F  47                       inc     edi
  010B20  89 9c 24 90 00 00 00     mov     [esp+9Ch+var_C], ebx
  010B27  8b 5c 24 40              mov     ebx, [esp+9Ch+var_5C]
  010B2B  89 bc 24 84 00 00 00     mov     [esp+9Ch+var_18], edi
  010B32  39 df                    cmp     edi, ebx
  010B34  7c 9a                    jl      short loc_10AD0
  010B36  8b 44 24 30              mov     eax, [esp+9Ch+var_6C]
  010B3A  89 84 24 94 00 00 00     mov     [esp+9Ch+var_8], eax
  010B41  8b 44 24 38              mov     eax, [esp+9Ch+var_64]
  010B45  89 84 24 90 00 00 00     mov     [esp+9Ch+var_C], eax
  010B4C  8b 84 24 84 00 00 00     mov     eax, [esp+9Ch+var_18]
  010B53  8b 4c 24 50              mov     ecx, [esp+9Ch+var_4C]
  010B57  f7 d8                    neg     eax
  010B59  01 c8                    add     eax, ecx
  010B5B  e9 09 01 00 00           jmp     loc_10C69
  010B60  8b 44 24 7c              mov     eax, [esp+9Ch+var_20]
  010B64  89 44 24 64              mov     [esp+9Ch+var_38], eax
  010B68  8b 44 24 78              mov     eax, [esp+9Ch+var_24]
  010B6C  89 44 24 68              mov     [esp+9Ch+var_34], eax
  010B70  8b 84 24 80 00 00 00     mov     eax, [esp+9Ch+var_1C]
  010B77  d9 84 24 98 00 00 00     fld     [esp+9Ch+var_4]
  010B7E  89 44 24 60              mov     [esp+9Ch+var_3C], eax
  010B82  d9 fa                    fsqrt
  010B84  dc 3d 7e 00 04 00        fdivr   dbl_4007E
  010B8A  d9 c0                    fld     st
  010B8C  d8 4c 24 7c              fmul    [esp+9Ch+var_20]
  010B90  d9 c9                    fxch    st(1)
  010B92  d8 8c 24 80 00 00 00     fmul    [esp+9Ch+var_1C]
  010B99  8b 8c 24 94 00 00 00     mov     ecx, [esp+9Ch+var_8]
  010BA0  d9 c9                    fxch    st(1)
  010BA2  e8 ab c3 00 00           call    __CHP; fchop
  010BA7  db 5c 24 70              fistp   [esp+9Ch+var_2C]
  010BAB  8b 44 24 70              mov     eax, [esp+9Ch+var_2C]
  010BAF  8b bc 24 90 00 00 00     mov     edi, [esp+9Ch+var_C]
  010BB6  29 c8                    sub     eax, ecx
  010BB8  e8 95 c3 00 00           call    __CHP; fchop
  010BBD  c1 f8 06                 sar     eax, 6
  010BC0  db 5c 24 6c              fistp   [esp+9Ch+var_30]
  010BC4  89 84 24 88 00 00 00     mov     [esp+9Ch+var_14], eax
  010BCB  8b 44 24 6c              mov     eax, [esp+9Ch+var_30]
  010BCF  29 f8                    sub     eax, edi
  010BD1  c1 f8 06                 sar     eax, 6
  010BD4  89 84 24 8c 00 00 00     mov     [esp+9Ch+var_10], eax
  010BDB  31 c0                    xor     eax, eax
  010BDD  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010BE4  8b 8c 24 94 00 00 00     mov     ecx, [esp+9Ch+var_8]
  010BEB  c1 fb 10                 sar     ebx, 10h
  010BEE  c1 f9 10                 sar     ecx, 10h
  010BF1  c1 e3 06                 shl     ebx, 6
  010BF4  83 e1 3f                 and     ecx, 3Fh
  010BF7  01 cb                    add     ebx, ecx
  010BF9  81 e3 ff 0f 00 00        and     ebx, 0FFFh
  010BFF  89 f1                    mov     ecx, esi
  010C01  8b bc 24 90 00 00 00     mov     edi, [esp+9Ch+var_C]
  010C08  8a 1c 19                 mov     bl, [ecx+ebx]
  010C0B  8b 8c 24 94 00 00 00     mov     ecx, [esp+9Ch+var_8]
  010C12  88 1a                    mov     [edx], bl
  010C14  8b 9c 24 88 00 00 00     mov     ebx, [esp+9Ch+var_14]
  010C1B  40                       inc     eax
  010C1C  01 d9                    add     ecx, ebx
  010C1E  8b 9c 24 8c 00 00 00     mov     ebx, [esp+9Ch+var_10]
  010C25  42                       inc     edx
  010C26  01 df                    add     edi, ebx
  010C28  89 8c 24 94 00 00 00     mov     [esp+9Ch+var_8], ecx
  010C2F  89 bc 24 90 00 00 00     mov     [esp+9Ch+var_C], edi
  010C36  83 f8 40                 cmp     eax, 40h ; '@'
  010C39  7c a2                    jl      short loc_10BDD
  010C3B  8b 44 24 70              mov     eax, [esp+9Ch+var_2C]
  010C3F  89 84 24 94 00 00 00     mov     [esp+9Ch+var_8], eax
  010C46  8b 44 24 6c              mov     eax, [esp+9Ch+var_30]
  010C4A  8b 9c 24 84 00 00 00     mov     ebx, [esp+9Ch+var_18]
  010C51  89 84 24 90 00 00 00     mov     [esp+9Ch+var_C], eax
  010C58  8b 44 24 74              mov     eax, [esp+9Ch+var_28]
  010C5C  83 c3 40                 add     ebx, 40h ; '@'
  010C5F  83 e8 40                 sub     eax, 40h ; '@'
  010C62  89 9c 24 84 00 00 00     mov     [esp+9Ch+var_18], ebx
  010C69  89 44 24 74              mov     [esp+9Ch+var_28], eax
  010C6D  d9 44 24 60              fld     [esp+9Ch+var_3C]
  010C71  d8 44 24 44              fadd    [esp+9Ch+var_58]
  010C75  d9 94 24 80 00 00 00     fst     [esp+9Ch+var_1C]
  010C7C  d8 8c 24 80 00 00 00     fmul    [esp+9Ch+var_1C]
  010C83  d9 44 24 64              fld     [esp+9Ch+var_38]
  010C87  d9 44 24 68              fld     [esp+9Ch+var_34]
  010C8B  d8 44 24 48              fadd    [esp+9Ch+var_54]
  010C8F  d9 c9                    fxch    st(1)
  010C91  d8 44 24 4c              fadd    [esp+9Ch+var_50]
  010C95  d9 c9                    fxch    st(1)
  010C97  d9 54 24 78              fst     [esp+9Ch+var_24]
  010C9B  d8 4c 24 78              fmul    [esp+9Ch+var_24]
  010C9F  d9 c9                    fxch    st(1)
  010CA1  d9 54 24 7c              fst     [esp+9Ch+var_20]
  010CA5  d8 4c 24 7c              fmul    [esp+9Ch+var_20]
  010CA9  d9 c9                    fxch    st(1)
  010CAB  d9 5c 24 54              fstp    [esp+9Ch+var_48]
  010CAF  d8 44 24 54              fadd    [esp+9Ch+var_48]
  010CB3  d9 c9                    fxch    st(1)
  010CB5  d9 5c 24 58              fstp    [esp+9Ch+var_44]
  010CB9  d8 44 24 58              fadd    [esp+9Ch+var_44]
  010CBD  8b 7c 24 74              mov     edi, [esp+9Ch+var_28]
  010CC1  d9 9c 24 98 00 00 00     fstp    [esp+9Ch+var_4]
  010CC8  83 ff 40                 cmp     edi, 40h ; '@'
  010CCB  0f 8d 8f fe ff ff        jge     loc_10B60
  010CD1  d9 84 24 98 00 00 00     fld     [esp+9Ch+var_4]
  010CD8  d9 fa                    fsqrt
  010CDA  dc 3d 7e 00 04 00        fdivr   dbl_4007E
  010CE0  d9 c0                    fld     st
  010CE2  d8 4c 24 7c              fmul    [esp+9Ch+var_20]
  010CE6  d9 c9                    fxch    st(1)
  010CE8  d8 8c 24 80 00 00 00     fmul    [esp+9Ch+var_1C]
  010CEF  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010CF6  8b 84 24 94 00 00 00     mov     eax, [esp+9Ch+var_8]
  010CFD  d9 c9                    fxch    st(1)
  010CFF  e8 4e c2 00 00           call    __CHP; fchop
  010D04  d9 c9                    fxch    st(1)
  010D06  e8 47 c2 00 00           call    __CHP; fchop
  010D0B  d9 c9                    fxch    st(1)
  010D0D  db 5c 24 2c              fistp   [esp+9Ch+var_70]
  010D11  8b 4c 24 2c              mov     ecx, [esp+9Ch+var_70]
  010D15  db 5c 24 2c              fistp   [esp+9Ch+var_70]
  010D19  29 c1                    sub     ecx, eax
  010D1B  8b 44 24 2c              mov     eax, [esp+9Ch+var_70]
  010D1F  29 d8                    sub     eax, ebx
  010D21  c1 f8 06                 sar     eax, 6
  010D24  c1 f9 06                 sar     ecx, 6
  010D27  89 44 24 5c              mov     [esp+9Ch+var_40], eax
  010D2B  eb 5c                    jmp     short loc_10D89
  010D2D  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010D34  8b 84 24 94 00 00 00     mov     eax, [esp+9Ch+var_8]
  010D3B  c1 fb 10                 sar     ebx, 10h
  010D3E  c1 f8 10                 sar     eax, 10h
  010D41  c1 e3 06                 shl     ebx, 6
  010D44  83 e0 3f                 and     eax, 3Fh
  010D47  01 d8                    add     eax, ebx
  010D49  25 ff 0f 00 00           and     eax, 0FFFh
  010D4E  89 f3                    mov     ebx, esi
  010D50  8a 04 03                 mov     al, [ebx+eax]
  010D53  8b bc 24 84 00 00 00     mov     edi, [esp+9Ch+var_18]
  010D5A  88 02                    mov     [edx], al
  010D5C  8b 84 24 94 00 00 00     mov     eax, [esp+9Ch+var_8]
  010D63  42                       inc     edx
  010D64  01 c8                    add     eax, ecx
  010D66  8b 9c 24 90 00 00 00     mov     ebx, [esp+9Ch+var_C]
  010D6D  89 84 24 94 00 00 00     mov     [esp+9Ch+var_8], eax
  010D74  8b 44 24 5c              mov     eax, [esp+9Ch+var_40]
  010D78  47                       inc     edi
  010D79  01 c3                    add     ebx, eax
  010D7B  89 bc 24 84 00 00 00     mov     [esp+9Ch+var_18], edi
  010D82  89 9c 24 90 00 00 00     mov     [esp+9Ch+var_C], ebx
  010D89  8b 84 24 84 00 00 00     mov     eax, [esp+9Ch+var_18]
  010D90  3b 44 24 50              cmp     eax, [esp+9Ch+var_4C]
  010D94  7e 97                    jle     short loc_10D2D
  010D96  89 35 4c 24 0d 00        mov     _skytexture, esi; D:\SOURCE\PREY\engine.c
  010D9C  89 ec                    mov     esp, ebp
  010D9E  5d                       pop     ebp
  010D9F  5f                       pop     edi
  010DA0  5e                       pop     esi
  010DA1  c3                       retn
  010DA2  8b c0                    mov     eax, eax

CheckTransformAngles_:  ; 10DA4
  010DA4  53                       push    ebx
  010DA5  51                       push    ecx
  010DA6  52                       push    edx
  010DA7  81 ec 84 00 00 00        sub     esp, 84h
  010DAD  89 c2                    mov     edx, eax
  010DAF  8d 58 0c                 lea     ebx, [eax+0Ch]
  010DB2  8d 48 24                 lea     ecx, [eax+24h]
  010DB5  d9 41 08                 fld     dword ptr [ecx+8]
  010DB8  d9 01                    fld     dword ptr [ecx]
  010DBA  d9 e0                    fchs
  010DBC  e8 d6 c1 00 00           call    IF@DATAN2; atan387
  010DC1  d9 c0                    fld     st
  010DC3  d9 c0                    fld     st
  010DC5  d9 ff                    fcos
  010DC7  d9 ca                    fxch    st(2)
  010DC9  d9 e0                    fchs
  010DCB  d9 c0                    fld     st
  010DCD  d9 ff                    fcos
  010DCF  d9 ca                    fxch    st(2)
  010DD1  d9 fe                    fsin
  010DD3  d9 c9                    fxch    st(1)
  010DD5  d9 fe                    fsin
  010DD7  d9 cb                    fxch    st(3)
  010DD9  d9 54 24 7c              fst     [esp+90h+var_14]
  010DDD  d8 49 08                 fmul    dword ptr [ecx+8]
  010DE0  d9 c9                    fxch    st(1)
  010DE2  d9 54 24 78              fst     [esp+90h+var_18]
  010DE6  d9 e0                    fchs
  010DE8  d8 09                    fmul    dword ptr [ecx]
  010DEA  de c1                    faddp   st(1), st
  010DEC  d9 41 04                 fld     dword ptr [ecx+4]
  010DEF  d9 e0                    fchs
  010DF1  e8 a1 c1 00 00           call    IF@DATAN2; atan387
  010DF6  d9 c0                    fld     st
  010DF8  d9 c0                    fld     st
  010DFA  d9 ff                    fcos
  010DFC  d9 ca                    fxch    st(2)
  010DFE  d9 e0                    fchs
  010E00  d9 c0                    fld     st
  010E02  d9 ff                    fcos
  010E04  d9 ca                    fxch    st(2)
  010E06  d9 fe                    fsin
  010E08  d9 c9                    fxch    st(1)
  010E0A  d9 fe                    fsin
  010E0C  d9 cb                    fxch    st(3)
  010E0E  d9 5c 24 74              fstp    [esp+90h+var_1C]
  010E12  d9 94 24 80 00 00 00     fst     [esp+90h+var_10]
  010E19  d9 e0                    fchs
  010E1B  d8 4c 24 78              fmul    [esp+90h+var_18]
  010E1F  d8 0b                    fmul    dword ptr [ebx]
  010E21  d9 44 24 74              fld     [esp+90h+var_1C]
  010E25  d8 4b 04                 fmul    dword ptr [ebx+4]
  010E28  de c1                    faddp   st(1), st
  010E2A  d9 84 24 80 00 00 00     fld     [esp+90h+var_10]
  010E31  d8 4c 24 7c              fmul    [esp+90h+var_14]
  010E35  d8 4b 08                 fmul    dword ptr [ebx+8]
  010E38  de c1                    faddp   st(1), st
  010E3A  d9 44 24 78              fld     [esp+90h+var_18]
  010E3E  d8 4b 08                 fmul    dword ptr [ebx+8]
  010E41  d9 44 24 7c              fld     [esp+90h+var_14]
  010E45  d8 0b                    fmul    dword ptr [ebx]
  010E47  de c1                    faddp   st(1), st
  010E49  d9 c9                    fxch    st(1)
  010E4B  e8 47 c1 00 00           call    IF@DATAN2; atan387
  010E50  d9 e0                    fchs
  010E52  d9 c0                    fld     st
  010E54  d9 ff                    fcos
  010E56  d9 c9                    fxch    st(1)
  010E58  d9 fe                    fsin
  010E5A  d9 cd                    fxch    st(5)
  010E5C  d9 54 24 78              fst     [esp+90h+var_18]
  010E60  d9 cb                    fxch    st(3)
  010E62  d9 9c 24 80 00 00 00     fstp    [esp+90h+var_10]
  010E69  d9 ca                    fxch    st(2)
  010E6B  d8 8c 24 80 00 00 00     fmul    [esp+90h+var_10]
  010E72  d9 ca                    fxch    st(2)
  010E74  d9 5c 24 70              fstp    [esp+90h+var_20]
  010E78  d9 c1                    fld     st(1)
  010E7A  d8 4c 24 70              fmul    [esp+90h+var_20]
  010E7E  d9 cc                    fxch    st(4)
  010E80  d9 5c 24 6c              fstp    [esp+90h+var_24]
  010E84  d9 c9                    fxch    st(1)
  010E86  d8 4c 24 6c              fmul    [esp+90h+var_24]
  010E8A  d9 ca                    fxch    st(2)
  010E8C  d9 54 24 7c              fst     [esp+90h+var_14]
  010E90  d8 4c 24 6c              fmul    [esp+90h+var_24]
  010E94  d9 c9                    fxch    st(1)
  010E96  d9 5c 24 74              fstp    [esp+90h+var_1C]
  010E9A  d9 44 24 7c              fld     [esp+90h+var_14]
  010E9E  d8 4c 24 70              fmul    [esp+90h+var_20]
  010EA2  d9 c9                    fxch    st(1)
  010EA4  de e3                    fsubrp  st(3), st
  010EA6  de c1                    faddp   st(1), st
  010EA8  d9 c9                    fxch    st(1)
  010EAA  d9 5c 24 1c              fstp    [esp+90h+var_74]
  010EAE  d9 5c 24 18              fstp    [esp+90h+var_78]
  010EB2  d9 44 24 1c              fld     [esp+90h+var_74]
  010EB6  d8 0d 4c 26 04 00        fmul    flt_4264C
  010EBC  d9 44 24 18              fld     [esp+90h+var_78]
  010EC0  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  010EC6  d9 44 24 78              fld     [esp+90h+var_18]
  010ECA  d9 c0                    fld     st
  010ECC  d9 44 24 74              fld     [esp+90h+var_1C]
  010ED0  d9 c9                    fxch    st(1)
  010ED2  d8 c9                    fmul    st, st(1)
  010ED4  d9 cb                    fxch    st(3)
  010ED6  de c4                    faddp   st(4), st
  010ED8  d9 ca                    fxch    st(2)
  010EDA  d9 54 24 20              fst     [esp+90h+var_70]
  010EDE  d8 0d 50 26 04 00        fmul    flt_42650
  010EE4  de c3                    faddp   st(3), st
  010EE6  d9 42 0c                 fld     dword ptr [edx+0Ch]
  010EE9  d9 cb                    fxch    st(3)
  010EEB  d9 5c 24 30              fstp    [esp+90h+var_60]
  010EEF  d9 ca                    fxch    st(2)
  010EF1  d8 64 24 30              fsub    [esp+90h+var_60]
  010EF5  d9 e1                    fabs
  010EF7  d9 44 24 7c              fld     [esp+90h+var_14]
  010EFB  d8 8c 24 80 00 00 00     fmul    [esp+90h+var_10]
  010F02  d9 c0                    fld     st
  010F04  d9 44 24 6c              fld     [esp+90h+var_24]
  010F08  d9 c9                    fxch    st(1)
  010F0A  d8 c9                    fmul    st, st(1)
  010F0C  d9 ca                    fxch    st(2)
  010F0E  d8 4c 24 70              fmul    [esp+90h+var_20]
  010F12  d9 cd                    fxch    st(5)
  010F14  d9 e0                    fchs
  010F16  d9 c0                    fld     st
  010F18  d8 4c 24 70              fmul    [esp+90h+var_20]
  010F1C  d9 c9                    fxch    st(1)
  010F1E  d8 ca                    fmul    st, st(2)
  010F20  d9 c9                    fxch    st(1)
  010F22  de c3                    faddp   st(3), st
  010F24  d9 c4                    fld     st(4)
  010F26  d8 4c 24 70              fmul    [esp+90h+var_20]
  010F2A  d9 c9                    fxch    st(1)
  010F2C  de e6                    fsubrp  st(6), st
  010F2E  d9 ca                    fxch    st(2)
  010F30  d9 1c 24                 fstp    [esp+90h+var_90]
  010F33  d9 44 24 7c              fld     [esp+90h+var_14]
  010F37  d8 cc                    fmul    st, st(4)
  010F39  d9 cd                    fxch    st(5)
  010F3B  d9 5c 24 04              fstp    [esp+90h+var_8C]
  010F3F  d9 44 24 1c              fld     [esp+90h+var_74]
  010F43  d8 0d 58 26 04 00        fmul    flt_42658
  010F49  d9 44 24 1c              fld     [esp+90h+var_74]
  010F4D  d8 0d 64 26 04 00        fmul    flt_42664
  010F53  d9 cb                    fxch    st(3)
  010F55  d9 5c 24 40              fstp    [esp+90h+var_50]
  010F59  d9 cc                    fxch    st(4)
  010F5B  d9 e0                    fchs
  010F5D  de c9                    fmulp   st(1), st
  010F5F  d9 cc                    fxch    st(4)
  010F61  d9 5c 24 08              fstp    [esp+90h+var_88]
  010F65  d9 44 24 40              fld     [esp+90h+var_50]
  010F69  d8 0d 4c 26 04 00        fmul    flt_4264C
  010F6F  d9 cc                    fxch    st(4)
  010F71  d9 54 24 3c              fst     [esp+90h+var_54]
  010F75  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  010F7B  d9 44 24 18              fld     [esp+90h+var_78]
  010F7F  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  010F85  d9 c9                    fxch    st(1)
  010F87  de c5                    faddp   st(5), st
  010F89  8b 9c 24 80 00 00 00     mov     ebx, [esp+90h+var_10]
  010F90  d9 84 24 80 00 00 00     fld     [esp+90h+var_10]
  010F97  d8 0d 50 26 04 00        fmul    flt_42650
  010F9D  d9 44 24 04              fld     [esp+90h+var_8C]
  010FA1  d9 c9                    fxch    st(1)
  010FA3  de c6                    faddp   st(6), st
  010FA5  d8 0d 4c 26 04 00        fmul    flt_4264C
  010FAB  d9 cd                    fxch    st(5)
  010FAD  d9 5c 24 34              fstp    [esp+90h+var_5C]
  010FB1  d9 04 24                 fld     [esp+90h+var_90]
  010FB4  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  010FBA  d9 44 24 40              fld     [esp+90h+var_50]
  010FBE  d8 0d 58 26 04 00        fmul    flt_42658
  010FC4  d9 c9                    fxch    st(1)
  010FC6  de c6                    faddp   st(6), st
  010FC8  d9 c9                    fxch    st(1)
  010FCA  de c4                    faddp   st(4), st
  010FCC  d9 44 24 08              fld     [esp+90h+var_88]
  010FD0  d8 0d 50 26 04 00        fmul    flt_42650
  010FD6  d9 44 24 20              fld     [esp+90h+var_70]
  010FDA  d8 0d 5c 26 04 00        fmul    flt_4265C
  010FE0  d9 c9                    fxch    st(1)
  010FE2  de c6                    faddp   st(6), st
  010FE4  d9 44 24 3c              fld     [esp+90h+var_54]
  010FE8  d9 c9                    fxch    st(1)
  010FEA  de c5                    faddp   st(5), st
  010FEC  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  010FF2  d9 cc                    fxch    st(4)
  010FF4  d9 5c 24 0c              fstp    [esp+90h+var_84]
  010FF8  d9 44 24 18              fld     [esp+90h+var_78]
  010FFC  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  011002  d9 cc                    fxch    st(4)
  011004  de c1                    faddp   st(1), st
  011006  89 5c 24 44              mov     [esp+90h+var_4C], ebx
  01100A  d9 84 24 80 00 00 00     fld     [esp+90h+var_10]
  011011  d8 0d 5c 26 04 00        fmul    flt_4265C
  011017  d9 44 24 04              fld     [esp+90h+var_8C]
  01101B  d9 c9                    fxch    st(1)
  01101D  de c2                    faddp   st(2), st
  01101F  d8 0d 58 26 04 00        fmul    flt_42658
  011025  d9 c9                    fxch    st(1)
  011027  d9 5c 24 10              fstp    [esp+90h+var_80]
  01102B  d9 04 24                 fld     [esp+90h+var_90]
  01102E  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  011034  d9 44 24 40              fld     [esp+90h+var_50]
  011038  d8 0d 64 26 04 00        fmul    flt_42664
  01103E  d9 c9                    fxch    st(1)
  011040  de c2                    faddp   st(2), st
  011042  d9 cc                    fxch    st(4)
  011044  de c2                    faddp   st(2), st
  011046  d9 44 24 08              fld     [esp+90h+var_88]
  01104A  d8 0d 5c 26 04 00        fmul    flt_4265C
  011050  d9 44 24 20              fld     [esp+90h+var_70]
  011054  d8 0d 68 26 04 00        fmul    flt_42668
  01105A  d9 c9                    fxch    st(1)
  01105C  de c2                    faddp   st(2), st
  01105E  d9 44 24 3c              fld     [esp+90h+var_54]
  011062  d9 c9                    fxch    st(1)
  011064  de c3                    faddp   st(3), st
  011066  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  01106C  d9 ca                    fxch    st(2)
  01106E  d9 5c 24 24              fstp    [esp+90h+var_6C]
  011072  d9 44 24 04              fld     [esp+90h+var_8C]
  011076  d8 0d 64 26 04 00        fmul    flt_42664
  01107C  d9 ca                    fxch    st(2)
  01107E  de c4                    faddp   st(4), st
  011080  d9 04 24                 fld     [esp+90h+var_90]
  011083  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  011089  d9 84 24 80 00 00 00     fld     [esp+90h+var_10]
  011090  d8 0d 68 26 04 00        fmul    flt_42668
  011096  d9 c9                    fxch    st(1)
  011098  de c3                    faddp   st(3), st
  01109A  de c4                    faddp   st(4), st
  01109C  d9 44 24 08              fld     [esp+90h+var_88]
  0110A0  d8 0d 68 26 04 00        fmul    flt_42668
  0110A6  d9 cc                    fxch    st(4)
  0110A8  d9 5c 24 28              fstp    [esp+90h+var_68]
  0110AC  d9 cb                    fxch    st(3)
  0110AE  de c1                    faddp   st(1), st
  0110B0  d9 cb                    fxch    st(3)
  0110B2  d9 5c 24 38              fstp    [esp+90h+var_58]
  0110B6  d9 c9                    fxch    st(1)
  0110B8  d9 5c 24 14              fstp    [esp+90h+var_7C]
  0110BC  d9 c9                    fxch    st(1)
  0110BE  d9 5c 24 2c              fstp    [esp+90h+var_64]
  0110C2  dc 1d 95 00 04 00        fcomp   dbl_40095
  0110C8  df e0                    fnstsw  ax
  0110CA  9e                       sahf
  0110CB  0f 83 a8 00 00 00        jnb     loc_11179
  0110D1  d9 42 10                 fld     dword ptr [edx+10h]
  0110D4  d8 64 24 34              fsub    [esp+90h+var_5C]
  0110D8  d9 e1                    fabs
  0110DA  dc 1d 95 00 04 00        fcomp   dbl_40095
  0110E0  df e0                    fnstsw  ax
  0110E2  9e                       sahf
  0110E3  0f 83 90 00 00 00        jnb     loc_11179
  0110E9  d9 42 14                 fld     dword ptr [edx+14h]
  0110EC  d8 64 24 38              fsub    [esp+90h+var_58]
  0110F0  d9 e1                    fabs
  0110F2  dc 1d 95 00 04 00        fcomp   dbl_40095
  0110F8  df e0                    fnstsw  ax
  0110FA  9e                       sahf
  0110FB  0f 83 78 00 00 00        jnb     loc_11179
  011101  d9 42 18                 fld     dword ptr [edx+18h]
  011104  d8 64 24 0c              fsub    [esp+90h+var_84]
  011108  d9 e1                    fabs
  01110A  dc 1d 95 00 04 00        fcomp   dbl_40095
  011110  df e0                    fnstsw  ax
  011112  9e                       sahf
  011113  73 64                    jnb     short loc_11179
  011115  d9 42 1c                 fld     dword ptr [edx+1Ch]
  011118  d8 64 24 10              fsub    [esp+90h+var_80]
  01111C  d9 e1                    fabs
  01111E  dc 1d 95 00 04 00        fcomp   dbl_40095
  011124  df e0                    fnstsw  ax
  011126  9e                       sahf
  011127  73 50                    jnb     short loc_11179
  011129  d9 42 20                 fld     dword ptr [edx+20h]
  01112C  d8 64 24 14              fsub    [esp+90h+var_7C]
  011130  d9 e1                    fabs
  011132  dc 1d 95 00 04 00        fcomp   dbl_40095
  011138  df e0                    fnstsw  ax
  01113A  9e                       sahf
  01113B  73 3c                    jnb     short loc_11179
  01113D  d9 42 24                 fld     dword ptr [edx+24h]
  011140  d8 64 24 24              fsub    [esp+90h+var_6C]
  011144  d9 e1                    fabs
  011146  dc 1d 95 00 04 00        fcomp   dbl_40095
  01114C  df e0                    fnstsw  ax
  01114E  9e                       sahf
  01114F  73 28                    jnb     short loc_11179
  011151  d9 42 28                 fld     dword ptr [edx+28h]
  011154  d8 64 24 28              fsub    [esp+90h+var_68]
  011158  d9 e1                    fabs
  01115A  dc 1d 95 00 04 00        fcomp   dbl_40095
  011160  df e0                    fnstsw  ax
  011162  9e                       sahf
  011163  73 14                    jnb     short loc_11179
  011165  d9 42 2c                 fld     dword ptr [edx+2Ch]
  011168  d8 64 24 2c              fsub    [esp+90h+var_64]
  01116C  d9 e1                    fabs
  01116E  dc 1d 95 00 04 00        fcomp   dbl_40095
  011174  df e0                    fnstsw  ax
  011176  9e                       sahf
  011177  72 17                    jb      short loc_11190
  011179  68 88 00 04 00           push    (offset aGoddamnit+2); "\n goddamnit!"
  01117E  e8 ec bd 00 00           call    printf_; printf
  011183  83 c4 04                 add     esp, 4
  011186  b8 92 27 04 00           mov     eax, offset unk_42792
  01118B  e8 28 be 00 00           call    fflush_; fflush
  011190  81 c4 84 00 00 00        add     esp, 84h
  011196  5a                       pop     edx
  011197  59                       pop     ecx
  011198  5b                       pop     ebx
  011199  c3                       retn
  01119A  8b c0                    mov     eax, eax

TransformComponentArray_:  ; 1119C
  01119C  53                       push    ebx
  01119D  83 ec 04                 sub     esp, 4
  0111A0  89 d3                    mov     ebx, edx
  0111A2  31 d2                    xor     edx, edx
  0111A4  85 db                    test    ebx, ebx
  0111A6  7e 39                    jle     short loc_111E1
  0111A8  d9 44 24 10              fld     [esp+8+arg_4]
  0111AC  d9 44 24 14              fld     [esp+8+arg_8]
  0111B0  d9 44 24 18              fld     [esp+8+arg_C]
  0111B4  d9 44 24 0c              fld     [esp+8+arg_0]
  0111B8  d9 00                    fld     dword ptr [eax]
  0111BA  d8 e2                    fsub    st, st(2)
  0111BC  d9 c9                    fxch    st(1)
  0111BE  d8 c9                    fmul    st, st(1)
  0111C0  d9 c4                    fld     st(4)
  0111C2  d8 ca                    fmul    st, st(2)
  0111C4  d9 c4                    fld     st(4)
  0111C6  de cb                    fmulp   st(3), st
  0111C8  83 c0 10                 add     eax, 10h
  0111CB  42                       inc     edx
  0111CC  d9 c9                    fxch    st(1)
  0111CE  d9 58 f4                 fstp    dword ptr [eax-0Ch]
  0111D1  d9 58 f8                 fstp    dword ptr [eax-8]
  0111D4  d9 58 fc                 fstp    dword ptr [eax-4]
  0111D7  39 da                    cmp     edx, ebx
  0111D9  7c d9                    jl      short loc_111B4
  0111DB  dd d8                    fstp    st
  0111DD  dd d8                    fstp    st
  0111DF  dd d8                    fstp    st
  0111E1  83 c4 04                 add     esp, 4
  0111E4  5b                       pop     ebx
  0111E5  c2 10 00                 retn    10h

TransformVertices_:  ; 111E8
  0111E8  53                       push    ebx
  0111E9  51                       push    ecx
  0111EA  56                       push    esi
  0111EB  57                       push    edi
  0111EC  55                       push    ebp
  0111ED  83 ec 70                 sub     esp, 70h
  0111F0  89 c5                    mov     ebp, eax
  0111F2  89 d1                    mov     ecx, edx
  0111F4  8b 42 0c                 mov     eax, [edx+0Ch]
  0111F7  89 44 24 14              mov     [esp+84h+var_70], eax
  0111FB  8b 42 10                 mov     eax, [edx+10h]
  0111FE  89 44 24 28              mov     [esp+84h+var_5C], eax
  011202  8b 42 14                 mov     eax, [edx+14h]
  011205  89 44 24 34              mov     [esp+84h+var_50], eax
  011209  8b 42 18                 mov     eax, [edx+18h]
  01120C  89 44 24 10              mov     [esp+84h+var_74], eax
  011210  8b 42 1c                 mov     eax, [edx+1Ch]
  011213  89 44 24 24              mov     [esp+84h+var_60], eax
  011217  8b 42 20                 mov     eax, [edx+20h]
  01121A  89 44 24 30              mov     [esp+84h+var_54], eax
  01121E  8b 42 24                 mov     eax, [edx+24h]
  011221  89 44 24 0c              mov     [esp+84h+var_78], eax
  011225  8b 42 28                 mov     eax, [edx+28h]
  011228  89 44 24 2c              mov     [esp+84h+var_58], eax
  01122C  8b 42 2c                 mov     eax, [edx+2Ch]
  01122F  8b 52 60                 mov     edx, [edx+60h]
  011232  89 54 24 6c              mov     [esp+84h+var_18], edx
  011236  8b 54 24 14              mov     edx, [esp+84h+var_70]
  01123A  8b 75 14                 mov     esi, [ebp+14h]
  01123D  89 54 24 68              mov     [esp+84h+var_1C], edx
  011241  8b 54 24 10              mov     edx, [esp+84h+var_74]
  011245  89 f3                    mov     ebx, esi
  011247  89 54 24 4c              mov     [esp+84h+var_38], edx
  01124B  8b 54 24 0c              mov     edx, [esp+84h+var_78]
  01124F  89 44 24 38              mov     [esp+84h+var_4C], eax
  011253  89 54 24 58              mov     [esp+84h+var_2C], edx
  011257  8b 54 24 6c              mov     edx, [esp+84h+var_18]
  01125B  8b 45 20                 mov     eax, [ebp+20h]
  01125E  89 54 24 60              mov     [esp+84h+var_24], edx
  011262  31 d2                    xor     edx, edx
  011264  85 f6                    test    esi, esi
  011266  7e 39                    jle     short loc_112A1
  011268  d9 44 24 4c              fld     [esp+84h+var_38]
  01126C  d9 44 24 58              fld     [esp+84h+var_2C]
  011270  d9 44 24 60              fld     [esp+84h+var_24]
  011274  d9 44 24 68              fld     [esp+84h+var_1C]
  011278  d9 00                    fld     dword ptr [eax]
  01127A  d8 e2                    fsub    st, st(2)
  01127C  d9 c9                    fxch    st(1)
  01127E  d8 c9                    fmul    st, st(1)
  011280  d9 c4                    fld     st(4)
  011282  d8 ca                    fmul    st, st(2)
  011284  d9 c4                    fld     st(4)
  011286  de cb                    fmulp   st(3), st
  011288  83 c0 10                 add     eax, 10h
  01128B  42                       inc     edx
  01128C  d9 c9                    fxch    st(1)
  01128E  d9 58 f4                 fstp    dword ptr [eax-0Ch]
  011291  d9 58 f8                 fstp    dword ptr [eax-8]
  011294  d9 58 fc                 fstp    dword ptr [eax-4]
  011297  39 da                    cmp     edx, ebx
  011299  7c d9                    jl      short loc_11274
  01129B  dd d8                    fstp    st
  01129D  dd d8                    fstp    st
  01129F  dd d8                    fstp    st
  0112A1  8b 51 64                 mov     edx, [ecx+64h]
  0112A4  89 54 24 6c              mov     [esp+84h+var_18], edx
  0112A8  8b 54 24 28              mov     edx, [esp+84h+var_5C]
  0112AC  89 54 24 64              mov     [esp+84h+var_20], edx
  0112B0  8b 54 24 24              mov     edx, [esp+84h+var_60]
  0112B4  8b 75 18                 mov     esi, [ebp+18h]
  0112B7  89 54 24 48              mov     [esp+84h+var_3C], edx
  0112BB  8b 54 24 2c              mov     edx, [esp+84h+var_58]
  0112BF  8b 45 24                 mov     eax, [ebp+24h]
  0112C2  89 54 24 44              mov     [esp+84h+var_40], edx
  0112C6  8b 54 24 6c              mov     edx, [esp+84h+var_18]
  0112CA  89 f3                    mov     ebx, esi
  0112CC  89 54 24 54              mov     [esp+84h+var_30], edx
  0112D0  31 d2                    xor     edx, edx
  0112D2  85 f6                    test    esi, esi
  0112D4  7e 39                    jle     short loc_1130F
  0112D6  d9 44 24 48              fld     [esp+84h+var_3C]
  0112DA  d9 44 24 44              fld     [esp+84h+var_40]
  0112DE  d9 44 24 54              fld     [esp+84h+var_30]
  0112E2  d9 44 24 64              fld     [esp+84h+var_20]
  0112E6  d9 00                    fld     dword ptr [eax]
  0112E8  d8 e2                    fsub    st, st(2)
  0112EA  d9 c9                    fxch    st(1)
  0112EC  d8 c9                    fmul    st, st(1)
  0112EE  d9 c4                    fld     st(4)
  0112F0  d8 ca                    fmul    st, st(2)
  0112F2  d9 c4                    fld     st(4)
  0112F4  de cb                    fmulp   st(3), st
  0112F6  83 c0 10                 add     eax, 10h
  0112F9  42                       inc     edx
  0112FA  d9 c9                    fxch    st(1)
  0112FC  d9 58 f4                 fstp    dword ptr [eax-0Ch]
  0112FF  d9 58 f8                 fstp    dword ptr [eax-8]
  011302  d9 58 fc                 fstp    dword ptr [eax-4]
  011305  39 da                    cmp     edx, ebx
  011307  7c d9                    jl      short loc_112E2
  011309  dd d8                    fstp    st
  01130B  dd d8                    fstp    st
  01130D  dd d8                    fstp    st
  01130F  8b 51 68                 mov     edx, [ecx+68h]
  011312  89 54 24 6c              mov     [esp+84h+var_18], edx
  011316  8b 54 24 34              mov     edx, [esp+84h+var_50]
  01131A  89 54 24 3c              mov     [esp+84h+var_48], edx
  01131E  8b 54 24 30              mov     edx, [esp+84h+var_54]
  011322  8b 75 1c                 mov     esi, [ebp+1Ch]
  011325  89 54 24 5c              mov     [esp+84h+var_28], edx
  011329  8b 54 24 38              mov     edx, [esp+84h+var_4C]
  01132D  8b 45 28                 mov     eax, [ebp+28h]
  011330  89 54 24 40              mov     [esp+84h+var_44], edx
  011334  8b 54 24 6c              mov     edx, [esp+84h+var_18]
  011338  89 f3                    mov     ebx, esi
  01133A  89 54 24 50              mov     [esp+84h+var_34], edx
  01133E  31 d2                    xor     edx, edx
  011340  85 f6                    test    esi, esi
  011342  7e 39                    jle     short loc_1137D
  011344  d9 44 24 5c              fld     [esp+84h+var_28]
  011348  d9 44 24 40              fld     [esp+84h+var_44]
  01134C  d9 44 24 50              fld     [esp+84h+var_34]
  011350  d9 44 24 3c              fld     [esp+84h+var_48]
  011354  d9 00                    fld     dword ptr [eax]
  011356  d8 e2                    fsub    st, st(2)
  011358  d9 c9                    fxch    st(1)
  01135A  d8 c9                    fmul    st, st(1)
  01135C  d9 c4                    fld     st(4)
  01135E  d8 ca                    fmul    st, st(2)
  011360  d9 c4                    fld     st(4)
  011362  de cb                    fmulp   st(3), st
  011364  83 c0 10                 add     eax, 10h
  011367  42                       inc     edx
  011368  d9 c9                    fxch    st(1)
  01136A  d9 58 f4                 fstp    dword ptr [eax-0Ch]
  01136D  d9 58 f8                 fstp    dword ptr [eax-8]
  011370  d9 58 fc                 fstp    dword ptr [eax-4]
  011373  39 da                    cmp     edx, ebx
  011375  7c d9                    jl      short loc_11350
  011377  dd d8                    fstp    st
  011379  dd d8                    fstp    st
  01137B  dd d8                    fstp    st
  01137D  8b 55 34                 mov     edx, [ebp+34h]
  011380  8b 5d 04                 mov     ebx, [ebp+4]
  011383  8b 45 38                 mov     eax, [ebp+38h]
  011386  31 ff                    xor     edi, edi
  011388  85 db                    test    ebx, ebx
  01138A  7e 65                    jle     short loc_113F1
  01138C  8b 1a                    mov     ebx, [edx]
  01138E  8b 72 04                 mov     esi, [edx+4]
  011391  8b 4a 08                 mov     ecx, [edx+8]
  011394  d9 43 04                 fld     dword ptr [ebx+4]
  011397  d9 43 08                 fld     dword ptr [ebx+8]
  01139A  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  01139D  d9 ca                    fxch    st(2)
  01139F  d8 46 04                 fadd    dword ptr [esi+4]
  0113A2  d9 c9                    fxch    st(1)
  0113A4  d8 46 08                 fadd    dword ptr [esi+8]
  0113A7  d9 ca                    fxch    st(2)
  0113A9  d8 46 0c                 fadd    dword ptr [esi+0Ch]
  0113AC  d9 c9                    fxch    st(1)
  0113AE  d8 41 04                 fadd    dword ptr [ecx+4]
  0113B1  d9 ca                    fxch    st(2)
  0113B3  d8 41 08                 fadd    dword ptr [ecx+8]
  0113B6  d9 c9                    fxch    st(1)
  0113B8  d8 41 0c                 fadd    dword ptr [ecx+0Ch]
  0113BB  d9 ca                    fxch    st(2)
  0113BD  d9 5c 24 08              fstp    [esp+84h+var_7C]
  0113C1  c7 40 18 00 00 00 00     mov     dword ptr [eax+18h], 0
  0113C8  8b 5c 24 08              mov     ebx, [esp+84h+var_7C]
  0113CC  d9 5c 24 04              fstp    [esp+84h+var_80]
  0113D0  89 58 0c                 mov     [eax+0Ch], ebx
  0113D3  8b 5c 24 04              mov     ebx, [esp+84h+var_80]
  0113D7  d9 1c 24                 fstp    [esp+84h+var_84]
  0113DA  89 58 10                 mov     [eax+10h], ebx
  0113DD  8b 1c 24                 mov     ebx, [esp+84h+var_84]
  0113E0  83 c2 0c                 add     edx, 0Ch
  0113E3  89 58 14                 mov     [eax+14h], ebx
  0113E6  47                       inc     edi
  0113E7  8b 4d 04                 mov     ecx, [ebp+4]
  0113EA  83 c0 20                 add     eax, 20h ; ' '
  0113ED  39 cf                    cmp     edi, ecx
  0113EF  7c 9b                    jl      short loc_1138C
  0113F1  83 c4 70                 add     esp, 70h
  0113F4  5d                       pop     ebp
  0113F5  5f                       pop     edi
  0113F6  5e                       pop     esi
  0113F7  59                       pop     ecx
  0113F8  5b                       pop     ebx
  0113F9  c3                       retn
  0113FA  8b c0                    mov     eax, eax

MouseFunction_:  ; 113FC
  0113FC  53                       push    ebx
  0113FD  51                       push    ecx
  0113FE  56                       push    esi
  0113FF  57                       push    edi
  011400  55                       push    ebp
  011401  89 e5                    mov     ebp, esp
  011403  83 ec 38                 sub     esp, 38h
  011406  83 e4 f8                 and     esp, 0FFFFFFF8h
  011409  89 c6                    mov     esi, eax
  01140B  89 d7                    mov     edi, edx
  01140D  8d 54 24 28              lea     edx, [esp+38h+var_14+4]
  011411  8d 44 24 24              lea     eax, [esp+38h+var_14]
  011415  e8 92 ad 00 00           call    MOUSE_GetPosition_; P:\LIBMACT\vidmsdos.c
  01141A  e8 05 ae 00 00           call    MOUSE_GetButtons_; P:\LIBMACT\vidmsdos.c
  01141F  89 c2                    mov     edx, eax
  011421  8b 44 24 24              mov     eax, dword ptr [esp+38h+var_14]
  011425  2d a0 00 00 00           sub     eax, 0A0h
  01142A  89 44 24 30              mov     [esp+38h+var_8], eax
  01142E  8b 44 24 28              mov     eax, dword ptr [esp+38h+var_14+4]
  011432  83 e8 64                 sub     eax, 64h ; 'd'
  011435  db 44 24 30              fild    [esp+38h+var_8]
  011439  89 44 24 30              mov     [esp+38h+var_8], eax
  01143D  d9 5c 24 2c              fstp    [esp+38h+var_C]
  011441  db 44 24 30              fild    [esp+38h+var_8]
  011445  8b 44 24 2c              mov     eax, [esp+38h+var_C]
  011449  d9 5c 24 34              fstp    [esp+38h+var_4]
  01144D  89 44 24 18              mov     [esp+38h+var_20], eax
  011451  8b 44 24 34              mov     eax, [esp+38h+var_4]
  011455  89 44 24 1c              mov     [esp+38h+var_1C], eax
  011459  8b 86 84 00 00 00        mov     eax, [esi+84h]
  01145F  89 44 24 20              mov     [esp+38h+var_18], eax
  011463  d9 46 34                 fld     dword ptr [esi+34h]
  011466  d8 4c 24 34              fmul    [esp+38h+var_4]
  01146A  d9 46 30                 fld     dword ptr [esi+30h]
  01146D  d8 4c 24 2c              fmul    [esp+38h+var_C]
  011471  de c1                    faddp   st(1), st
  011473  d9 46 38                 fld     dword ptr [esi+38h]
  011476  d8 4c 24 20              fmul    [esp+38h+var_18]
  01147A  de c1                    faddp   st(1), st
  01147C  d9 5c 24 0c              fstp    [esp+38h+var_2C]
  011480  d9 46 40                 fld     dword ptr [esi+40h]
  011483  d8 4c 24 34              fmul    [esp+38h+var_4]
  011487  d9 46 3c                 fld     dword ptr [esi+3Ch]
  01148A  d8 4c 24 2c              fmul    [esp+38h+var_C]
  01148E  de c1                    faddp   st(1), st
  011490  d9 46 44                 fld     dword ptr [esi+44h]
  011493  d8 4c 24 20              fmul    [esp+38h+var_18]
  011497  de c1                    faddp   st(1), st
  011499  d9 5c 24 10              fstp    [esp+38h+var_28]
  01149D  d9 46 4c                 fld     dword ptr [esi+4Ch]
  0114A0  d8 4c 24 34              fmul    [esp+38h+var_4]
  0114A4  d9 46 48                 fld     dword ptr [esi+48h]
  0114A7  d8 4c 24 2c              fmul    [esp+38h+var_C]
  0114AB  de c1                    faddp   st(1), st
  0114AD  d9 46 50                 fld     dword ptr [esi+50h]
  0114B0  d8 4c 24 20              fmul    [esp+38h+var_18]
  0114B4  de c1                    faddp   st(1), st
  0114B6  8d 44 24 18              lea     eax, [esp+38h+var_20]
  0114BA  d9 5c 24 14              fstp    [esp+38h+var_24]
  0114BE  e8 5d 61 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  0114C3  8b 46 60                 mov     eax, [esi+60h]
  0114C6  89 04 24                 mov     [esp+38h+var_38], eax
  0114C9  8b 46 64                 mov     eax, [esi+64h]
  0114CC  89 44 24 04              mov     [esp+38h+var_34], eax
  0114D0  8b 46 68                 mov     eax, [esi+68h]
  0114D3  89 44 24 08              mov     [esp+38h+var_30], eax
  0114D7  f6 c2 01                 test    dl, 1
  0114DA  74 42                    jz      short loc_1151E
  0114DC  d9 44 24 14              fld     [esp+38h+var_24]
  0114E0  83 ec 08                 sub     esp, 8
  0114E3  dd 1c 24                 fstp    [esp+40h+var_40]
  0114E6  d9 44 24 18              fld     [esp+40h+var_28]
  0114EA  83 ec 08                 sub     esp, 8
  0114ED  dd 1c 24                 fstp    [esp+48h+var_48]
  0114F0  d9 44 24 1c              fld     [esp+48h+var_2C]
  0114F4  83 ec 08                 sub     esp, 8
  0114F7  dd 1c 24                 fstp    [esp+50h+var_50]
  0114FA  68 a0 00 04 00           push    (offset aRayxFRayyFRayz+3); " rayx %f rayy %f rayz %f\n"
  0114FF  e8 68 64 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  011504  83 c4 1c                 add     esp, 1Ch
  011507  8b 54 24 28              mov     edx, dword ptr [esp+38h+var_14+4]
  01150B  52                       push    edx
  01150C  8b 5c 24 28              mov     ebx, dword ptr [esp+3Ch+var_14]
  011510  53                       push    ebx
  011511  68 bc 00 04 00           push    offset aXLdYLd; "x %ld y %ld\n"
  011516  e8 51 64 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  01151B  83 c4 0c                 add     esp, 0Ch
  01151E  be ec 78 ad 60           mov     esi, 60AD78ECh
  011523  8d 5c 24 0c              lea     ebx, [esp+38h+var_2C]
  011527  89 e2                    mov     edx, esp
  011529  31 c9                    xor     ecx, ecx
  01152B  89 f8                    mov     eax, edi
  01152D  89 0d 78 24 0d 00        mov     __blocker, ecx; D:\SOURCE\PREY\engine.c
  011533  89 35 6c 24 0d 00        mov     __mint, esi; D:\SOURCE\PREY\engine.c
  011539  e8 4e 00 00 00           call    PolygonRayHit_; D:\SOURCE\PREY\engine.c
  01153E  83 3d 78 24 0d 00 00     cmp     __blocker, 0; D:\SOURCE\PREY\engine.c
  011545  74 3c                    jz      short loc_11583
  011547  31 f6                    xor     esi, esi
  011549  31 ff                    xor     edi, edi
  01154B  eb 2c                    jmp     short loc_11579
  01154D  8b 40 08                 mov     eax, [eax+8]
  011550  8b 04 06                 mov     eax, [esi+eax]
  011553  8b 58 18                 mov     ebx, [eax+18h]
  011556  85 db                    test    ebx, ebx
  011558  74 1b                    jz      short loc_11575
  01155A  b9 19 00 00 00           mov     ecx, 19h
  01155F  8b 53 06                 mov     edx, [ebx+6]
  011562  8b 43 02                 mov     eax, [ebx+2]
  011565  bb 05 00 00 00           mov     ebx, 5
  01156A  c1 fa 10                 sar     edx, 10h
  01156D  c1 f8 10                 sar     eax, 10h
  011570  e8 57 0f 00 00           call    DrawBox_; D:\SOURCE\PREY\engine.c
  011575  47                       inc     edi
  011576  83 c6 04                 add     esi, 4
  011579  a1 78 24 0d 00           mov     eax, __blocker; D:\SOURCE\PREY\engine.c
  01157E  3b 78 04                 cmp     edi, [eax+4]
  011581  7c ca                    jl      short loc_1154D
  011583  89 ec                    mov     esp, ebp
  011585  5d                       pop     ebp
  011586  5f                       pop     edi
  011587  5e                       pop     esi
  011588  59                       pop     ecx
  011589  5b                       pop     ebx
  01158A  c3                       retn
  01158B  90                       nop

PolygonRayHit_:  ; 1158C
  01158C  51                       push    ecx
  01158D  56                       push    esi
  01158E  57                       push    edi
  01158F  55                       push    ebp
  011590  83 ec 24                 sub     esp, 24h
  011593  89 c5                    mov     ebp, eax
  011595  89 d6                    mov     esi, edx
  011597  89 df                    mov     edi, ebx
  011599  85 c0                    test    eax, eax
  01159B  0f 84 45 01 00 00        jz      loc_116E6
  0115A1  8b 40 18                 mov     eax, [eax+18h]
  0115A4  89 44 24 0c              mov     [esp+34h+var_28], eax
  0115A8  8b 45 1c                 mov     eax, [ebp+1Ch]
  0115AB  89 44 24 10              mov     [esp+34h+var_24], eax
  0115AF  8b 45 20                 mov     eax, [ebp+20h]
  0115B2  89 44 24 14              mov     [esp+34h+var_20], eax
  0115B6  d9 44 24 10              fld     [esp+34h+var_24]
  0115BA  d8 4a 04                 fmul    dword ptr [edx+4]
  0115BD  d9 44 24 10              fld     [esp+34h+var_24]
  0115C1  d8 4b 04                 fmul    dword ptr [ebx+4]
  0115C4  d9 44 24 0c              fld     [esp+34h+var_28]
  0115C8  d8 0a                    fmul    dword ptr [edx]
  0115CA  d9 44 24 0c              fld     [esp+34h+var_28]
  0115CE  d8 0b                    fmul    dword ptr [ebx]
  0115D0  d9 c9                    fxch    st(1)
  0115D2  de c3                    faddp   st(3), st
  0115D4  de c1                    faddp   st(1), st
  0115D6  d9 44 24 14              fld     [esp+34h+var_20]
  0115DA  d8 4a 08                 fmul    dword ptr [edx+8]
  0115DD  d9 44 24 14              fld     [esp+34h+var_20]
  0115E1  d8 4b 08                 fmul    dword ptr [ebx+8]
  0115E4  d9 c9                    fxch    st(1)
  0115E6  de c3                    faddp   st(3), st
  0115E8  de c1                    faddp   st(1), st
  0115EA  d9 c9                    fxch    st(1)
  0115EC  d8 45 24                 fadd    dword ptr [ebp+24h]
  0115EF  d9 c0                    fld     st
  0115F1  d9 e0                    fchs
  0115F3  de f2                    fdivrp  st(2), st
  0115F5  d9 c9                    fxch    st(1)
  0115F7  d9 54 24 20              fst     [esp+34h+var_14]
  0115FB  d8 0b                    fmul    dword ptr [ebx]
  0115FD  d8 02                    fadd    dword ptr [edx]
  0115FF  d9 44 24 20              fld     [esp+34h+var_14]
  011603  d9 c9                    fxch    st(1)
  011605  d9 1c 24                 fstp    [esp+34h+var_34]
  011608  d8 4b 04                 fmul    dword ptr [ebx+4]
  01160B  d8 42 04                 fadd    dword ptr [edx+4]
  01160E  d9 44 24 20              fld     [esp+34h+var_14]
  011612  d9 c9                    fxch    st(1)
  011614  d9 5c 24 04              fstp    [esp+34h+var_30]
  011618  d8 4b 08                 fmul    dword ptr [ebx+8]
  01161B  d8 42 08                 fadd    dword ptr [edx+8]
  01161E  d9 ee                    fldz
  011620  d9 c9                    fxch    st(1)
  011622  d9 5c 24 08              fstp    [esp+34h+var_2C]
  011626  de d9                    fcompp
  011628  df e0                    fnstsw  ax
  01162A  9e                       sahf
  01162B  73 50                    jnb     short loc_1167D
  01162D  8b 45 3c                 mov     eax, [ebp+3Ch]
  011630  e8 57 ff ff ff           call    PolygonRayHit_; D:\SOURCE\PREY\engine.c
  011635  d9 ee                    fldz
  011637  d8 5c 24 20              fcomp   [esp+34h+var_14]
  01163B  df e0                    fnstsw  ax
  01163D  9e                       sahf
  01163E  73 34                    jnb     short loc_11674
  011640  d9 44 24 20              fld     [esp+34h+var_14]
  011644  d8 1d 6c 24 0d 00        fcomp   __mint; D:\SOURCE\PREY\engine.c
  01164A  df e0                    fnstsw  ax
  01164C  9e                       sahf
  01164D  73 25                    jnb     short loc_11674
  01164F  8d 4c 24 0c              lea     ecx, [esp+34h+var_28]
  011653  89 e3                    mov     ebx, esp
  011655  0f bf 55 00              movsx   edx, word ptr [ebp+0]
  011659  8b 45 30                 mov     eax, [ebp+30h]
  01165C  e8 8f 00 00 00           call    NodeBlockingPoly_; D:\SOURCE\PREY\engine.c
  011661  85 c0                    test    eax, eax
  011663  74 0f                    jz      short loc_11674
  011665  8b 54 24 20              mov     edx, [esp+34h+var_14]
  011669  a3 78 24 0d 00           mov     __blocker, eax; D:\SOURCE\PREY\engine.c
  01166E  89 15 6c 24 0d 00        mov     __mint, edx; D:\SOURCE\PREY\engine.c
  011674  89 fb                    mov     ebx, edi
  011676  89 f2                    mov     edx, esi
  011678  8b 45 40                 mov     eax, [ebp+40h]
  01167B  eb 64                    jmp     short loc_116E1
  01167D  8b 45 40                 mov     eax, [ebp+40h]
  011680  e8 07 ff ff ff           call    PolygonRayHit_; D:\SOURCE\PREY\engine.c
  011685  d9 ee                    fldz
  011687  d8 5c 24 20              fcomp   [esp+34h+var_14]
  01168B  df e0                    fnstsw  ax
  01168D  9e                       sahf
  01168E  73 4a                    jnb     short loc_116DA
  011690  d9 44 24 20              fld     [esp+34h+var_14]
  011694  d8 1d 6c 24 0d 00        fcomp   __mint; D:\SOURCE\PREY\engine.c
  01169A  df e0                    fnstsw  ax
  01169C  9e                       sahf
  01169D  73 3b                    jnb     short loc_116DA
  01169F  68 00 00 80 bf           push    0BF800000h; float
  0116A4  8d 54 24 10              lea     edx, [esp+38h+var_28]
  0116A8  8d 44 24 10              lea     eax, [esp+38h+var_28]
  0116AC  8d 4c 24 10              lea     ecx, [esp+38h+var_28]
  0116B0  8d 5c 24 04              lea     ebx, [esp+38h+var_34]
  0116B4  e8 1f 5f 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  0116B9  8b 55 00                 mov     edx, [ebp+0]
  0116BC  8b 45 34                 mov     eax, [ebp+34h]
  0116BF  c1 fa 10                 sar     edx, 10h
  0116C2  e8 29 00 00 00           call    NodeBlockingPoly_; D:\SOURCE\PREY\engine.c
  0116C7  85 c0                    test    eax, eax
  0116C9  74 0f                    jz      short loc_116DA
  0116CB  8b 54 24 20              mov     edx, [esp+34h+var_14]
  0116CF  a3 78 24 0d 00           mov     __blocker, eax; D:\SOURCE\PREY\engine.c
  0116D4  89 15 6c 24 0d 00        mov     __mint, edx; D:\SOURCE\PREY\engine.c
  0116DA  89 fb                    mov     ebx, edi
  0116DC  89 f2                    mov     edx, esi
  0116DE  8b 45 3c                 mov     eax, [ebp+3Ch]
  0116E1  e8 a6 fe ff ff           call    PolygonRayHit_; D:\SOURCE\PREY\engine.c
  0116E6  83 c4 24                 add     esp, 24h
  0116E9  5d                       pop     ebp
  0116EA  5f                       pop     edi
  0116EB  5e                       pop     esi
  0116EC  59                       pop     ecx
  0116ED  c3                       retn
  0116EE  8b c0                    mov     eax, eax

NodeBlockingPoly_:  ; 116F0
  0116F0  56                       push    esi
  0116F1  57                       push    edi
  0116F2  55                       push    ebp
  0116F3  83 ec 40                 sub     esp, 40h
  0116F6  89 54 24 24              mov     [esp+4Ch+var_28], edx
  0116FA  89 5c 24 3c              mov     [esp+4Ch+var_10], ebx
  0116FE  89 4c 24 34              mov     [esp+4Ch+var_18], ecx
  011702  31 d2                    xor     edx, edx
  011704  8b 5c 24 24              mov     ebx, [esp+4Ch+var_28]
  011708  89 54 24 2c              mov     [esp+4Ch+var_20], edx
  01170C  85 db                    test    ebx, ebx
  01170E  0f 8e fe 00 00 00        jle     loc_11812
  011714  89 44 24 30              mov     [esp+4Ch+var_1C], eax
  011718  8b 44 24 30              mov     eax, [esp+4Ch+var_1C]
  01171C  8b 00                    mov     eax, [eax]
  01171E  89 44 24 38              mov     [esp+4Ch+var_14], eax
  011722  8b 5c 24 38              mov     ebx, [esp+4Ch+var_14]
  011726  bd 01 00 00 00           mov     ebp, 1
  01172B  8b 40 04                 mov     eax, [eax+4]
  01172E  8b 5b 08                 mov     ebx, [ebx+8]
  011731  31 ff                    xor     edi, edi
  011733  89 6c 24 28              mov     [esp+4Ch+var_24], ebp
  011737  8b 4c 83 fc              mov     ecx, [ebx+eax*4-4]
  01173B  85 c0                    test    eax, eax
  01173D  0f 8e a2 00 00 00        jle     loc_117E5
  011743  31 ed                    xor     ebp, ebp
  011745  8b 74 24 38              mov     esi, [esp+4Ch+var_14]
  011749  8b 76 08                 mov     esi, [esi+8]
  01174C  8b 34 2e                 mov     esi, [esi+ebp]
  01174F  d9 46 0c                 fld     dword ptr [esi+0Ch]
  011752  d8 61 0c                 fsub    dword ptr [ecx+0Ch]
  011755  8d 5c 24 0c              lea     ebx, [esp+4Ch+var_40]
  011759  d9 5c 24 0c              fstp    [esp+4Ch+var_40]
  01175D  d9 46 10                 fld     dword ptr [esi+10h]
  011760  d8 61 10                 fsub    dword ptr [ecx+10h]
  011763  8b 54 24 34              mov     edx, [esp+4Ch+var_18]
  011767  d9 5c 24 10              fstp    [esp+4Ch+var_3C]
  01176B  d9 46 14                 fld     dword ptr [esi+14h]
  01176E  d8 61 14                 fsub    dword ptr [ecx+14h]
  011771  8d 44 24 18              lea     eax, [esp+4Ch+var_34]
  011775  d9 5c 24 14              fstp    [esp+4Ch+var_38]
  011779  e8 06 5f 00 00           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  01177E  8d 44 24 18              lea     eax, [esp+4Ch+var_34]
  011782  e8 99 5e 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  011787  8b 44 24 3c              mov     eax, [esp+4Ch+var_10]
  01178B  d9 00                    fld     dword ptr [eax]
  01178D  d9 40 04                 fld     dword ptr [eax+4]
  011790  d8 61 10                 fsub    dword ptr [ecx+10h]
  011793  d9 c9                    fxch    st(1)
  011795  d8 61 0c                 fsub    dword ptr [ecx+0Ch]
  011798  d9 c9                    fxch    st(1)
  01179A  d9 54 24 04              fst     [esp+4Ch+var_48]
  01179E  d8 4c 24 1c              fmul    [esp+4Ch+var_30]
  0117A2  d9 c9                    fxch    st(1)
  0117A4  d9 14 24                 fst     [esp+4Ch+var_4C]
  0117A7  d8 4c 24 18              fmul    [esp+4Ch+var_34]
  0117AB  d9 40 08                 fld     dword ptr [eax+8]
  0117AE  d8 61 14                 fsub    dword ptr [ecx+14h]
  0117B1  d9 c9                    fxch    st(1)
  0117B3  de c2                    faddp   st(2), st
  0117B5  d9 54 24 08              fst     [esp+4Ch+var_44]
  0117B9  d8 4c 24 20              fmul    [esp+4Ch+var_2C]
  0117BD  de c1                    faddp   st(1), st
  0117BF  d9 ee                    fldz
  0117C1  de d9                    fcompp
  0117C3  df e0                    fnstsw  ax
  0117C5  9e                       sahf
  0117C6  76 08                    jbe     short loc_117D0
  0117C8  31 db                    xor     ebx, ebx
  0117CA  89 5c 24 28              mov     [esp+4Ch+var_24], ebx
  0117CE  eb 15                    jmp     short loc_117E5
  0117D0  8b 44 24 38              mov     eax, [esp+4Ch+var_14]
  0117D4  89 f1                    mov     ecx, esi
  0117D6  47                       inc     edi
  0117D7  8b 50 04                 mov     edx, [eax+4]
  0117DA  83 c5 04                 add     ebp, 4
  0117DD  39 d7                    cmp     edi, edx
  0117DF  0f 8c 60 ff ff ff        jl      loc_11745
  0117E5  83 7c 24 28 00           cmp     [esp+4Ch+var_24], 0
  0117EA  74 06                    jz      short loc_117F2
  0117EC  8b 44 24 38              mov     eax, [esp+4Ch+var_14]
  0117F0  eb 22                    jmp     short loc_11814
  0117F2  8b 4c 24 30              mov     ecx, [esp+4Ch+var_1C]
  0117F6  8b 74 24 2c              mov     esi, [esp+4Ch+var_20]
  0117FA  8b 7c 24 24              mov     edi, [esp+4Ch+var_28]
  0117FE  83 c1 04                 add     ecx, 4
  011801  46                       inc     esi
  011802  89 4c 24 30              mov     [esp+4Ch+var_1C], ecx
  011806  89 74 24 2c              mov     [esp+4Ch+var_20], esi
  01180A  39 fe                    cmp     esi, edi
  01180C  0f 8c 06 ff ff ff        jl      loc_11718
  011812  31 c0                    xor     eax, eax
  011814  83 c4 40                 add     esp, 40h
  011817  5d                       pop     ebp
  011818  5f                       pop     edi
  011819  5e                       pop     esi
  01181A  c3                       retn
  01181B  90                       nop

PerspectiveProject_:  ; 1181C
  01181C  53                       push    ebx
  01181D  51                       push    ecx
  01181E  83 ec 04                 sub     esp, 4
  011821  89 c1                    mov     ecx, eax
  011823  83 78 18 00              cmp     dword ptr [eax+18h], 0
  011827  75 4f                    jnz     short loc_11878
  011829  a1 a0 24 0d 00           mov     eax, __newpcvertptr; D:\SOURCE\PREY\engine.c
  01182E  89 41 18                 mov     [ecx+18h], eax
  011831  d9 82 88 00 00 00        fld     dword ptr [edx+88h]
  011837  d8 71 14                 fdiv    dword ptr [ecx+14h]
  01183A  d9 1c 24                 fstp    [esp+0Ch+var_C]
  01183D  8b 1c 24                 mov     ebx, [esp+0Ch+var_C]
  011840  89 18                    mov     [eax], ebx
  011842  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  011845  d8 0c 24                 fmul    [esp+0Ch+var_C]
  011848  8b 59 18                 mov     ebx, [ecx+18h]
  01184B  83 c0 14                 add     eax, 14h
  01184E  83 c3 04                 add     ebx, 4
  011851  d8 05 c9 00 04 00        fadd    flt_400C9
  011857  a3 a0 24 0d 00           mov     __newpcvertptr, eax; D:\SOURCE\PREY\engine.c
  01185C  db 1b                    fistp   dword ptr [ebx]
  01185E  d9 41 10                 fld     dword ptr [ecx+10h]
  011861  d8 0c 24                 fmul    [esp+0Ch+var_C]
  011864  d8 0d 28 33 0d 00        fmul    __inv_aspect_ratio; D:\SOURCE\PREY\loader.c
  01186A  8b 59 18                 mov     ebx, [ecx+18h]
  01186D  d8 05 cd 00 04 00        fadd    flt_400CD
  011873  83 c3 08                 add     ebx, 8
  011876  db 1b                    fistp   dword ptr [ebx]
  011878  83 c4 04                 add     esp, 4
  01187B  59                       pop     ecx
  01187C  5b                       pop     ebx
  01187D  c3                       retn
  01187E  8b c0                    mov     eax, eax

NewPostclipVertex_:  ; 11880
  011880  53                       push    ebx
  011881  52                       push    edx
  011882  81 3d a0 24 0d 00 40 24 0d 00 cmp     __newpcvertptr, offset __leftedgelist; D:\SOURCE\PREY\engine.c
  01188C  76 0d                    jbe     short loc_1189B
  01188E  68 d4 00 04 00           push    offset aPcvertptrExcee; "\npcvertptr exceeded bounds!"
  011893  e8 9c a3 00 00           call    Error_; P:\LIBMACT\util_lib.c
  011898  83 c4 04                 add     esp, 4
  01189B  8b 1d a0 24 0d 00        mov     ebx, __newpcvertptr; D:\SOURCE\PREY\engine.c
  0118A1  83 c3 14                 add     ebx, 14h
  0118A4  31 d2                    xor     edx, edx
  0118A6  89 1d a0 24 0d 00        mov     __newpcvertptr, ebx; D:\SOURCE\PREY\engine.c
  0118AC  89 d8                    mov     eax, ebx
  0118AE  bb 14 00 00 00           mov     ebx, 14h
  0118B3  e8 58 a3 00 00           call    memset_; set386
  0118B8  a1 a0 24 0d 00           mov     eax, __newpcvertptr; D:\SOURCE\PREY\engine.c
  0118BD  5a                       pop     edx
  0118BE  5b                       pop     ebx
  0118BF  c3                       retn

Wireframe_:  ; 118C0
  0118C0  53                       push    ebx
  0118C1  51                       push    ecx
  0118C2  56                       push    esi
  0118C3  57                       push    edi
  0118C4  83 ec 04                 sub     esp, 4
  0118C7  89 c7                    mov     edi, eax
  0118C9  88 14 24                 mov     [esp+14h+var_14], dl
  0118CC  8b 77 0c                 mov     esi, [edi+0Ch]
  0118CF  8b 40 10                 mov     eax, [eax+10h]
  0118D2  39 fe                    cmp     esi, edi
  0118D4  74 20                    jz      short loc_118F6
  0118D6  31 d2                    xor     edx, edx
  0118D8  8b 4e 08                 mov     ecx, [esi+8]
  0118DB  8a 14 24                 mov     dl, [esp+14h+var_14]
  0118DE  8b 5e 04                 mov     ebx, [esi+4]
  0118E1  52                       push    edx
  0118E2  8b 50 08                 mov     edx, [eax+8]
  0118E5  8b 40 04                 mov     eax, [eax+4]
  0118E8  e8 a3 0c 00 00           call    IncrementalLine_; D:\SOURCE\PREY\engine.c
  0118ED  89 f0                    mov     eax, esi
  0118EF  8b 76 0c                 mov     esi, [esi+0Ch]
  0118F2  39 fe                    cmp     esi, edi
  0118F4  75 e0                    jnz     short loc_118D6
  0118F6  83 c4 04                 add     esp, 4
  0118F9  5f                       pop     edi
  0118FA  5e                       pop     esi
  0118FB  59                       pop     ecx
  0118FC  5b                       pop     ebx
  0118FD  c3                       retn
  0118FE  8b c0                    mov     eax, eax

BuildEdge_:  ; 11900
  011900  56                       push    esi
  011901  89 ce                    mov     esi, ecx
  011903  85 c0                    test    eax, eax
  011905  7e 13                    jle     short loc_1191A
  011907  89 d9                    mov     ecx, ebx
  011909  83 c2 02                 add     edx, 2
  01190C  48                       dec     eax
  01190D  c1 f9 10                 sar     ecx, 10h
  011910  01 f3                    add     ebx, esi
  011912  66 89 4a fe              mov     [edx-2], cx
  011916  85 c0                    test    eax, eax
  011918  7f ed                    jg      short loc_11907
  01191A  5e                       pop     esi
  01191B  c3                       retn

InitEdgeLists_:  ; 1191C
  01191C  b8 14 00 00 00           mov     eax, 14h
  011921  e8 2e a6 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  011926  89 40 10                 mov     [eax+10h], eax
  011929  a3 40 24 0d 00           mov     __leftedgelist, eax; D:\SOURCE\PREY\engine.c
  01192E  89 40 0c                 mov     [eax+0Ch], eax
  011931  b8 14 00 00 00           mov     eax, 14h
  011936  e8 19 a6 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01193B  89 40 10                 mov     [eax+10h], eax
  01193E  a3 48 24 0d 00           mov     __rightedgelist, eax; D:\SOURCE\PREY\engine.c
  011943  89 40 0c                 mov     [eax+0Ch], eax
  011946  c3                       retn
  011947  90                       nop

BuildEdgeTable_:  ; 11948
  011948  53                       push    ebx
  011949  51                       push    ecx
  01194A  52                       push    edx
  01194B  56                       push    esi
  01194C  57                       push    edi
  01194D  55                       push    ebp
  01194E  83 ec 14                 sub     esp, 14h
  011951  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011957  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  01195D  89 04 24                 mov     [esp+2Ch+var_2C], eax
  011960  b9 80 31 04 00           mov     ecx, offset _EmptyEdge; D:\SOURCE\PREY\engine.c
  011965  89 76 10                 mov     [esi+10h], esi
  011968  8b 2c 24                 mov     ebp, [esp+2Ch+var_2C]
  01196B  89 76 0c                 mov     [esi+0Ch], esi
  01196E  8b 1c 24                 mov     ebx, [esp+2Ch+var_2C]
  011971  89 7f 10                 mov     [edi+10h], edi
  011974  31 d2                    xor     edx, edx
  011976  89 7f 0c                 mov     [edi+0Ch], edi
  011979  89 15 70 24 0d 00        mov     __numedges, edx; D:\SOURCE\PREY\engine.c
  01197F  c7 46 04 ff ff ff ff     mov     dword ptr [esi+4], 0FFFFFFFFh
  011986  ba 00 80 ff ff           mov     edx, 0FFFF8000h
  01198B  c7 47 04 ff ff ff ff     mov     dword ptr [edi+4], 0FFFFFFFFh
  011992  66 89 15 b2 24 0d 00     mov     __maxscanline, dx; D:\SOURCE\PREY\engine.c
  011999  8b 40 10                 mov     eax, [eax+10h]
  01199C  8b 6d 0c                 mov     ebp, [ebp+0Ch]
  01199F  89 44 24 10              mov     [esp+2Ch+var_1C], eax
  0119A3  39 dd                    cmp     ebp, ebx
  0119A5  0f 84 6a 01 00 00        jz      loc_11B15
  0119AB  8b 54 24 10              mov     edx, [esp+2Ch+var_1C]
  0119AF  8b 45 04                 mov     eax, [ebp+4]
  0119B2  8b 5a 04                 mov     ebx, [edx+4]
  0119B5  89 c2                    mov     edx, eax
  0119B7  29 da                    sub     edx, ebx
  0119B9  8b 5c 24 10              mov     ebx, [esp+2Ch+var_1C]
  0119BD  8b 45 08                 mov     eax, [ebp+8]
  0119C0  2b 43 08                 sub     eax, [ebx+8]
  0119C3  89 44 24 04              mov     [esp+2Ch+var_28], eax
  0119C7  8b 43 08                 mov     eax, [ebx+8]
  0119CA  c1 f8 10                 sar     eax, 10h
  0119CD  89 44 24 0c              mov     [esp+2Ch+var_20], eax
  0119D1  8b 45 08                 mov     eax, [ebp+8]
  0119D4  89 0d 44 24 0d 00        mov     __newedge, ecx; D:\SOURCE\PREY\engine.c
  0119DA  c1 f8 10                 sar     eax, 10h
  0119DD  89 35 40 24 0d 00        mov     __leftedgelist, esi; D:\SOURCE\PREY\engine.c
  0119E3  89 44 24 08              mov     [esp+2Ch+var_24], eax
  0119E7  8b 44 24 0c              mov     eax, [esp+2Ch+var_20]
  0119EB  8b 5c 24 08              mov     ebx, [esp+2Ch+var_24]
  0119EF  89 3d 48 24 0d 00        mov     __rightedgelist, edi; D:\SOURCE\PREY\engine.c
  0119F5  39 d8                    cmp     eax, ebx
  0119F7  0f 84 f4 00 00 00        jz      loc_11AF1
  0119FD  8b 5c 24 04              mov     ebx, [esp+2Ch+var_28]
  011A01  89 d0                    mov     eax, edx
  011A03  99                       cdq
  011A04  0f a4 c2 10              shld    edx, eax, 10h
  011A08  c1 e0 10                 shl     eax, 10h
  011A0B  f7 fb                    idiv    ebx
  011A0D  8b 55 08                 mov     edx, [ebp+8]
  011A10  8b 5c 24 10              mov     ebx, [esp+2Ch+var_1C]
  011A14  3b 53 08                 cmp     edx, [ebx+8]
  011A17  7e 59                    jle     short loc_11A72
  011A19  8b 0d 44 24 0d 00        mov     ecx, __newedge; D:\SOURCE\PREY\engine.c
  011A1F  8b 53 04                 mov     edx, [ebx+4]
  011A22  89 11                    mov     [ecx], edx
  011A24  8b 53 08                 mov     edx, [ebx+8]
  011A27  89 51 04                 mov     [ecx+4], edx
  011A2A  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011A30  89 41 08                 mov     [ecx+8], eax
  011A33  8b 46 0c                 mov     eax, [esi+0Ch]
  011A36  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  011A3C  39 f0                    cmp     eax, esi
  011A3E  74 0f                    jz      short loc_11A4F
  011A40  8b 51 04                 mov     edx, [ecx+4]
  011A43  3b 50 04                 cmp     edx, [eax+4]
  011A46  7e 07                    jle     short loc_11A4F
  011A48  8b 40 0c                 mov     eax, [eax+0Ch]
  011A4B  39 f0                    cmp     eax, esi
  011A4D  75 f1                    jnz     short loc_11A40
  011A4F  89 41 0c                 mov     [ecx+0Ch], eax
  011A52  8b 58 10                 mov     ebx, [eax+10h]
  011A55  89 59 10                 mov     [ecx+10h], ebx
  011A58  89 4b 0c                 mov     [ebx+0Ch], ecx
  011A5B  89 48 10                 mov     [eax+10h], ecx
  011A5E  a1 b0 24 0d 00           mov     eax, dword ptr __minscanline; D:\SOURCE\PREY\engine.c
  011A63  8b 54 24 08              mov     edx, [esp+2Ch+var_24]
  011A67  c1 f8 10                 sar     eax, 10h
  011A6A  39 d0                    cmp     eax, edx
  011A6C  7f 5b                    jg      short loc_11AC9
  011A6E  89 d0                    mov     eax, edx
  011A70  eb 57                    jmp     short loc_11AC9
  011A72  8b 0d 44 24 0d 00        mov     ecx, __newedge; D:\SOURCE\PREY\engine.c
  011A78  8b 5d 04                 mov     ebx, [ebp+4]
  011A7B  89 19                    mov     [ecx], ebx
  011A7D  8b 5d 08                 mov     ebx, [ebp+8]
  011A80  89 59 04                 mov     [ecx+4], ebx
  011A83  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  011A89  89 41 08                 mov     [ecx+8], eax
  011A8C  8b 47 0c                 mov     eax, [edi+0Ch]
  011A8F  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011A95  39 f8                    cmp     eax, edi
  011A97  74 0f                    jz      short loc_11AA8
  011A99  8b 51 04                 mov     edx, [ecx+4]
  011A9C  3b 50 04                 cmp     edx, [eax+4]
  011A9F  7e 07                    jle     short loc_11AA8
  011AA1  8b 40 0c                 mov     eax, [eax+0Ch]
  011AA4  39 f8                    cmp     eax, edi
  011AA6  75 f1                    jnz     short loc_11A99
  011AA8  89 41 0c                 mov     [ecx+0Ch], eax
  011AAB  8b 58 10                 mov     ebx, [eax+10h]
  011AAE  89 59 10                 mov     [ecx+10h], ebx
  011AB1  89 4b 0c                 mov     [ebx+0Ch], ecx
  011AB4  89 48 10                 mov     [eax+10h], ecx
  011AB7  a1 b0 24 0d 00           mov     eax, dword ptr __minscanline; D:\SOURCE\PREY\engine.c
  011ABC  8b 54 24 0c              mov     edx, [esp+2Ch+var_20]
  011AC0  c1 f8 10                 sar     eax, 10h
  011AC3  39 d0                    cmp     eax, edx
  011AC5  7f 02                    jg      short loc_11AC9
  011AC7  89 d0                    mov     eax, edx
  011AC9  66 a3 b2 24 0d 00        mov     __maxscanline, ax; D:\SOURCE\PREY\engine.c
  011ACF  8b 1d 70 24 0d 00        mov     ebx, __numedges; D:\SOURCE\PREY\engine.c
  011AD5  83 c1 14                 add     ecx, 14h
  011AD8  89 35 40 24 0d 00        mov     __leftedgelist, esi; D:\SOURCE\PREY\engine.c
  011ADE  89 3d 48 24 0d 00        mov     __rightedgelist, edi; D:\SOURCE\PREY\engine.c
  011AE4  43                       inc     ebx
  011AE5  89 0d 44 24 0d 00        mov     __newedge, ecx; D:\SOURCE\PREY\engine.c
  011AEB  89 1d 70 24 0d 00        mov     __numedges, ebx; D:\SOURCE\PREY\engine.c
  011AF1  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  011AF7  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011AFD  8b 0d 44 24 0d 00        mov     ecx, __newedge; D:\SOURCE\PREY\engine.c
  011B03  8b 04 24                 mov     eax, [esp+2Ch+var_2C]
  011B06  89 6c 24 10              mov     [esp+2Ch+var_1C], ebp
  011B0A  8b 6d 0c                 mov     ebp, [ebp+0Ch]
  011B0D  39 c5                    cmp     ebp, eax
  011B0F  0f 85 96 fe ff ff        jnz     loc_119AB
  011B15  89 3d 48 24 0d 00        mov     __rightedgelist, edi; D:\SOURCE\PREY\engine.c
  011B1B  89 35 40 24 0d 00        mov     __leftedgelist, esi; D:\SOURCE\PREY\engine.c
  011B21  89 0d 44 24 0d 00        mov     __newedge, ecx; D:\SOURCE\PREY\engine.c
  011B27  83 c4 14                 add     esp, 14h
  011B2A  5d                       pop     ebp
  011B2B  5f                       pop     edi
  011B2C  5e                       pop     esi
  011B2D  5a                       pop     edx
  011B2E  59                       pop     ecx
  011B2F  5b                       pop     ebx
  011B30  c3                       retn
  011B31  8d 40 00                 lea     eax, [eax+0]

SolidFill_:  ; 11B34
  011B34  53                       push    ebx
  011B35  51                       push    ecx
  011B36  52                       push    edx
  011B37  56                       push    esi
  011B38  57                       push    edi
  011B39  55                       push    ebp
  011B3A  83 ec 04                 sub     esp, 4
  011B3D  e8 06 fe ff ff           call    BuildEdgeTable_; D:\SOURCE\PREY\engine.c
  011B42  83 3d 70 24 0d 00 02     cmp     __numedges, 2; D:\SOURCE\PREY\engine.c
  011B49  0f 8c a0 00 00 00        jl      loc_11BEF
  011B4F  83 3d 64 25 04 00 00     cmp     __ftob, 0; D:\SOURCE\PREY\engine.c
  011B56  74 07                    jz      short loc_11B5F
  011B58  b8 d0 73 01 00           mov     eax, offset AddSpan_; D:\SOURCE\PREY\span.c
  011B5D  eb 05                    jmp     short loc_11B64
  011B5F  b8 fc 1b 01 00           mov     eax, offset SolidFillSpan_; D:\SOURCE\PREY\engine.c
  011B64  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011B6A  8b 76 0c                 mov     esi, [esi+0Ch]
  011B6D  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  011B73  89 04 24                 mov     [esp+1Ch+var_1C], eax
  011B76  8b 6e 04                 mov     ebp, [esi+4]
  011B79  8b 7f 0c                 mov     edi, [edi+0Ch]
  011B7C  c1 fd 10                 sar     ebp, 10h
  011B7F  eb 62                    jmp     short loc_11BE3
  011B81  8b 4f 04                 mov     ecx, [edi+4]
  011B84  8b 1f                    mov     ebx, [edi]
  011B86  8b 56 04                 mov     edx, [esi+4]
  011B89  8b 06                    mov     eax, [esi]
  011B8B  ff 14 24                 call    [esp+1Ch+var_1C]
  011B8E  8b 46 0c                 mov     eax, [esi+0Ch]
  011B91  8b 50 04                 mov     edx, [eax+4]
  011B94  8b 5e 04                 mov     ebx, [esi+4]
  011B97  c1 fa 10                 sar     edx, 10h
  011B9A  c1 fb 10                 sar     ebx, 10h
  011B9D  4a                       dec     edx
  011B9E  39 d3                    cmp     ebx, edx
  011BA0  75 04                    jnz     short loc_11BA6
  011BA2  89 c6                    mov     esi, eax
  011BA4  eb 12                    jmp     short loc_11BB8
  011BA6  8b 0e                    mov     ecx, [esi]
  011BA8  8b 46 08                 mov     eax, [esi+8]
  011BAB  66 8b 56 06              mov     dx, [esi+6]
  011BAF  01 c1                    add     ecx, eax
  011BB1  42                       inc     edx
  011BB2  89 0e                    mov     [esi], ecx
  011BB4  66 89 56 06              mov     [esi+6], dx
  011BB8  8b 47 0c                 mov     eax, [edi+0Ch]
  011BBB  8b 50 04                 mov     edx, [eax+4]
  011BBE  8b 5f 04                 mov     ebx, [edi+4]
  011BC1  c1 fa 10                 sar     edx, 10h
  011BC4  c1 fb 10                 sar     ebx, 10h
  011BC7  4a                       dec     edx
  011BC8  39 d3                    cmp     ebx, edx
  011BCA  75 04                    jnz     short loc_11BD0
  011BCC  89 c7                    mov     edi, eax
  011BCE  eb 12                    jmp     short loc_11BE2
  011BD0  8b 17                    mov     edx, [edi]
  011BD2  8b 47 08                 mov     eax, [edi+8]
  011BD5  66 8b 5f 06              mov     bx, [edi+6]
  011BD9  01 c2                    add     edx, eax
  011BDB  43                       inc     ebx
  011BDC  89 17                    mov     [edi], edx
  011BDE  66 89 5f 06              mov     [edi+6], bx
  011BE2  45                       inc     ebp
  011BE3  a1 b0 24 0d 00           mov     eax, dword ptr __minscanline; D:\SOURCE\PREY\engine.c
  011BE8  c1 f8 10                 sar     eax, 10h
  011BEB  39 c5                    cmp     ebp, eax
  011BED  7c 92                    jl      short loc_11B81
  011BEF  83 c4 04                 add     esp, 4
  011BF2  5d                       pop     ebp
  011BF3  5f                       pop     edi
  011BF4  5e                       pop     esi
  011BF5  5a                       pop     edx
  011BF6  59                       pop     ecx
  011BF7  5b                       pop     ebx
  011BF8  c3                       retn
  011BF9  8d 40 00                 lea     eax, [eax+0]

SolidFillSpan_:  ; 11BFC
  011BFC  56                       push    esi
  011BFD  89 d6                    mov     esi, edx
  011BFF  89 da                    mov     edx, ebx
  011C01  89 c3                    mov     ebx, eax
  011C03  c1 fe 10                 sar     esi, 10h
  011C06  c1 fa 10                 sar     edx, 10h
  011C09  c1 fb 10                 sar     ebx, 10h
  011C0C  8b 04 b5 20 3f 08 00     mov     eax, _ylookup[esi*4]; D:\SOURCE\PREY\engine.c
  011C13  8b 35 ac 24 0d 00        mov     esi, _display_buffer; D:\SOURCE\PREY\engine.c
  011C19  01 d8                    add     eax, ebx
  011C1B  29 da                    sub     edx, ebx
  011C1D  01 f0                    add     eax, esi
  011C1F  8d 1c 02                 lea     ebx, [edx+eax]
  011C22  39 d8                    cmp     eax, ebx
  011C24  77 0e                    ja      short loc_11C34
  011C26  40                       inc     eax
  011C27  8a 15 b4 24 0d 00        mov     dl, _currcolor; D:\SOURCE\PREY\engine.c
  011C2D  88 50 ff                 mov     [eax-1], dl
  011C30  39 d8                    cmp     eax, ebx
  011C32  76 f2                    jbe     short loc_11C26
  011C34  5e                       pop     esi
  011C35  c3                       retn
  011C36  8b c0                    mov     eax, eax

ZBufferFill_:  ; 11C38
  011C38  51                       push    ecx
  011C39  56                       push    esi
  011C3A  57                       push    edi
  011C3B  55                       push    ebp
  011C3C  83 ec 30                 sub     esp, 30h
  011C3F  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  011C42  d8 4a 0c                 fmul    dword ptr [edx+0Ch]
  011C45  d9 43 18                 fld     dword ptr [ebx+18h]
  011C48  d8 4a 0c                 fmul    dword ptr [edx+0Ch]
  011C4B  d9 43 24                 fld     dword ptr [ebx+24h]
  011C4E  d8 4a 0c                 fmul    dword ptr [edx+0Ch]
  011C51  d9 43 10                 fld     dword ptr [ebx+10h]
  011C54  d8 4a 10                 fmul    dword ptr [edx+10h]
  011C57  d9 43 1c                 fld     dword ptr [ebx+1Ch]
  011C5A  d8 4a 10                 fmul    dword ptr [edx+10h]
  011C5D  d9 43 28                 fld     dword ptr [ebx+28h]
  011C60  d9 ca                    fxch    st(2)
  011C62  de c5                    faddp   st(5), st
  011C64  d9 c9                    fxch    st(1)
  011C66  d8 4a 10                 fmul    dword ptr [edx+10h]
  011C69  d9 43 14                 fld     dword ptr [ebx+14h]
  011C6C  d8 4a 14                 fmul    dword ptr [edx+14h]
  011C6F  d9 ca                    fxch    st(2)
  011C71  de c4                    faddp   st(4), st
  011C73  de c2                    faddp   st(2), st
  011C75  d9 43 20                 fld     dword ptr [ebx+20h]
  011C78  d8 4a 14                 fmul    dword ptr [edx+14h]
  011C7B  d9 43 2c                 fld     dword ptr [ebx+2Ch]
  011C7E  d8 4a 14                 fmul    dword ptr [edx+14h]
  011C81  8b 52 08                 mov     edx, [edx+8]
  011C84  8b 12                    mov     edx, [edx]
  011C86  d9 42 10                 fld     dword ptr [edx+10h]
  011C89  d8 0d 28 33 0d 00        fmul    __inv_aspect_ratio; D:\SOURCE\PREY\loader.c
  011C8F  d9 ca                    fxch    st(2)
  011C91  de c5                    faddp   st(5), st
  011C93  d9 ca                    fxch    st(2)
  011C95  de c5                    faddp   st(5), st
  011C97  d9 cb                    fxch    st(3)
  011C99  d9 5c 24 04              fstp    [esp+40h+var_3C]
  011C9D  d9 ca                    fxch    st(2)
  011C9F  d8 4c 24 04              fmul    [esp+40h+var_3C]
  011CA3  d9 cb                    fxch    st(3)
  011CA5  d9 1c 24                 fstp    [esp+40h+var_40]
  011CA8  d9 42 0c                 fld     dword ptr [edx+0Ch]
  011CAB  d8 0c 24                 fmul    [esp+40h+var_40]
  011CAE  d9 ca                    fxch    st(2)
  011CB0  de c1                    faddp   st(1), st
  011CB2  d9 c9                    fxch    st(1)
  011CB4  de c2                    faddp   st(2), st
  011CB6  d9 5c 24 08              fstp    [esp+40h+var_38]
  011CBA  d9 42 14                 fld     dword ptr [edx+14h]
  011CBD  d8 4c 24 08              fmul    [esp+40h+var_38]
  011CC1  de c1                    faddp   st(1), st
  011CC3  d9 04 24                 fld     [esp+40h+var_40]
  011CC6  d9 c9                    fxch    st(1)
  011CC8  d8 3d f0 00 04 00        fdivr   flt_400F0
  011CCE  d9 c9                    fxch    st(1)
  011CD0  d8 c9                    fmul    st, st(1)
  011CD2  d9 44 24 08              fld     [esp+40h+var_38]
  011CD6  d8 ca                    fmul    st, st(2)
  011CD8  d9 44 24 04              fld     [esp+40h+var_3C]
  011CDC  de cb                    fmulp   st(3), st
  011CDE  d8 8b 84 00 00 00        fmul    dword ptr [ebx+84h]
  011CE4  d9 c9                    fxch    st(1)
  011CE6  d9 5c 24 0c              fstp    [esp+40h+var_34]
  011CEA  d9 c9                    fxch    st(1)
  011CEC  d9 5c 24 18              fstp    [esp+40h+var_28]
  011CF0  d9 44 24 0c              fld     [esp+40h+var_34]
  011CF4  e8 59 b2 00 00           call    __CHP; fchop
  011CF9  db 5c 24 24              fistp   [esp+40h+var_1C]
  011CFD  d9 5c 24 1c              fstp    [esp+40h+var_24]
  011D01  e8 42 fc ff ff           call    BuildEdgeTable_; D:\SOURCE\PREY\engine.c
  011D06  83 3d 70 24 0d 00 02     cmp     __numedges, 2; D:\SOURCE\PREY\engine.c
  011D0D  0f 8c ec 00 00 00        jl      loc_11DFF
  011D13  a1 ae 24 0d 00           mov     eax, _display_buffer+2; D:\SOURCE\PREY\engine.c
  011D18  c1 f8 10                 sar     eax, 10h
  011D1B  ba 90 35 04 00           mov     edx, offset __right; D:\SOURCE\PREY\engine.c
  011D20  01 c0                    add     eax, eax
  011D22  bd 00 34 04 00           mov     ebp, offset __left; D:\SOURCE\PREY\engine.c
  011D27  01 c2                    add     edx, eax
  011D29  66 8b 3d b0 24 0d 00     mov     di, __minscanline; D:\SOURCE\PREY\engine.c
  011D30  89 54 24 20              mov     [esp+40h+var_20], edx
  011D34  66 8b 15 b2 24 0d 00     mov     dx, __maxscanline; D:\SOURCE\PREY\engine.c
  011D3B  01 c5                    add     ebp, eax
  011D3D  66 39 d7                 cmp     di, dx
  011D40  0f 8d b9 00 00 00        jge     loc_11DFF
  011D46  66 8b 45 00              mov     ax, [ebp+0]
  011D4A  0f bf cf                 movsx   ecx, di
  011D4D  98                       cwde
  011D4E  8b 1c 8d 20 3f 08 00     mov     ebx, _ylookup[ecx*4]; D:\SOURCE\PREY\engine.c
  011D55  01 c3                    add     ebx, eax
  011D57  8d b0 60 ff ff ff        lea     esi, [eax-0A0h]
  011D5D  89 74 24 14              mov     [esp+40h+var_2C], esi
  011D61  8b 54 24 20              mov     edx, [esp+40h+var_20]
  011D65  db 44 24 14              fild    [esp+40h+var_2C]
  011D69  d8 4c 24 0c              fmul    [esp+40h+var_34]
  011D6D  66 8b 12                 mov     dx, [edx]
  011D70  83 e9 64                 sub     ecx, 64h ; 'd'
  011D73  66 89 54 24 2c           mov     [esp+40h+var_14], dx
  011D78  89 4c 24 14              mov     [esp+40h+var_2C], ecx
  011D7C  8b 15 ac 24 0d 00        mov     edx, _display_buffer; D:\SOURCE\PREY\engine.c
  011D82  db 44 24 14              fild    [esp+40h+var_2C]
  011D86  d8 4c 24 18              fmul    [esp+40h+var_28]
  011D8A  01 da                    add     edx, ebx
  011D8C  01 db                    add     ebx, ebx
  011D8E  8b 74 24 2a              mov     esi, [esp+2Ah]
  011D92  81 c3 20 4b 06 00        add     ebx, offset _zbuffer; D:\SOURCE\PREY\engine.c
  011D98  c1 fe 10                 sar     esi, 10h
  011D9B  de c1                    faddp   st(1), st
  011D9D  29 c6                    sub     esi, eax
  011D9F  d8 44 24 1c              fadd    [esp+40h+var_24]
  011DA3  01 d6                    add     esi, edx
  011DA5  e8 a8 b1 00 00           call    __CHP; fchop
  011DAA  db 5c 24 28              fistp   [esp+40h+var_18]
  011DAE  39 f2                    cmp     edx, esi
  011DB0  77 2e                    ja      short loc_11DE0
  011DB2  8b 44 24 28              mov     eax, [esp+40h+var_18]
  011DB6  0f bf 0b                 movsx   ecx, word ptr [ebx]
  011DB9  c1 f8 09                 sar     eax, 9
  011DBC  39 c8                    cmp     eax, ecx
  011DBE  7e 0a                    jle     short loc_11DCA
  011DC0  66 89 03                 mov     [ebx], ax
  011DC3  a0 b4 24 0d 00           mov     al, _currcolor; D:\SOURCE\PREY\engine.c
  011DC8  88 02                    mov     [edx], al
  011DCA  8b 44 24 24              mov     eax, [esp+40h+var_1C]
  011DCE  8b 4c 24 28              mov     ecx, [esp+40h+var_18]
  011DD2  42                       inc     edx
  011DD3  01 c1                    add     ecx, eax
  011DD5  83 c3 02                 add     ebx, 2
  011DD8  89 4c 24 28              mov     [esp+40h+var_18], ecx
  011DDC  39 f2                    cmp     edx, esi
  011DDE  76 d2                    jbe     short loc_11DB2
  011DE0  8b 5c 24 20              mov     ebx, [esp+40h+var_20]
  011DE4  83 c3 02                 add     ebx, 2
  011DE7  47                       inc     edi
  011DE8  89 5c 24 20              mov     [esp+40h+var_20], ebx
  011DEC  66 8b 1d b2 24 0d 00     mov     bx, __maxscanline; D:\SOURCE\PREY\engine.c
  011DF3  83 c5 02                 add     ebp, 2
  011DF6  66 39 df                 cmp     di, bx
  011DF9  0f 8c 47 ff ff ff        jl      loc_11D46
  011DFF  83 c4 30                 add     esp, 30h
  011E02  5d                       pop     ebp
  011E03  5f                       pop     edi
  011E04  5e                       pop     esi
  011E05  59                       pop     ecx
  011E06  c3                       retn
  011E07  90                       nop

TexturePolygon_:  ; 11E08
  011E08  51                       push    ecx
  011E09  56                       push    esi
  011E0A  57                       push    edi
  011E0B  55                       push    ebp
  011E0C  83 ec 04                 sub     esp, 4
  011E0F  89 d1                    mov     ecx, edx
  011E11  89 da                    mov     edx, ebx
  011E13  e8 30 fb ff ff           call    BuildEdgeTable_; D:\SOURCE\PREY\engine.c
  011E18  83 3d 70 24 0d 00 02     cmp     __numedges, 2; D:\SOURCE\PREY\engine.c
  011E1F  0f 8c 9d 00 00 00        jl      loc_11EC2
  011E25  89 c8                    mov     eax, ecx
  011E27  e8 94 44 00 00           call    TexturePrep_; D:\SOURCE\PREY\texture.c
  011E2C  83 3d 64 25 04 00 00     cmp     __ftob, 0; D:\SOURCE\PREY\engine.c
  011E33  74 07                    jz      short loc_11E3C
  011E35  b8 d0 73 01 00           mov     eax, offset AddSpan_; D:\SOURCE\PREY\span.c
  011E3A  eb 05                    jmp     short loc_11E41
  011E3C  b8 40 6a 01 00           mov     eax, offset TextureSpan_; D:\SOURCE\PREY\texture.c
  011E41  8b 35 40 24 0d 00        mov     esi, __leftedgelist; D:\SOURCE\PREY\engine.c
  011E47  8b 76 0c                 mov     esi, [esi+0Ch]
  011E4A  8b 3d 48 24 0d 00        mov     edi, __rightedgelist; D:\SOURCE\PREY\engine.c
  011E50  89 04 24                 mov     [esp+14h+var_14], eax
  011E53  8b 6e 04                 mov     ebp, [esi+4]
  011E56  8b 7f 0c                 mov     edi, [edi+0Ch]
  011E59  c1 fd 10                 sar     ebp, 10h
  011E5C  eb 58                    jmp     short loc_11EB6
  011E5E  8b 4f 04                 mov     ecx, [edi+4]
  011E61  8b 1f                    mov     ebx, [edi]
  011E63  8b 56 04                 mov     edx, [esi+4]
  011E66  8b 06                    mov     eax, [esi]
  011E68  ff 14 24                 call    [esp+14h+var_14]
  011E6B  8b 46 0c                 mov     eax, [esi+0Ch]
  011E6E  8b 50 04                 mov     edx, [eax+4]
  011E71  8b 5e 04                 mov     ebx, [esi+4]
  011E74  c1 fa 10                 sar     edx, 10h
  011E77  c1 fb 10                 sar     ebx, 10h
  011E7A  4a                       dec     edx
  011E7B  39 d3                    cmp     ebx, edx
  011E7D  75 04                    jnz     short loc_11E83
  011E7F  89 c6                    mov     esi, eax
  011E81  eb 0d                    jmp     short loc_11E90
  011E83  8b 16                    mov     edx, [esi]
  011E85  8b 46 08                 mov     eax, [esi+8]
  011E88  01 c2                    add     edx, eax
  011E8A  89 16                    mov     [esi], edx
  011E8C  66 ff 46 06              inc     word ptr [esi+6]
  011E90  8b 47 0c                 mov     eax, [edi+0Ch]
  011E93  8b 50 04                 mov     edx, [eax+4]
  011E96  8b 5f 04                 mov     ebx, [edi+4]
  011E99  c1 fa 10                 sar     edx, 10h
  011E9C  c1 fb 10                 sar     ebx, 10h
  011E9F  4a                       dec     edx
  011EA0  39 d3                    cmp     ebx, edx
  011EA2  75 04                    jnz     short loc_11EA8
  011EA4  89 c7                    mov     edi, eax
  011EA6  eb 0d                    jmp     short loc_11EB5
  011EA8  8b 1f                    mov     ebx, [edi]
  011EAA  8b 47 08                 mov     eax, [edi+8]
  011EAD  01 c3                    add     ebx, eax
  011EAF  89 1f                    mov     [edi], ebx
  011EB1  66 ff 47 06              inc     word ptr [edi+6]
  011EB5  45                       inc     ebp
  011EB6  a1 b0 24 0d 00           mov     eax, dword ptr __minscanline; D:\SOURCE\PREY\engine.c
  011EBB  c1 f8 10                 sar     eax, 10h
  011EBE  39 c5                    cmp     ebp, eax
  011EC0  7c 9c                    jl      short loc_11E5E
  011EC2  83 c4 04                 add     esp, 4
  011EC5  5d                       pop     ebp
  011EC6  5f                       pop     edi
  011EC7  5e                       pop     esi
  011EC8  59                       pop     ecx
  011EC9  c3                       retn
  011ECA  8b c0                    mov     eax, eax

RenderIncell_:  ; 11ECC
  011ECC  53                       push    ebx
  011ECD  51                       push    ecx
  011ECE  56                       push    esi
  011ECF  57                       push    edi
  011ED0  55                       push    ebp
  011ED1  83 ec 1c                 sub     esp, 1Ch
  011ED4  89 44 24 0c              mov     [esp+30h+var_24], eax
  011ED8  89 d5                    mov     ebp, edx
  011EDA  8b 40 14                 mov     eax, [eax+14h]
  011EDD  8b 5c 24 0c              mov     ebx, [esp+30h+var_24]
  011EE1  89 44 24 10              mov     [esp+30h+var_20], eax
  011EE5  8d 42 18                 lea     eax, [edx+18h]
  011EE8  ff 35 0c 33 0d 00        push    __aspect_ratio; float
  011EEE  89 c2                    mov     edx, eax
  011EF0  8b 5b 10                 mov     ebx, [ebx+10h]
  011EF3  e8 e0 56 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  011EF8  8b 54 24 0c              mov     edx, [esp+30h+var_24]
  011EFC  8b 4a 08                 mov     ecx, [edx+8]
  011EFF  31 c0                    xor     eax, eax
  011F01  85 c9                    test    ecx, ecx
  011F03  0f 8e 8f 00 00 00        jle     loc_11F98
  011F09  8b 54 24 0c              mov     edx, [esp+30h+var_24]
  011F0D  d9 03                    fld     dword ptr [ebx]
  011F0F  d9 43 04                 fld     dword ptr [ebx+4]
  011F12  d9 43 08                 fld     dword ptr [ebx+8]
  011F15  d9 ca                    fxch    st(2)
  011F17  d8 65 60                 fsub    dword ptr [ebp+60h]
  011F1A  d9 ca                    fxch    st(2)
  011F1C  d8 65 68                 fsub    dword ptr [ebp+68h]
  011F1F  d9 c9                    fxch    st(1)
  011F21  d8 65 64                 fsub    dword ptr [ebp+64h]
  011F24  c7 43 18 00 00 00 00     mov     dword ptr [ebx+18h], 0
  011F2B  d9 5c 24 04              fstp    [esp+30h+var_2C]
  011F2F  d9 45 10                 fld     dword ptr [ebp+10h]
  011F32  d8 4c 24 04              fmul    [esp+30h+var_2C]
  011F36  d9 ca                    fxch    st(2)
  011F38  d9 1c 24                 fstp    [esp+30h+var_30]
  011F3B  d9 45 0c                 fld     dword ptr [ebp+0Ch]
  011F3E  d8 0c 24                 fmul    [esp+30h+var_30]
  011F41  de c2                    faddp   st(2), st
  011F43  d9 5c 24 08              fstp    [esp+30h+var_28]
  011F47  d9 45 14                 fld     dword ptr [ebp+14h]
  011F4A  d8 4c 24 08              fmul    [esp+30h+var_28]
  011F4E  de c1                    faddp   st(1), st
  011F50  d9 5b 0c                 fstp    dword ptr [ebx+0Ch]
  011F53  d9 45 1c                 fld     dword ptr [ebp+1Ch]
  011F56  d8 4c 24 04              fmul    [esp+30h+var_2C]
  011F5A  d9 45 18                 fld     dword ptr [ebp+18h]
  011F5D  d8 0c 24                 fmul    [esp+30h+var_30]
  011F60  de c1                    faddp   st(1), st
  011F62  d9 45 20                 fld     dword ptr [ebp+20h]
  011F65  d8 4c 24 08              fmul    [esp+30h+var_28]
  011F69  de c1                    faddp   st(1), st
  011F6B  d9 5b 10                 fstp    dword ptr [ebx+10h]
  011F6E  d9 45 28                 fld     dword ptr [ebp+28h]
  011F71  d8 4c 24 04              fmul    [esp+30h+var_2C]
  011F75  d9 45 24                 fld     dword ptr [ebp+24h]
  011F78  d8 0c 24                 fmul    [esp+30h+var_30]
  011F7B  de c1                    faddp   st(1), st
  011F7D  d9 45 2c                 fld     dword ptr [ebp+2Ch]
  011F80  d8 4c 24 08              fmul    [esp+30h+var_28]
  011F84  de c1                    faddp   st(1), st
  011F86  40                       inc     eax
  011F87  d9 5b 14                 fstp    dword ptr [ebx+14h]
  011F8A  8b 72 08                 mov     esi, [edx+8]
  011F8D  83 c3 20                 add     ebx, 20h ; ' '
  011F90  39 f0                    cmp     eax, esi
  011F92  0f 8c 75 ff ff ff        jl      loc_11F0D
  011F98  8d 45 18                 lea     eax, [ebp+18h]
  011F9B  89 c2                    mov     edx, eax
  011F9D  ff 35 28 33 0d 00        push    __inv_aspect_ratio; float
  011FA3  e8 30 56 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  011FA8  8b 44 24 0c              mov     eax, [esp+30h+var_24]
  011FAC  31 ff                    xor     edi, edi
  011FAE  8b 50 0c                 mov     edx, [eax+0Ch]
  011FB1  89 7c 24 14              mov     [esp+30h+var_1C], edi
  011FB5  85 d2                    test    edx, edx
  011FB7  0f 8e 7f 00 00 00        jle     loc_1203C
  011FBD  8b 44 24 10              mov     eax, [esp+30h+var_20]
  011FC1  e8 22 0f 00 00           call    Clip_; D:\SOURCE\PREY\clip.c
  011FC6  8b 3d f0 32 0d 00        mov     edi, _Numclippedverts; D:\SOURCE\PREY\clip.c
  011FCC  85 ff                    test    edi, edi
  011FCE  7e 4a                    jle     short loc_1201A
  011FD0  b8 d8 31 0d 00           mov     eax, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  011FD5  89 fa                    mov     edx, edi
  011FD7  89 eb                    mov     ebx, ebp
  011FD9  e8 8e 01 00 00           call    MakeLinkedBrep_; D:\SOURCE\PREY\engine.c
  011FDE  8b 15 9c 24 0d 00        mov     edx, __currentlbrep; D:\SOURCE\PREY\engine.c
  011FE4  a0 98 24 0d 00           mov     al, byte ptr _Blue; D:\SOURCE\PREY\engine.c
  011FE9  89 d7                    mov     edi, edx
  011FEB  88 44 24 18              mov     [esp+30h+var_18], al
  011FEF  8b 72 0c                 mov     esi, [edx+0Ch]
  011FF2  8b 42 10                 mov     eax, [edx+10h]
  011FF5  39 d6                    cmp     esi, edx
  011FF7  74 21                    jz      short loc_1201A
  011FF9  31 d2                    xor     edx, edx
  011FFB  8b 4e 08                 mov     ecx, [esi+8]
  011FFE  8a 54 24 18              mov     dl, [esp+30h+var_18]
  012002  8b 5e 04                 mov     ebx, [esi+4]
  012005  52                       push    edx
  012006  8b 50 08                 mov     edx, [eax+8]
  012009  8b 40 04                 mov     eax, [eax+4]
  01200C  e8 7f 05 00 00           call    IncrementalLine_; D:\SOURCE\PREY\engine.c
  012011  89 f0                    mov     eax, esi
  012013  8b 76 0c                 mov     esi, [esi+0Ch]
  012016  39 fe                    cmp     esi, edi
  012018  75 df                    jnz     short loc_11FF9
  01201A  8b 5c 24 10              mov     ebx, [esp+30h+var_20]
  01201E  8b 4c 24 14              mov     ecx, [esp+30h+var_1C]
  012022  8b 54 24 0c              mov     edx, [esp+30h+var_24]
  012026  81 c3 b0 00 00 00        add     ebx, 0B0h
  01202C  41                       inc     ecx
  01202D  8b 72 0c                 mov     esi, [edx+0Ch]
  012030  89 5c 24 10              mov     [esp+30h+var_20], ebx
  012034  89 4c 24 14              mov     [esp+30h+var_1C], ecx
  012038  39 f1                    cmp     ecx, esi
  01203A  7c 81                    jl      short loc_11FBD
  01203C  83 c4 1c                 add     esp, 1Ch
  01203F  5d                       pop     ebp
  012040  5f                       pop     edi
  012041  5e                       pop     esi
  012042  59                       pop     ecx
  012043  5b                       pop     ebx
  012044  c3                       retn
  012045  8d 40 00                 lea     eax, [eax+0]

RenderCoplanarPolys_:  ; 12048
  012048  51                       push    ecx
  012049  56                       push    esi
  01204A  57                       push    edi
  01204B  55                       push    ebp
  01204C  83 ec 04                 sub     esp, 4
  01204F  89 c5                    mov     ebp, eax
  012051  89 14 24                 mov     [esp+14h+var_14], edx
  012054  89 de                    mov     esi, ebx
  012056  85 c0                    test    eax, eax
  012058  74 5e                    jz      short loc_120B8
  01205A  31 ff                    xor     edi, edi
  01205C  85 d2                    test    edx, edx
  01205E  7e 58                    jle     short loc_120B8
  012060  8b 4d 00                 mov     ecx, [ebp+0]
  012063  89 c8                    mov     eax, ecx
  012065  89 0d 94 24 0d 00        mov     __currpoly, ecx; D:\SOURCE\PREY\engine.c
  01206B  e8 78 0e 00 00           call    Clip_; D:\SOURCE\PREY\clip.c
  012070  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012075  83 f8 03                 cmp     eax, 3
  012078  7c 33                    jl      short loc_120AD
  01207A  83 3d 58 25 04 00 00     cmp     __mipmap, 0; D:\SOURCE\PREY\engine.c
  012081  75 21                    jnz     short loc_120A4
  012083  89 c2                    mov     edx, eax
  012085  89 f3                    mov     ebx, esi
  012087  b8 d8 31 0d 00           mov     eax, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  01208C  e8 db 00 00 00           call    MakeLinkedBrep_; D:\SOURCE\PREY\engine.c
  012091  89 f2                    mov     edx, esi
  012093  31 db                    xor     ebx, ebx
  012095  89 c8                    mov     eax, ecx
  012097  89 1d e4 33 0d 00        mov     __miplevel, ebx; D:\SOURCE\PREY\texture.c
  01209D  e8 1e 00 00 00           call    RenderPolygon_; D:\SOURCE\PREY\engine.c
  0120A2  eb 09                    jmp     short loc_120AD
  0120A4  89 f2                    mov     edx, esi
  0120A6  89 c8                    mov     eax, ecx
  0120A8  e8 07 0f 00 00           call    MipmapSubdivide_; D:\SOURCE\PREY\clip.c
  0120AD  8b 1c 24                 mov     ebx, [esp+14h+var_14]
  0120B0  47                       inc     edi
  0120B1  83 c5 04                 add     ebp, 4
  0120B4  39 df                    cmp     edi, ebx
  0120B6  7c a8                    jl      short loc_12060
  0120B8  83 c4 04                 add     esp, 4
  0120BB  5d                       pop     ebp
  0120BC  5f                       pop     edi
  0120BD  5e                       pop     esi
  0120BE  59                       pop     ecx
  0120BF  c3                       retn

RenderPolygon_:  ; 120C0
  0120C0  53                       push    ebx
  0120C1  51                       push    ecx
  0120C2  56                       push    esi
  0120C3  57                       push    edi
  0120C4  83 ec 04                 sub     esp, 4
  0120C7  89 d3                    mov     ebx, edx
  0120C9  8a 10                    mov     dl, [eax]
  0120CB  88 15 b4 24 0d 00        mov     _currcolor, dl; D:\SOURCE\PREY\engine.c
  0120D1  8b 50 78                 mov     edx, [eax+78h]
  0120D4  89 15 f0 33 0d 00        mov     __shademap, edx; D:\SOURCE\PREY\texture.c
  0120DA  8a 15 b5 24 0d 00        mov     dl, _currdrawmode; D:\SOURCE\PREY\engine.c
  0120E0  80 fa 01                 cmp     dl, 1
  0120E3  72 0c                    jb      short loc_120F1
  0120E5  76 4a                    jbe     short loc_12131
  0120E7  80 fa 02                 cmp     dl, 2
  0120EA  74 5c                    jz      short loc_12148
  0120EC  e9 71 00 00 00           jmp     loc_12162
  0120F1  84 d2                    test    dl, dl
  0120F3  75 6d                    jnz     short loc_12162
  0120F5  8b 15 9c 24 0d 00        mov     edx, __currentlbrep; D:\SOURCE\PREY\engine.c
  0120FB  a0 90 24 0d 00           mov     al, byte ptr _Red; D:\SOURCE\PREY\engine.c
  012100  89 d7                    mov     edi, edx
  012102  88 04 24                 mov     [esp+14h+var_14], al
  012105  8b 72 0c                 mov     esi, [edx+0Ch]
  012108  8b 42 10                 mov     eax, [edx+10h]
  01210B  39 d6                    cmp     esi, edx
  01210D  74 53                    jz      short loc_12162
  01210F  31 d2                    xor     edx, edx
  012111  8b 4e 08                 mov     ecx, [esi+8]
  012114  8a 14 24                 mov     dl, [esp+14h+var_14]
  012117  8b 5e 04                 mov     ebx, [esi+4]
  01211A  52                       push    edx
  01211B  8b 50 08                 mov     edx, [eax+8]
  01211E  8b 40 04                 mov     eax, [eax+4]
  012121  e8 6a 04 00 00           call    IncrementalLine_; D:\SOURCE\PREY\engine.c
  012126  89 f0                    mov     eax, esi
  012128  8b 76 0c                 mov     esi, [esi+0Ch]
  01212B  39 fe                    cmp     esi, edi
  01212D  75 e0                    jnz     short loc_1210F
  01212F  eb 31                    jmp     short loc_12162
  012131  bb fc 1b 01 00           mov     ebx, offset SolidFillSpan_; D:\SOURCE\PREY\engine.c
  012136  a1 9c 24 0d 00           mov     eax, __currentlbrep; D:\SOURCE\PREY\engine.c
  01213B  89 1d 74 24 0d 00        mov     __span_function, ebx; D:\SOURCE\PREY\engine.c
  012141  e8 ee f9 ff ff           call    SolidFill_; D:\SOURCE\PREY\engine.c
  012146  eb 1a                    jmp     short loc_12162
  012148  ba 40 6a 01 00           mov     edx, offset TextureSpan_; D:\SOURCE\PREY\texture.c
  01214D  8b 0d 9c 24 0d 00        mov     ecx, __currentlbrep; D:\SOURCE\PREY\engine.c
  012153  89 15 74 24 0d 00        mov     __span_function, edx; D:\SOURCE\PREY\engine.c
  012159  89 c2                    mov     edx, eax
  01215B  89 c8                    mov     eax, ecx
  01215D  e8 a6 fc ff ff           call    TexturePolygon_; D:\SOURCE\PREY\engine.c
  012162  83 c4 04                 add     esp, 4
  012165  5f                       pop     edi
  012166  5e                       pop     esi
  012167  59                       pop     ecx
  012168  5b                       pop     ebx
  012169  c3                       retn
  01216A  8b c0                    mov     eax, eax

MakeLinkedBrep_:  ; 1216C
  01216C  51                       push    ecx
  01216D  56                       push    esi
  01216E  57                       push    edi
  01216F  55                       push    ebp
  012170  89 c1                    mov     ecx, eax
  012172  89 d5                    mov     ebp, edx
  012174  89 df                    mov     edi, ebx
  012176  a1 9c 24 0d 00           mov     eax, __currentlbrep; D:\SOURCE\PREY\engine.c
  01217B  89 40 0c                 mov     [eax+0Ch], eax
  01217E  31 f6                    xor     esi, esi
  012180  89 40 10                 mov     [eax+10h], eax
  012183  85 d2                    test    edx, edx
  012185  7e 2b                    jle     short loc_121B2
  012187  8b 19                    mov     ebx, [ecx]
  012189  89 fa                    mov     edx, edi
  01218B  89 d8                    mov     eax, ebx
  01218D  e8 8a f6 ff ff           call    PerspectiveProject_; D:\SOURCE\PREY\engine.c
  012192  8b 43 18                 mov     eax, [ebx+18h]
  012195  8b 15 9c 24 0d 00        mov     edx, __currentlbrep; D:\SOURCE\PREY\engine.c
  01219B  89 50 0c                 mov     [eax+0Ch], edx
  01219E  8b 5a 10                 mov     ebx, [edx+10h]
  0121A1  89 58 10                 mov     [eax+10h], ebx
  0121A4  83 c1 04                 add     ecx, 4
  0121A7  89 43 0c                 mov     [ebx+0Ch], eax
  0121AA  46                       inc     esi
  0121AB  89 42 10                 mov     [edx+10h], eax
  0121AE  39 ee                    cmp     esi, ebp
  0121B0  7c d5                    jl      short loc_12187
  0121B2  5d                       pop     ebp
  0121B3  5f                       pop     edi
  0121B4  5e                       pop     esi
  0121B5  59                       pop     ecx
  0121B6  c3                       retn
  0121B7  90                       nop

RenderBSPTreeBackToFront_:  ; 121B8
  0121B8  53                       push    ebx
  0121B9  51                       push    ecx
  0121BA  56                       push    esi
  0121BB  57                       push    edi
  0121BC  83 ec 08                 sub     esp, 8
  0121BF  89 c7                    mov     edi, eax
  0121C1  89 d6                    mov     esi, edx
  0121C3  85 c0                    test    eax, eax
  0121C5  0f 84 d7 00 00 00        jz      loc_122A2
  0121CB  d9 47 18                 fld     dword ptr [edi+18h]
  0121CE  d8 4a 60                 fmul    dword ptr [edx+60h]
  0121D1  d9 47 18                 fld     dword ptr [edi+18h]
  0121D4  d8 4e 24                 fmul    dword ptr [esi+24h]
  0121D7  d9 47 1c                 fld     dword ptr [edi+1Ch]
  0121DA  d8 4a 64                 fmul    dword ptr [edx+64h]
  0121DD  d9 47 1c                 fld     dword ptr [edi+1Ch]
  0121E0  d8 4e 28                 fmul    dword ptr [esi+28h]
  0121E3  d9 c9                    fxch    st(1)
  0121E5  de c3                    faddp   st(3), st
  0121E7  de c1                    faddp   st(1), st
  0121E9  d9 47 20                 fld     dword ptr [edi+20h]
  0121EC  d8 4e 68                 fmul    dword ptr [esi+68h]
  0121EF  d9 47 20                 fld     dword ptr [edi+20h]
  0121F2  d8 4e 2c                 fmul    dword ptr [esi+2Ch]
  0121F5  8b 15 a4 24 0d 00        mov     edx, __mulcount; D:\SOURCE\PREY\engine.c
  0121FB  d9 ee                    fldz
  0121FD  83 c2 03                 add     edx, 3
  012200  d9 ca                    fxch    st(2)
  012202  de c4                    faddp   st(4), st
  012204  89 15 a4 24 0d 00        mov     __mulcount, edx; D:\SOURCE\PREY\engine.c
  01220A  d9 cb                    fxch    st(3)
  01220C  d8 40 24                 fadd    dword ptr [eax+24h]
  01220F  d9 cb                    fxch    st(3)
  012211  de c2                    faddp   st(2), st
  012213  d9 ca                    fxch    st(2)
  012215  d9 1c 24                 fstp    [esp+18h+var_18]
  012218  8b 04 24                 mov     eax, [esp+18h+var_18]
  01221B  d9 5c 24 04              fstp    [esp+18h+var_14]
  01221F  89 47 28                 mov     [edi+28h], eax
  012222  d8 1c 24                 fcomp   [esp+18h+var_18]
  012225  df e0                    fnstsw  ax
  012227  9e                       sahf
  012228  73 56                    jnb     short loc_12280
  01222A  d9 44 24 04              fld     [esp+18h+var_14]
  01222E  d8 5e 7c                 fcomp   dword ptr [esi+7Ch]
  012231  df e0                    fnstsw  ax
  012233  9e                       sahf
  012234  73 43                    jnb     short loc_12279
  012236  89 f2                    mov     edx, esi
  012238  8b 47 40                 mov     eax, [edi+40h]
  01223B  e8 78 ff ff ff           call    RenderBSPTreeBackToFront_; D:\SOURCE\PREY\engine.c
  012240  83 3d 50 25 04 00 00     cmp     __cellvis, 0; D:\SOURCE\PREY\engine.c
  012247  74 23                    jz      short loc_1226C
  012249  8b 47 04                 mov     eax, [edi+4]
  01224C  8b 15 04 33 0d 00        mov     edx, __currnodevis; D:\SOURCE\PREY\loader.c
  012252  c1 f8 03                 sar     eax, 3
  012255  8b 4f 04                 mov     ecx, [edi+4]
  012258  01 d0                    add     eax, edx
  01225A  31 d2                    xor     edx, edx
  01225C  83 e1 07                 and     ecx, 7
  01225F  8a 10                    mov     dl, [eax]
  012261  b8 01 00 00 00           mov     eax, 1
  012266  d3 e0                    shl     eax, cl
  012268  85 c2                    test    edx, eax
  01226A  74 0d                    jz      short loc_12279
  01226C  89 f3                    mov     ebx, esi
  01226E  0f bf 17                 movsx   edx, word ptr [edi]
  012271  8b 47 30                 mov     eax, [edi+30h]
  012274  e8 cf fd ff ff           call    RenderCoplanarPolys_; D:\SOURCE\PREY\engine.c
  012279  89 f2                    mov     edx, esi
  01227B  8b 47 3c                 mov     eax, [edi+3Ch]
  01227E  eb 1d                    jmp     short loc_1229D
  012280  d9 46 7c                 fld     dword ptr [esi+7Ch]
  012283  d9 e0                    fchs
  012285  d8 5c 24 04              fcomp   [esp+18h+var_14]
  012289  df e0                    fnstsw  ax
  01228B  9e                       sahf
  01228C  73 0a                    jnb     short loc_12298
  01228E  89 f2                    mov     edx, esi
  012290  8b 47 3c                 mov     eax, [edi+3Ch]
  012293  e8 20 ff ff ff           call    RenderBSPTreeBackToFront_; D:\SOURCE\PREY\engine.c
  012298  89 f2                    mov     edx, esi
  01229A  8b 47 40                 mov     eax, [edi+40h]
  01229D  e8 16 ff ff ff           call    RenderBSPTreeBackToFront_; D:\SOURCE\PREY\engine.c
  0122A2  83 c4 08                 add     esp, 8
  0122A5  5f                       pop     edi
  0122A6  5e                       pop     esi
  0122A7  59                       pop     ecx
  0122A8  5b                       pop     ebx
  0122A9  c3                       retn
  0122AA  8b c0                    mov     eax, eax

SideOfPlane_:  ; 122AC
  0122AC  83 ec 04                 sub     esp, 4
  0122AF  d9 40 18                 fld     dword ptr [eax+18h]
  0122B2  d8 4a 60                 fmul    dword ptr [edx+60h]
  0122B5  d9 40 18                 fld     dword ptr [eax+18h]
  0122B8  d8 4a 24                 fmul    dword ptr [edx+24h]
  0122BB  d9 40 1c                 fld     dword ptr [eax+1Ch]
  0122BE  d8 4a 64                 fmul    dword ptr [edx+64h]
  0122C1  d9 40 1c                 fld     dword ptr [eax+1Ch]
  0122C4  d8 4a 28                 fmul    dword ptr [edx+28h]
  0122C7  d9 c9                    fxch    st(1)
  0122C9  de c3                    faddp   st(3), st
  0122CB  de c1                    faddp   st(1), st
  0122CD  d9 40 20                 fld     dword ptr [eax+20h]
  0122D0  d8 4a 68                 fmul    dword ptr [edx+68h]
  0122D3  d9 40 20                 fld     dword ptr [eax+20h]
  0122D6  d8 4a 2c                 fmul    dword ptr [edx+2Ch]
  0122D9  d9 c9                    fxch    st(1)
  0122DB  de c3                    faddp   st(3), st
  0122DD  de c1                    faddp   st(1), st
  0122DF  d9 c9                    fxch    st(1)
  0122E1  d8 40 24                 fadd    dword ptr [eax+24h]
  0122E4  d9 c9                    fxch    st(1)
  0122E6  d9 1b                    fstp    dword ptr [ebx]
  0122E8  83 c4 04                 add     esp, 4
  0122EB  c3                       retn

RenderBSPTreeFrontToBack_:  ; 122EC
  0122EC  53                       push    ebx
  0122ED  51                       push    ecx
  0122EE  56                       push    esi
  0122EF  57                       push    edi
  0122F0  83 ec 08                 sub     esp, 8
  0122F3  89 c7                    mov     edi, eax
  0122F5  89 d6                    mov     esi, edx
  0122F7  85 c0                    test    eax, eax
  0122F9  0f 84 d7 00 00 00        jz      loc_123D6
  0122FF  d9 47 18                 fld     dword ptr [edi+18h]
  012302  d8 4a 60                 fmul    dword ptr [edx+60h]
  012305  d9 47 18                 fld     dword ptr [edi+18h]
  012308  d8 4e 24                 fmul    dword ptr [esi+24h]
  01230B  d9 47 1c                 fld     dword ptr [edi+1Ch]
  01230E  d8 4a 64                 fmul    dword ptr [edx+64h]
  012311  d9 47 1c                 fld     dword ptr [edi+1Ch]
  012314  d8 4e 28                 fmul    dword ptr [esi+28h]
  012317  d9 c9                    fxch    st(1)
  012319  de c3                    faddp   st(3), st
  01231B  de c1                    faddp   st(1), st
  01231D  d9 47 20                 fld     dword ptr [edi+20h]
  012320  d8 4e 68                 fmul    dword ptr [esi+68h]
  012323  d9 47 20                 fld     dword ptr [edi+20h]
  012326  d8 4e 2c                 fmul    dword ptr [esi+2Ch]
  012329  8b 15 a4 24 0d 00        mov     edx, __mulcount; D:\SOURCE\PREY\engine.c
  01232F  d9 ee                    fldz
  012331  83 c2 03                 add     edx, 3
  012334  d9 ca                    fxch    st(2)
  012336  de c4                    faddp   st(4), st
  012338  89 15 a4 24 0d 00        mov     __mulcount, edx; D:\SOURCE\PREY\engine.c
  01233E  d9 cb                    fxch    st(3)
  012340  d8 40 24                 fadd    dword ptr [eax+24h]
  012343  d9 cb                    fxch    st(3)
  012345  de c2                    faddp   st(2), st
  012347  d9 ca                    fxch    st(2)
  012349  d9 1c 24                 fstp    [esp+18h+var_18]
  01234C  8b 04 24                 mov     eax, [esp+18h+var_18]
  01234F  d9 5c 24 04              fstp    [esp+18h+var_14]
  012353  89 47 28                 mov     [edi+28h], eax
  012356  d8 1c 24                 fcomp   [esp+18h+var_18]
  012359  df e0                    fnstsw  ax
  01235B  9e                       sahf
  01235C  73 56                    jnb     short loc_123B4
  01235E  89 f2                    mov     edx, esi
  012360  8b 47 3c                 mov     eax, [edi+3Ch]
  012363  e8 84 ff ff ff           call    RenderBSPTreeFrontToBack_; D:\SOURCE\PREY\engine.c
  012368  d9 44 24 04              fld     [esp+18h+var_14]
  01236C  d8 5e 7c                 fcomp   dword ptr [esi+7Ch]
  01236F  df e0                    fnstsw  ax
  012371  9e                       sahf
  012372  73 62                    jnb     short loc_123D6
  012374  83 3d 50 25 04 00 00     cmp     __cellvis, 0; D:\SOURCE\PREY\engine.c
  01237B  74 23                    jz      short loc_123A0
  01237D  8b 47 04                 mov     eax, [edi+4]
  012380  8b 15 04 33 0d 00        mov     edx, __currnodevis; D:\SOURCE\PREY\loader.c
  012386  c1 f8 03                 sar     eax, 3
  012389  8b 4f 04                 mov     ecx, [edi+4]
  01238C  01 d0                    add     eax, edx
  01238E  31 d2                    xor     edx, edx
  012390  83 e1 07                 and     ecx, 7
  012393  8a 10                    mov     dl, [eax]
  012395  b8 01 00 00 00           mov     eax, 1
  01239A  d3 e0                    shl     eax, cl
  01239C  85 c2                    test    edx, eax
  01239E  74 0d                    jz      short loc_123AD
  0123A0  89 f3                    mov     ebx, esi
  0123A2  0f bf 17                 movsx   edx, word ptr [edi]
  0123A5  8b 47 30                 mov     eax, [edi+30h]
  0123A8  e8 9b fc ff ff           call    RenderCoplanarPolys_; D:\SOURCE\PREY\engine.c
  0123AD  89 f2                    mov     edx, esi
  0123AF  8b 47 40                 mov     eax, [edi+40h]
  0123B2  eb 1d                    jmp     short loc_123D1
  0123B4  89 f2                    mov     edx, esi
  0123B6  8b 47 40                 mov     eax, [edi+40h]
  0123B9  e8 2e ff ff ff           call    RenderBSPTreeFrontToBack_; D:\SOURCE\PREY\engine.c
  0123BE  d9 46 7c                 fld     dword ptr [esi+7Ch]
  0123C1  d9 e0                    fchs
  0123C3  d8 5c 24 04              fcomp   [esp+18h+var_14]
  0123C7  df e0                    fnstsw  ax
  0123C9  9e                       sahf
  0123CA  73 0a                    jnb     short loc_123D6
  0123CC  89 f2                    mov     edx, esi
  0123CE  8b 47 3c                 mov     eax, [edi+3Ch]
  0123D1  e8 16 ff ff ff           call    RenderBSPTreeFrontToBack_; D:\SOURCE\PREY\engine.c
  0123D6  83 c4 08                 add     esp, 8
  0123D9  5f                       pop     edi
  0123DA  5e                       pop     esi
  0123DB  59                       pop     ecx
  0123DC  5b                       pop     ebx
  0123DD  c3                       retn
  0123DE  8b c0                    mov     eax, eax

ViewerIncell_:  ; 123E0
  0123E0  53                       push    ebx
  0123E1  51                       push    ecx
  0123E2  89 c3                    mov     ebx, eax
  0123E4  8b 52 2c                 mov     edx, [edx+2Ch]
  0123E7  85 d2                    test    edx, edx
  0123E9  74 3c                    jz      short loc_12427
  0123EB  d9 42 18                 fld     dword ptr [edx+18h]
  0123EE  d8 4b 60                 fmul    dword ptr [ebx+60h]
  0123F1  d9 42 1c                 fld     dword ptr [edx+1Ch]
  0123F4  d8 4b 64                 fmul    dword ptr [ebx+64h]
  0123F7  de c1                    faddp   st(1), st
  0123F9  d9 42 20                 fld     dword ptr [edx+20h]
  0123FC  d8 4b 68                 fmul    dword ptr [ebx+68h]
  0123FF  de c1                    faddp   st(1), st
  012401  d8 42 24                 fadd    dword ptr [edx+24h]
  012404  d9 ee                    fldz
  012406  de d9                    fcompp
  012408  df e0                    fnstsw  ax
  01240A  9e                       sahf
  01240B  73 13                    jnb     short loc_12420
  01240D  8b 4a 3c                 mov     ecx, [edx+3Ch]
  012410  85 c9                    test    ecx, ecx
  012412  75 08                    jnz     short loc_1241C
  012414  8b 52 08                 mov     edx, [edx+8]
  012417  89 d0                    mov     eax, edx
  012419  59                       pop     ecx
  01241A  5b                       pop     ebx
  01241B  c3                       retn
  01241C  89 ca                    mov     edx, ecx
  01241E  eb 03                    jmp     short loc_12423
  012420  8b 52 40                 mov     edx, [edx+40h]
  012423  85 d2                    test    edx, edx
  012425  75 c4                    jnz     short loc_123EB
  012427  ba ff ff ff ff           mov     edx, 0FFFFFFFFh
  01242C  89 d0                    mov     eax, edx
  01242E  59                       pop     ecx
  01242F  5b                       pop     ebx
  012430  c3                       retn
  012431  8d 40 00                 lea     eax, [eax+0]

DecompressCell_:  ; 12434
  012434  53                       push    ebx
  012435  51                       push    ecx
  012436  56                       push    esi
  012437  c1 e2 05                 shl     edx, 5
  01243A  8b 70 3c                 mov     esi, [eax+3Ch]
  01243D  b9 ff 00 00 00           mov     ecx, 0FFh
  012442  01 d6                    add     esi, edx
  012444  8b 1d 10 33 0d 00        mov     ebx, __numincellbytes; D:\SOURCE\PREY\loader.c
  01244A  8b 15 18 33 0d 00        mov     edx, __currincellvis; D:\SOURCE\PREY\loader.c
  012450  8b 46 1c                 mov     eax, [esi+1Ch]
  012453  e8 20 00 00 00           call    RLE_Decompress_; D:\SOURCE\PREY\engine.c
  012458  b9 ff 00 00 00           mov     ecx, 0FFh
  01245D  8b 1d 00 33 0d 00        mov     ebx, __numnodebytes; D:\SOURCE\PREY\loader.c
  012463  8b 15 04 33 0d 00        mov     edx, __currnodevis; D:\SOURCE\PREY\loader.c
  012469  8b 46 18                 mov     eax, [esi+18h]
  01246C  e8 07 00 00 00           call    RLE_Decompress_; D:\SOURCE\PREY\engine.c
  012471  5e                       pop     esi
  012472  59                       pop     ecx
  012473  5b                       pop     ebx
  012474  c3                       retn
  012475  8d 40 00                 lea     eax, [eax+0]

RLE_Decompress_:  ; 12478
  012478  56                       push    esi
  012479  57                       push    edi
  01247A  55                       push    ebp
  01247B  83 ec 04                 sub     esp, 4
  01247E  89 c6                    mov     esi, eax
  012480  89 d7                    mov     edi, edx
  012482  88 0c 24                 mov     [esp+10h+var_10], cl
  012485  8d 2c 1a                 lea     ebp, [edx+ebx]
  012488  8a 24 24                 mov     ah, [esp+10h+var_10]
  01248B  8a 16                    mov     dl, [esi]
  01248D  46                       inc     esi
  01248E  38 e2                    cmp     dl, ah
  012490  74 06                    jz      short loc_12498
  012492  47                       inc     edi
  012493  88 57 ff                 mov     [edi-1], dl
  012496  eb 27                    jmp     short loc_124BF
  012498  89 f3                    mov     ebx, esi
  01249A  46                       inc     esi
  01249B  30 ed                    xor     ch, ch
  01249D  8a 16                    mov     dl, [esi]
  01249F  8a 4e ff                 mov     cl, [esi-1]
  0124A2  8a 1b                    mov     bl, [ebx]
  0124A4  81 e3 ff 00 00 00        and     ebx, 0FFh
  0124AA  81 e2 ff 00 00 00        and     edx, 0FFh
  0124B0  89 f8                    mov     eax, edi
  0124B2  e8 59 97 00 00           call    memset_; set386
  0124B7  31 d2                    xor     edx, edx
  0124B9  66 89 ca                 mov     dx, cx
  0124BC  46                       inc     esi
  0124BD  01 d7                    add     edi, edx
  0124BF  39 ef                    cmp     edi, ebp
  0124C1  72 c5                    jb      short loc_12488
  0124C3  83 c4 04                 add     esp, 4
  0124C6  5d                       pop     ebp
  0124C7  5f                       pop     edi
  0124C8  5e                       pop     esi
  0124C9  c3                       retn
  0124CA  8b c0                    mov     eax, eax

DrawBox_:  ; 124CC
  0124CC  56                       push    esi
  0124CD  57                       push    edi
  0124CE  55                       push    ebp
  0124CF  83 ec 08                 sub     esp, 8
  0124D2  66 89 44 24 04           mov     [esp+14h+var_10], ax
  0124D7  89 d7                    mov     edi, edx
  0124D9  89 de                    mov     esi, ebx
  0124DB  0f bf d3                 movsx   edx, bx
  0124DE  4a                       dec     edx
  0124DF  89 d0                    mov     eax, edx
  0124E1  c1 fa 1f                 sar     edx, 1Fh
  0124E4  2b c2                    sub     eax, edx
  0124E6  d1 f8                    sar     eax, 1
  0124E8  8b 54 24 02              mov     edx, [esp+2]
  0124EC  c1 fa 10                 sar     edx, 10h
  0124EF  98                       cwde
  0124F0  89 d3                    mov     ebx, edx
  0124F2  29 c3                    sub     ebx, eax
  0124F4  85 db                    test    ebx, ebx
  0124F6  0f 8c 8d 00 00 00        jl      loc_12589
  0124FC  8d 1c 02                 lea     ebx, [edx+eax]
  0124FF  81 fb 3f 01 00 00        cmp     ebx, 13Fh
  012505  0f 8f 7e 00 00 00        jg      loc_12589
  01250B  0f bf df                 movsx   ebx, di
  01250E  89 dd                    mov     ebp, ebx
  012510  29 c5                    sub     ebp, eax
  012512  85 ed                    test    ebp, ebp
  012514  0f 8c 6f 00 00 00        jl      loc_12589
  01251A  8d 3c 03                 lea     edi, [ebx+eax]
  01251D  81 ff c7 00 00 00        cmp     edi, 0C7h
  012523  7f 64                    jg      short loc_12589
  012525  8b 2c ad 20 3f 08 00     mov     ebp, _ylookup[ebp*4]; D:\SOURCE\PREY\engine.c
  01252C  01 d5                    add     ebp, edx
  01252E  8b 1d ac 24 0d 00        mov     ebx, _display_buffer; D:\SOURCE\PREY\engine.c
  012534  29 c5                    sub     ebp, eax
  012536  89 1c 24                 mov     [esp+14h+var_14], ebx
  012539  01 eb                    add     ebx, ebp
  01253B  03 14 bd 20 3f 08 00     add     edx, _ylookup[edi*4]; D:\SOURCE\PREY\engine.c
  012542  29 c2                    sub     edx, eax
  012544  89 d0                    mov     eax, edx
  012546  03 04 24                 add     eax, [esp+14h+var_14]
  012549  89 da                    mov     edx, ebx
  01254B  39 c3                    cmp     ebx, eax
  01254D  77 10                    ja      short loc_1255F
  01254F  81 c2 40 01 00 00        add     edx, 140h
  012555  88 8a c0 fe ff ff        mov     [edx-140h], cl
  01255B  39 c2                    cmp     edx, eax
  01255D  76 f0                    jbe     short loc_1254F
  01255F  31 d2                    xor     edx, edx
  012561  66 85 f6                 test    si, si
  012564  7e 0d                    jle     short loc_12573
  012566  40                       inc     eax
  012567  88 0b                    mov     [ebx], cl
  012569  43                       inc     ebx
  01256A  42                       inc     edx
  01256B  88 48 ff                 mov     [eax-1], cl
  01256E  66 39 f2                 cmp     dx, si
  012571  7c f3                    jl      short loc_12566
  012573  89 da                    mov     edx, ebx
  012575  39 c3                    cmp     ebx, eax
  012577  77 10                    ja      short loc_12589
  012579  81 c2 40 01 00 00        add     edx, 140h
  01257F  88 8a c0 fe ff ff        mov     [edx-140h], cl
  012585  39 c2                    cmp     edx, eax
  012587  76 f0                    jbe     short loc_12579
  012589  83 c4 08                 add     esp, 8
  01258C  5d                       pop     ebp
  01258D  5f                       pop     edi
  01258E  5e                       pop     esi
  01258F  c3                       retn

IncrementalLine_:  ; 12590
  012590  56                       push    esi
  012591  57                       push    edi
  012592  55                       push    ebp
  012593  83 ec 0c                 sub     esp, 0Ch
  012596  89 c6                    mov     esi, eax
  012598  89 d7                    mov     edi, edx
  01259A  89 5c 24 08              mov     [esp+18h+var_10], ebx
  01259E  89 4c 24 04              mov     [esp+18h+var_14], ecx
  0125A2  89 c8                    mov     eax, ecx
  0125A4  29 d0                    sub     eax, edx
  0125A6  99                       cdq
  0125A7  31 d0                    xor     eax, edx
  0125A9  29 d0                    sub     eax, edx
  0125AB  89 c3                    mov     ebx, eax
  0125AD  8b 44 24 08              mov     eax, [esp+18h+var_10]
  0125B1  29 f0                    sub     eax, esi
  0125B3  99                       cdq
  0125B4  31 d0                    xor     eax, edx
  0125B6  29 d0                    sub     eax, edx
  0125B8  39 c3                    cmp     ebx, eax
  0125BA  0f 8e ef 00 00 00        jle     loc_126AF
  0125C0  89 fa                    mov     edx, edi
  0125C2  89 c8                    mov     eax, ecx
  0125C4  c1 fa 10                 sar     edx, 10h
  0125C7  c1 f8 10                 sar     eax, 10h
  0125CA  29 d0                    sub     eax, edx
  0125CC  0f 84 ae 01 00 00        jz      loc_12780
  0125D2  39 cf                    cmp     edi, ecx
  0125D4  7e 12                    jle     short loc_125E8
  0125D6  89 f8                    mov     eax, edi
  0125D8  89 cf                    mov     edi, ecx
  0125DA  89 44 24 04              mov     [esp+18h+var_14], eax
  0125DE  89 f0                    mov     eax, esi
  0125E0  8b 74 24 08              mov     esi, [esp+18h+var_10]
  0125E4  89 44 24 08              mov     [esp+18h+var_10], eax
  0125E8  8b 5c 24 04              mov     ebx, [esp+18h+var_14]
  0125EC  8b 44 24 08              mov     eax, [esp+18h+var_10]
  0125F0  29 fb                    sub     ebx, edi
  0125F2  29 f0                    sub     eax, esi
  0125F4  99                       cdq
  0125F5  0f a4 c2 10              shld    edx, eax, 10h
  0125F9  c1 e0 10                 shl     eax, 10h
  0125FC  f7 fb                    idiv    ebx
  0125FE  89 fa                    mov     edx, edi
  012600  f7 da                    neg     edx
  012602  89 c5                    mov     ebp, eax
  012604  81 e2 ff ff 00 00        and     edx, 0FFFFh
  01260A  89 c3                    mov     ebx, eax
  01260C  89 d0                    mov     eax, edx
  01260E  f7 eb                    imul    ebx
  012610  05 00 80 00 00           add     eax, 8000h
  012615  83 d2 00                 adc     edx, 0
  012618  0f ac d0 10              shrd    eax, edx, 10h
  01261C  8d 1c 06                 lea     ebx, [esi+eax]
  01261F  8b 44 24 04              mov     eax, [esp+18h+var_14]
  012623  c1 f8 10                 sar     eax, 10h
  012626  89 fa                    mov     edx, edi
  012628  89 04 24                 mov     [esp+18h+var_18], eax
  01262B  c1 fa 10                 sar     edx, 10h
  01262E  8b 3c 24                 mov     edi, [esp+18h+var_18]
  012631  8d 0c 95 00 00 00 00     lea     ecx, ds:0[edx*4]
  012638  c1 e7 02                 shl     edi, 2
  01263B  89 c8                    mov     eax, ecx
  01263D  39 f9                    cmp     ecx, edi
  01263F  7d 25                    jge     short loc_12666
  012641  89 d9                    mov     ecx, ebx
  012643  8b b0 20 3f 08 00        mov     esi, _ylookup[eax]; D:\SOURCE\PREY\engine.c
  012649  c1 f9 10                 sar     ecx, 10h
  01264C  83 c0 04                 add     eax, 4
  01264F  01 f1                    add     ecx, esi
  012651  8b 35 ac 24 0d 00        mov     esi, _display_buffer; D:\SOURCE\PREY\engine.c
  012657  42                       inc     edx
  012658  01 ce                    add     esi, ecx
  01265A  8a 4c 24 1c              mov     cl, [esp+18h+arg_0]
  01265E  01 eb                    add     ebx, ebp
  012660  88 0e                    mov     [esi], cl
  012662  39 f8                    cmp     eax, edi
  012664  7c db                    jl      short loc_12641
  012666  8b 44 24 04              mov     eax, [esp+18h+var_14]
  01266A  8b 7c 24 04              mov     edi, [esp+18h+var_14]
  01266E  66 31 c0                 xor     ax, ax
  012671  89 eb                    mov     ebx, ebp
  012673  29 f8                    sub     eax, edi
  012675  8b 6c 24 08              mov     ebp, [esp+18h+var_10]
  012679  f7 eb                    imul    ebx
  01267B  05 00 80 00 00           add     eax, 8000h
  012680  83 d2 00                 adc     edx, 0
  012683  0f ac d0 10              shrd    eax, edx, 10h
  012687  01 e8                    add     eax, ebp
  012689  8b 14 24                 mov     edx, [esp+18h+var_18]
  01268C  c1 f8 10                 sar     eax, 10h
  01268F  8b 1c 95 20 3f 08 00     mov     ebx, _ylookup[edx*4]; D:\SOURCE\PREY\engine.c
  012696  8b 15 ac 24 0d 00        mov     edx, _display_buffer; D:\SOURCE\PREY\engine.c
  01269C  01 d8                    add     eax, ebx
  01269E  01 d0                    add     eax, edx
  0126A0  8a 54 24 1c              mov     dl, [esp+18h+arg_0]
  0126A4  88 10                    mov     [eax], dl
  0126A6  83 c4 0c                 add     esp, 0Ch
  0126A9  5d                       pop     ebp
  0126AA  5f                       pop     edi
  0126AB  5e                       pop     esi
  0126AC  c2 04 00                 retn    4
  0126AF  89 f0                    mov     eax, esi
  0126B1  8b 54 24 08              mov     edx, [esp+18h+var_10]
  0126B5  c1 f8 10                 sar     eax, 10h
  0126B8  c1 fa 10                 sar     edx, 10h
  0126BB  29 c2                    sub     edx, eax
  0126BD  0f 84 bd 00 00 00        jz      loc_12780
  0126C3  8b 54 24 08              mov     edx, [esp+18h+var_10]
  0126C7  39 d6                    cmp     esi, edx
  0126C9  7e 10                    jle     short loc_126DB
  0126CB  89 f0                    mov     eax, esi
  0126CD  89 d6                    mov     esi, edx
  0126CF  89 44 24 08              mov     [esp+18h+var_10], eax
  0126D3  89 f8                    mov     eax, edi
  0126D5  89 cf                    mov     edi, ecx
  0126D7  89 44 24 04              mov     [esp+18h+var_14], eax
  0126DB  8b 5c 24 08              mov     ebx, [esp+18h+var_10]
  0126DF  8b 44 24 04              mov     eax, [esp+18h+var_14]
  0126E3  29 f3                    sub     ebx, esi
  0126E5  29 f8                    sub     eax, edi
  0126E7  99                       cdq
  0126E8  0f a4 c2 10              shld    edx, eax, 10h
  0126EC  c1 e0 10                 shl     eax, 10h
  0126EF  f7 fb                    idiv    ebx
  0126F1  89 f2                    mov     edx, esi
  0126F3  f7 da                    neg     edx
  0126F5  89 c5                    mov     ebp, eax
  0126F7  81 e2 ff ff 00 00        and     edx, 0FFFFh
  0126FD  89 c3                    mov     ebx, eax
  0126FF  89 d0                    mov     eax, edx
  012701  f7 eb                    imul    ebx
  012703  05 00 80 00 00           add     eax, 8000h
  012708  83 d2 00                 adc     edx, 0
  01270B  0f ac d0 10              shrd    eax, edx, 10h
  01270F  8d 1c 07                 lea     ebx, [edi+eax]
  012712  89 f0                    mov     eax, esi
  012714  8b 7c 24 08              mov     edi, [esp+18h+var_10]
  012718  c1 f8 10                 sar     eax, 10h
  01271B  c1 ff 10                 sar     edi, 10h
  01271E  39 f8                    cmp     eax, edi
  012720  7d 23                    jge     short loc_12745
  012722  89 da                    mov     edx, ebx
  012724  c1 fa 10                 sar     edx, 10h
  012727  8b 0c 95 20 3f 08 00     mov     ecx, _ylookup[edx*4]; D:\SOURCE\PREY\engine.c
  01272E  8b 15 ac 24 0d 00        mov     edx, _display_buffer; D:\SOURCE\PREY\engine.c
  012734  01 c1                    add     ecx, eax
  012736  01 eb                    add     ebx, ebp
  012738  01 ca                    add     edx, ecx
  01273A  8a 4c 24 1c              mov     cl, [esp+18h+arg_0]
  01273E  40                       inc     eax
  01273F  88 0a                    mov     [edx], cl
  012741  39 f8                    cmp     eax, edi
  012743  7c dd                    jl      short loc_12722
  012745  8b 44 24 08              mov     eax, [esp+18h+var_10]
  012749  8b 4c 24 08              mov     ecx, [esp+18h+var_10]
  01274D  66 31 c0                 xor     ax, ax
  012750  89 eb                    mov     ebx, ebp
  012752  29 c8                    sub     eax, ecx
  012754  8b 74 24 04              mov     esi, [esp+18h+var_14]
  012758  f7 eb                    imul    ebx
  01275A  05 00 80 00 00           add     eax, 8000h
  01275F  83 d2 00                 adc     edx, 0
  012762  0f ac d0 10              shrd    eax, edx, 10h
  012766  01 f0                    add     eax, esi
  012768  c1 f8 10                 sar     eax, 10h
  01276B  8b 2c 85 20 3f 08 00     mov     ebp, _ylookup[eax*4]; D:\SOURCE\PREY\engine.c
  012772  a1 ac 24 0d 00           mov     eax, _display_buffer; D:\SOURCE\PREY\engine.c
  012777  01 ef                    add     edi, ebp
  012779  8a 54 24 1c              mov     dl, [esp+18h+arg_0]
  01277D  88 14 07                 mov     [edi+eax], dl
  012780  83 c4 0c                 add     esp, 0Ch
  012783  5d                       pop     ebp
  012784  5f                       pop     edi
  012785  5e                       pop     esi
  012786  c2 04 00                 retn    4
  012789  8d 40 00                 lea     eax, [eax+0]

BresenhamLine_:  ; 1278C
  01278C  56                       push    esi
  01278D  57                       push    edi
  01278E  55                       push    ebp
  01278F  83 ec 10                 sub     esp, 10h
  012792  89 c5                    mov     ebp, eax
  012794  89 5c 24 04              mov     [esp+1Ch+var_18], ebx
  012798  89 d0                    mov     eax, edx
  01279A  89 de                    mov     esi, ebx
  01279C  29 ee                    sub     esi, ebp
  01279E  ba 01 00 00 00           mov     edx, 1
  0127A3  01 f6                    add     esi, esi
  0127A5  89 54 24 08              mov     [esp+1Ch+var_14], edx
  0127A9  85 f6                    test    esi, esi
  0127AB  7d 0b                    jge     short loc_127B8
  0127AD  bb ff ff ff ff           mov     ebx, 0FFFFFFFFh
  0127B2  f7 de                    neg     esi
  0127B4  89 5c 24 08              mov     [esp+1Ch+var_14], ebx
  0127B8  c7 44 24 0c 40 01 00 00  mov     [esp+1Ch+var_10], 140h
  0127C0  89 cf                    mov     edi, ecx
  0127C2  29 c7                    sub     edi, eax
  0127C4  01 ff                    add     edi, edi
  0127C6  85 ff                    test    edi, edi
  0127C8  7d 0b                    jge     short loc_127D5
  0127CA  ba c0 fe ff ff           mov     edx, 0FFFFFEC0h
  0127CF  f7 df                    neg     edi
  0127D1  89 54 24 0c              mov     [esp+1Ch+var_10], edx
  0127D5  89 ea                    mov     edx, ebp
  0127D7  8b 04 85 20 3f 08 00     mov     eax, _ylookup[eax*4]; D:\SOURCE\PREY\engine.c
  0127DE  39 fe                    cmp     esi, edi
  0127E0  7e 38                    jle     short loc_1281A
  0127E2  89 f3                    mov     ebx, esi
  0127E4  89 f9                    mov     ecx, edi
  0127E6  d1 fb                    sar     ebx, 1
  0127E8  29 d9                    sub     ecx, ebx
  0127EA  89 cb                    mov     ebx, ecx
  0127EC  8b 2d ac 24 0d 00        mov     ebp, _display_buffer; D:\SOURCE\PREY\engine.c
  0127F2  8d 0c 10                 lea     ecx, [eax+edx]
  0127F5  01 cd                    add     ebp, ecx
  0127F7  8a 4c 24 20              mov     cl, [esp+1Ch+arg_0]
  0127FB  88 4d 00                 mov     [ebp+0], cl
  0127FE  3b 54 24 04              cmp     edx, [esp+1Ch+var_18]
  012802  74 59                    jz      short loc_1285D
  012804  85 db                    test    ebx, ebx
  012806  7c 08                    jl      short loc_12810
  012808  8b 4c 24 0c              mov     ecx, [esp+1Ch+var_10]
  01280C  29 f3                    sub     ebx, esi
  01280E  01 c8                    add     eax, ecx
  012810  8b 6c 24 08              mov     ebp, [esp+1Ch+var_14]
  012814  01 fb                    add     ebx, edi
  012816  01 ea                    add     edx, ebp
  012818  eb d2                    jmp     short loc_127EC
  01281A  89 fb                    mov     ebx, edi
  01281C  89 f5                    mov     ebp, esi
  01281E  d1 fb                    sar     ebx, 1
  012820  8b 0c 8d 20 3f 08 00     mov     ecx, _ylookup[ecx*4]; D:\SOURCE\PREY\engine.c
  012827  29 dd                    sub     ebp, ebx
  012829  89 0c 24                 mov     [esp+1Ch+var_1C], ecx
  01282C  89 eb                    mov     ebx, ebp
  01282E  8b 2d ac 24 0d 00        mov     ebp, _display_buffer; D:\SOURCE\PREY\engine.c
  012834  8d 0c 10                 lea     ecx, [eax+edx]
  012837  01 cd                    add     ebp, ecx
  012839  8a 4c 24 20              mov     cl, [esp+1Ch+arg_0]
  01283D  88 4d 00                 mov     [ebp+0], cl
  012840  8b 0c 24                 mov     ecx, [esp+1Ch+var_1C]
  012843  39 c8                    cmp     eax, ecx
  012845  74 16                    jz      short loc_1285D
  012847  85 db                    test    ebx, ebx
  012849  7c 08                    jl      short loc_12853
  01284B  8b 6c 24 08              mov     ebp, [esp+1Ch+var_14]
  01284F  29 fb                    sub     ebx, edi
  012851  01 ea                    add     edx, ebp
  012853  8b 4c 24 0c              mov     ecx, [esp+1Ch+var_10]
  012857  01 f3                    add     ebx, esi
  012859  01 c8                    add     eax, ecx
  01285B  eb d1                    jmp     short loc_1282E
  01285D  83 c4 10                 add     esp, 10h
  012860  5d                       pop     ebp
  012861  5f                       pop     edi
  012862  5e                       pop     esi
  012863  c2 04 00                 retn    4
  012866  00 00 00 00 00 00 00 00 00 00 align 10h
