
TexturePrep_:  ; 162C0
  0162C0  53                       push    ebx
  0162C1  51                       push    ecx
  0162C2  56                       push    esi
  0162C3  57                       push    edi
  0162C4  55                       push    ebp
  0162C5  83 ec 5c                 sub     esp, 5Ch
  0162C8  89 44 24 58              mov     [esp+70h+var_18], eax
  0162CC  89 d5                    mov     ebp, edx
  0162CE  83 3d e4 33 0d 00 00     cmp     __miplevel, 0; D:\SOURCE\PREY\texture.c
  0162D5  7d 08                    jge     short loc_162DF
  0162D7  31 db                    xor     ebx, ebx
  0162D9  89 1d e4 33 0d 00        mov     __miplevel, ebx; D:\SOURCE\PREY\texture.c
  0162DF  8b 44 24 58              mov     eax, [esp+70h+var_18]
  0162E3  8b 15 e4 33 0d 00        mov     edx, __miplevel; D:\SOURCE\PREY\texture.c
  0162E9  8b 40 5c                 mov     eax, [eax+5Ch]
  0162EC  8b 54 50 02              mov     edx, [eax+edx*2+2]
  0162F0  c1 fa 10                 sar     edx, 10h
  0162F3  01 d0                    add     eax, edx
  0162F5  ba 06 00 00 00           mov     edx, 6
  0162FA  a3 f8 33 0d 00           mov     __texture, eax; D:\SOURCE\PREY\texture.c
  0162FF  a1 e4 33 0d 00           mov     eax, __miplevel; D:\SOURCE\PREY\texture.c
  016304  29 c2                    sub     edx, eax
  016306  83 c0 10                 add     eax, 10h
  016309  8b 0d e4 33 0d 00        mov     ecx, __miplevel; D:\SOURCE\PREY\texture.c
  01630F  a3 b4 33 0d 00           mov     __rightshift, eax; D:\SOURCE\PREY\texture.c
  016314  b8 3f 00 00 00           mov     eax, 3Fh ; '?'
  016319  d3 f8                    sar     eax, cl
  01631B  a3 9c 33 0d 00           mov     __maxu, eax; D:\SOURCE\PREY\texture.c
  016320  a3 98 33 0d 00           mov     __maxv, eax; D:\SOURCE\PREY\texture.c
  016325  a1 f8 33 0d 00           mov     eax, __texture; D:\SOURCE\PREY\texture.c
  01632A  a3 d4 33 0d 00           mov     _RASTER_srcptr, eax; D:\SOURCE\PREY\texture.c
  01632F  8b 44 24 58              mov     eax, [esp+70h+var_18]
  016333  8b 40 7c                 mov     eax, [eax+7Ch]
  016336  89 15 b8 33 0d 00        mov     __leftshift, edx; D:\SOURCE\PREY\texture.c
  01633C  a3 dc 33 0d 00           mov     _RASTER_vlookup, eax; D:\SOURCE\PREY\texture.c
  016341  a1 38 33 0d 00           mov     eax, _colormap; D:\SOURCE\PREY\surface.c
  016346  89 15 88 33 0d 00        mov     _RASTER_vshift, edx; D:\SOURCE\PREY\texture.c
  01634C  a3 7c 33 0d 00           mov     _RASTER_colormap, eax; D:\SOURCE\PREY\texture.c
  016351  a1 f0 33 0d 00           mov     eax, __shademap; D:\SOURCE\PREY\texture.c
  016356  ba 04 00 00 00           mov     edx, 4
  01635B  a3 94 33 0d 00           mov     _RASTER_shademap, eax; D:\SOURCE\PREY\texture.c
  016360  a1 b4 33 0d 00           mov     eax, __rightshift; D:\SOURCE\PREY\texture.c
  016365  29 ca                    sub     edx, ecx
  016367  a3 90 33 0d 00           mov     _RASTER_fracshift, eax; D:\SOURCE\PREY\texture.c
  01636C  a1 98 33 0d 00           mov     eax, __maxv; D:\SOURCE\PREY\texture.c
  016371  89 15 8c 33 0d 00        mov     _RASTER_shadeshift, edx; D:\SOURCE\PREY\texture.c
  016377  a3 b0 33 0d 00           mov     _RASTER_vand, eax; D:\SOURCE\PREY\texture.c
  01637C  a3 ac 33 0d 00           mov     _RASTER_uand, eax; D:\SOURCE\PREY\texture.c
  016381  e8 7a 9c 01 00           call    RASTER_DrawBlockPrep_
  016386  a1 94 24 0d 00           mov     eax, __currpoly; D:\SOURCE\PREY\engine.c
  01638B  8b 90 84 00 00 00        mov     edx, [eax+84h]
  016391  8b 80 80 00 00 00        mov     eax, [eax+80h]
  016397  83 e8 02                 sub     eax, 2
  01639A  c1 e0 14                 shl     eax, 14h
  01639D  40                       inc     eax
  01639E  a3 a8 33 0d 00           mov     __unodes, eax; D:\SOURCE\PREY\texture.c
  0163A3  8b 44 24 58              mov     eax, [esp+70h+var_18]
  0163A7  d9 45 0c                 fld     dword ptr [ebp+0Ch]
  0163AA  d8 48 24                 fmul    dword ptr [eax+24h]
  0163AD  d9 45 10                 fld     dword ptr [ebp+10h]
  0163B0  d8 48 28                 fmul    dword ptr [eax+28h]
  0163B3  d9 40 1c                 fld     dword ptr [eax+1Ch]
  0163B6  d8 65 64                 fsub    dword ptr [ebp+64h]
  0163B9  d9 45 10                 fld     dword ptr [ebp+10h]
  0163BC  d9 c9                    fxch    st(1)
  0163BE  d9 5c 24 04              fstp    [esp+70h+var_6C]
  0163C2  d8 4c 24 04              fmul    [esp+70h+var_6C]
  0163C6  d9 45 1c                 fld     dword ptr [ebp+1Ch]
  0163C9  d8 4c 24 04              fmul    [esp+70h+var_6C]
  0163CD  d9 45 28                 fld     dword ptr [ebp+28h]
  0163D0  d9 40 18                 fld     dword ptr [eax+18h]
  0163D3  d8 65 60                 fsub    dword ptr [ebp+60h]
  0163D6  d9 c9                    fxch    st(1)
  0163D8  d8 4c 24 04              fmul    [esp+70h+var_6C]
  0163DC  d9 c9                    fxch    st(1)
  0163DE  d9 1c 24                 fstp    [esp+70h+var_70]
  0163E1  d9 40 20                 fld     dword ptr [eax+20h]
  0163E4  d8 65 68                 fsub    dword ptr [ebp+68h]
  0163E7  d9 45 0c                 fld     dword ptr [ebp+0Ch]
  0163EA  d8 0c 24                 fmul    [esp+70h+var_70]
  0163ED  d9 c9                    fxch    st(1)
  0163EF  d9 5c 24 08              fstp    [esp+70h+var_68]
  0163F3  d9 45 18                 fld     dword ptr [ebp+18h]
  0163F6  d8 0c 24                 fmul    [esp+70h+var_70]
  0163F9  d9 c9                    fxch    st(1)
  0163FB  de c4                    faddp   st(4), st
  0163FD  d9 45 24                 fld     dword ptr [ebp+24h]
  016400  d8 0c 24                 fmul    [esp+70h+var_70]
  016403  d9 cd                    fxch    st(5)
  016405  de c6                    faddp   st(6), st
  016407  de c2                    faddp   st(2), st
  016409  d9 45 14                 fld     dword ptr [ebp+14h]
  01640C  d8 4c 24 08              fmul    [esp+70h+var_68]
  016410  d9 45 14                 fld     dword ptr [ebp+14h]
  016413  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  016416  d9 cd                    fxch    st(5)
  016418  de c2                    faddp   st(2), st
  01641A  de c3                    faddp   st(3), st
  01641C  d9 45 20                 fld     dword ptr [ebp+20h]
  01641F  d9 cc                    fxch    st(4)
  016421  de c5                    faddp   st(5), st
  016423  d9 ca                    fxch    st(2)
  016425  d9 5c 24 30              fstp    [esp+70h+var_40]
  016429  d9 45 2c                 fld     dword ptr [ebp+2Ch]
  01642C  d9 cc                    fxch    st(4)
  01642E  d9 5c 24 24              fstp    [esp+70h+var_4C]
  016432  d9 45 18                 fld     dword ptr [ebp+18h]
  016435  d8 48 24                 fmul    dword ptr [eax+24h]
  016438  d9 45 1c                 fld     dword ptr [ebp+1Ch]
  01643B  d8 48 28                 fmul    dword ptr [eax+28h]
  01643E  de c1                    faddp   st(1), st
  016440  d9 45 20                 fld     dword ptr [ebp+20h]
  016443  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  016446  de c1                    faddp   st(1), st
  016448  d9 5c 24 28              fstp    [esp+70h+var_48]
  01644C  d9 45 24                 fld     dword ptr [ebp+24h]
  01644F  d8 48 24                 fmul    dword ptr [eax+24h]
  016452  d9 45 28                 fld     dword ptr [ebp+28h]
  016455  d8 48 28                 fmul    dword ptr [eax+28h]
  016458  de c1                    faddp   st(1), st
  01645A  d9 45 2c                 fld     dword ptr [ebp+2Ch]
  01645D  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  016460  de c1                    faddp   st(1), st
  016462  d9 5c 24 2c              fstp    [esp+70h+var_44]
  016466  d9 45 0c                 fld     dword ptr [ebp+0Ch]
  016469  d8 48 30                 fmul    dword ptr [eax+30h]
  01646C  d9 45 10                 fld     dword ptr [ebp+10h]
  01646F  d8 48 34                 fmul    dword ptr [eax+34h]
  016472  de c1                    faddp   st(1), st
  016474  d9 45 14                 fld     dword ptr [ebp+14h]
  016477  d8 48 38                 fmul    dword ptr [eax+38h]
  01647A  de c1                    faddp   st(1), st
  01647C  d9 5c 24 18              fstp    [esp+70h+var_58]
  016480  d9 45 18                 fld     dword ptr [ebp+18h]
  016483  d8 48 30                 fmul    dword ptr [eax+30h]
  016486  d9 cb                    fxch    st(3)
  016488  d8 4c 24 08              fmul    [esp+70h+var_68]
  01648C  d9 45 1c                 fld     dword ptr [ebp+1Ch]
  01648F  d8 48 34                 fmul    dword ptr [eax+34h]
  016492  de c4                    faddp   st(4), st
  016494  d9 cc                    fxch    st(4)
  016496  d8 4c 24 08              fmul    [esp+70h+var_68]
  01649A  d9 45 20                 fld     dword ptr [ebp+20h]
  01649D  d8 48 38                 fmul    dword ptr [eax+38h]
  0164A0  de c4                    faddp   st(4), st
  0164A2  83 ea 02                 sub     edx, 2
  0164A5  d9 cb                    fxch    st(3)
  0164A7  d9 5c 24 1c              fstp    [esp+70h+var_54]
  0164AB  d9 45 24                 fld     dword ptr [ebp+24h]
  0164AE  d8 48 30                 fmul    dword ptr [eax+30h]
  0164B1  c1 e2 14                 shl     edx, 14h
  0164B4  d9 45 28                 fld     dword ptr [ebp+28h]
  0164B7  d8 48 34                 fmul    dword ptr [eax+34h]
  0164BA  de c1                    faddp   st(1), st
  0164BC  d9 cc                    fxch    st(4)
  0164BE  de c1                    faddp   st(1), st
  0164C0  d9 45 2c                 fld     dword ptr [ebp+2Ch]
  0164C3  d8 48 38                 fmul    dword ptr [eax+38h]
  0164C6  42                       inc     edx
  0164C7  8d 5c 24 18              lea     ebx, [esp+70h+var_58]
  0164CB  89 15 84 33 0d 00        mov     __vnodes, edx; D:\SOURCE\PREY\texture.c
  0164D1  8d 54 24 24              lea     edx, [esp+70h+var_4C]
  0164D5  d9 cb                    fxch    st(3)
  0164D7  de c2                    faddp   st(2), st
  0164D9  d9 5c 24 34              fstp    [esp+70h+var_3C]
  0164DD  d9 5c 24 38              fstp    [esp+70h+var_38]
  0164E1  de c1                    faddp   st(1), st
  0164E3  8d 44 24 0c              lea     eax, [esp+70h+var_64]
  0164E7  d9 5c 24 20              fstp    [esp+70h+var_50]
  0164EB  e8 94 11 00 00           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  0164F0  d9 44 24 38              fld     [esp+70h+var_38]
  0164F4  d8 4c 24 1c              fmul    [esp+70h+var_54]
  0164F8  d9 44 24 30              fld     [esp+70h+var_40]
  0164FC  d8 4c 24 20              fmul    [esp+70h+var_50]
  016500  d9 44 24 34              fld     [esp+70h+var_3C]
  016504  d8 4c 24 18              fmul    [esp+70h+var_58]
  016508  d9 44 24 34              fld     [esp+70h+var_3C]
  01650C  d8 4c 24 2c              fmul    [esp+70h+var_44]
  016510  d9 44 24 14              fld     [esp+70h+var_5C]
  016514  d8 8d 84 00 00 00        fmul    dword ptr [ebp+84h]
  01651A  d9 44 24 38              fld     [esp+70h+var_38]
  01651E  d8 4c 24 24              fmul    [esp+70h+var_4C]
  016522  d9 c9                    fxch    st(1)
  016524  d8 0d c4 04 04 00        fmul    flt_404C4
  01652A  d9 44 24 34              fld     [esp+70h+var_3C]
  01652E  d8 4c 24 20              fmul    [esp+70h+var_50]
  016532  d9 c9                    fxch    st(1)
  016534  d9 5c 24 4c              fstp    [esp+70h+var_24]
  016538  d9 44 24 30              fld     [esp+70h+var_40]
  01653C  d8 4c 24 28              fmul    [esp+70h+var_48]
  016540  d9 c9                    fxch    st(1)
  016542  de ee                    fsubp   st(6), st
  016544  d9 cd                    fxch    st(5)
  016546  d9 5c 24 40              fstp    [esp+70h+var_30]
  01654A  d9 44 24 18              fld     [esp+70h+var_58]
  01654E  d8 4c 24 38              fmul    [esp+70h+var_38]
  016552  d9 44 24 30              fld     [esp+70h+var_40]
  016556  d8 4c 24 1c              fmul    [esp+70h+var_54]
  01655A  d9 c9                    fxch    st(1)
  01655C  de ed                    fsubp   st(5), st
  01655E  d9 cc                    fxch    st(4)
  016560  d9 5c 24 48              fstp    [esp+70h+var_28]
  016564  d9 44 24 0c              fld     [esp+70h+var_64]
  016568  d9 cc                    fxch    st(4)
  01656A  de eb                    fsubp   st(3), st
  01656C  d9 cb                    fxch    st(3)
  01656E  d8 0d c8 04 04 00        fmul    flt_404C8
  016574  d9 ca                    fxch    st(2)
  016576  d8 8d 84 00 00 00        fmul    dword ptr [ebp+84h]
  01657C  d9 44 24 0c              fld     [esp+70h+var_64]
  016580  d8 0d 30 26 04 00        fmul    _xoff; D:\SOURCE\PREY\texture.c
  016586  d9 c9                    fxch    st(1)
  016588  d8 0d c4 04 04 00        fmul    flt_404C4
  01658E  d9 5c 24 44              fstp    [esp+70h+var_2C]
  016592  d9 44 24 38              fld     [esp+70h+var_38]
  016596  d8 4c 24 28              fmul    [esp+70h+var_48]
  01659A  d9 44 24 0c              fld     [esp+70h+var_64]
  01659E  d8 0d cc 04 04 00        fmul    flt_404CC
  0165A4  d9 c9                    fxch    st(1)
  0165A6  de eb                    fsubp   st(3), st
  0165A8  d9 ca                    fxch    st(2)
  0165AA  d9 5c 24 54              fstp    [esp+70h+var_1C]
  0165AE  d9 44 24 30              fld     [esp+70h+var_40]
  0165B2  d8 4c 24 2c              fmul    [esp+70h+var_44]
  0165B6  d9 44 24 34              fld     [esp+70h+var_3C]
  0165BA  d9 c9                    fxch    st(1)
  0165BC  de ed                    fsubp   st(5), st
  0165BE  d8 4c 24 24              fmul    [esp+70h+var_4C]
  0165C2  d9 cc                    fxch    st(4)
  0165C4  d9 5c 24 3c              fstp    [esp+70h+var_34]
  0165C8  d9 44 24 10              fld     [esp+70h+var_60]
  0165CC  d9 cc                    fxch    st(4)
  0165CE  de ed                    fsubp   st(5), st
  0165D0  d9 cb                    fxch    st(3)
  0165D2  d8 0d 34 26 04 00        fmul    _yoff; D:\SOURCE\PREY\texture.c
  0165D8  d9 cc                    fxch    st(4)
  0165DA  d8 8d 84 00 00 00        fmul    dword ptr [ebp+84h]
  0165E0  d9 44 24 40              fld     [esp+70h+var_30]
  0165E4  d8 0d c4 04 04 00        fmul    flt_404C4
  0165EA  d9 c9                    fxch    st(1)
  0165EC  d8 0d c4 04 04 00        fmul    flt_404C4
  0165F2  d9 5c 24 50              fstp    [esp+70h+var_20]
  0165F6  d9 44 24 48              fld     [esp+70h+var_28]
  0165FA  d8 0d c4 04 04 00        fmul    flt_404C4
  016600  d9 44 24 54              fld     [esp+70h+var_1C]
  016604  d8 0d c4 04 04 00        fmul    flt_404C4
  01660A  8b 44 24 0c              mov     eax, [esp+70h+var_64]
  01660E  d9 cc                    fxch    st(4)
  016610  e8 3d 69 00 00           call    __CHP; fchop
  016615  db 1d e8 33 0d 00        fistp   __fixed_dwdx; D:\SOURCE\PREY\texture.c
  01661B  d9 44 24 3c              fld     [esp+70h+var_34]
  01661F  d8 0d c4 04 04 00        fmul    flt_404C4
  016625  d9 ca                    fxch    st(2)
  016627  d9 15 58 33 0d 00        fst     _dudx; D:\SOURCE\PREY\texture.c
  01662D  d8 0d 30 26 04 00        fmul    _xoff; D:\SOURCE\PREY\texture.c
  016633  d9 c9                    fxch    st(1)
  016635  d9 1d 54 33 0d 00        fstp    _dudy; D:\SOURCE\PREY\texture.c
  01663B  d9 44 24 44              fld     [esp+70h+var_2C]
  01663F  d8 0d c4 04 04 00        fmul    flt_404C4
  016645  d9 cc                    fxch    st(4)
  016647  d9 1d 64 33 0d 00        fstp    _dvdx; D:\SOURCE\PREY\texture.c
  01664D  d9 cb                    fxch    st(3)
  01664F  d9 1d 50 33 0d 00        fstp    _dudc; D:\SOURCE\PREY\texture.c
  016655  d9 05 64 33 0d 00        fld     _dvdx; D:\SOURCE\PREY\texture.c
  01665B  d8 0d 30 26 04 00        fmul    _xoff; D:\SOURCE\PREY\texture.c
  016661  a3 a4 33 0d 00           mov     _dwdx, eax; D:\SOURCE\PREY\texture.c
  016666  d9 05 58 33 0d 00        fld     _dudx; D:\SOURCE\PREY\texture.c
  01666C  d8 0d cc 04 04 00        fmul    flt_404CC
  016672  d9 ca                    fxch    st(2)
  016674  d9 1d 60 33 0d 00        fstp    _dvdy; D:\SOURCE\PREY\texture.c
  01667A  d9 44 24 50              fld     [esp+70h+var_20]
  01667E  d8 0d c4 04 04 00        fmul    flt_404C4
  016684  d9 ce                    fxch    st(6)
  016686  de c5                    faddp   st(5), st
  016688  8b 44 24 10              mov     eax, [esp+70h+var_60]
  01668C  d9 cc                    fxch    st(4)
  01668E  d8 6c 24 4c              fsubr   [esp+70h+var_24]
  016692  a3 a0 33 0d 00           mov     _dwdy, eax; D:\SOURCE\PREY\texture.c
  016697  d9 1d 68 33 0d 00        fstp    _dwdc; D:\SOURCE\PREY\texture.c
  01669D  d9 05 54 33 0d 00        fld     _dudy; D:\SOURCE\PREY\texture.c
  0166A3  d8 0d 34 26 04 00        fmul    _yoff; D:\SOURCE\PREY\texture.c
  0166A9  d9 05 60 33 0d 00        fld     _dvdy; D:\SOURCE\PREY\texture.c
  0166AF  d8 0d 34 26 04 00        fmul    _yoff; D:\SOURCE\PREY\texture.c
  0166B5  d9 ca                    fxch    st(2)
  0166B7  d9 1d 70 33 0d 00        fstp    _ustep; D:\SOURCE\PREY\texture.c
  0166BD  d9 05 64 33 0d 00        fld     _dvdx; D:\SOURCE\PREY\texture.c
  0166C3  d8 0d cc 04 04 00        fmul    flt_404CC
  0166C9  d9 cb                    fxch    st(3)
  0166CB  d9 1d 74 33 0d 00        fstp    _wstep; D:\SOURCE\PREY\texture.c
  0166D1  d9 ca                    fxch    st(2)
  0166D3  d9 1d 6c 33 0d 00        fstp    _vstep; D:\SOURCE\PREY\texture.c
  0166D9  d9 cc                    fxch    st(4)
  0166DB  d9 1d 5c 33 0d 00        fstp    _dvdc; D:\SOURCE\PREY\texture.c
  0166E1  de c1                    faddp   st(1), st
  0166E3  d9 ca                    fxch    st(2)
  0166E5  de c1                    faddp   st(1), st
  0166E7  d9 c9                    fxch    st(1)
  0166E9  d8 2d 50 33 0d 00        fsubr   _dudc; D:\SOURCE\PREY\texture.c
  0166EF  d9 c9                    fxch    st(1)
  0166F1  d8 2d 5c 33 0d 00        fsubr   _dvdc; D:\SOURCE\PREY\texture.c
  0166F7  d9 c9                    fxch    st(1)
  0166F9  d9 1d 50 33 0d 00        fstp    _dudc; D:\SOURCE\PREY\texture.c
  0166FF  d9 1d 5c 33 0d 00        fstp    _dvdc; D:\SOURCE\PREY\texture.c
  016705  83 c4 5c                 add     esp, 5Ch
  016708  5d                       pop     ebp
  016709  5f                       pop     edi
  01670A  5e                       pop     esi
  01670B  59                       pop     ecx
  01670C  5b                       pop     ebx
  01670D  c3                       retn
  01670E  8b c0                    mov     eax, eax

DrawBlockShadeSpan_:  ; 16710
  016710  56                       push    esi
  016711  57                       push    edi
  016712  8b 74 24 0c              mov     esi, [esp+8+arg_0]
  016716  a3 cc 33 0d 00           mov     _RASTER_ufrac, eax; D:\SOURCE\PREY\texture.c
  01671B  89 15 c8 33 0d 00        mov     _RASTER_vfrac, edx; D:\SOURCE\PREY\texture.c
  016721  89 1d c4 33 0d 00        mov     _RASTER_ustep, ebx; D:\SOURCE\PREY\texture.c
  016727  89 0d d0 33 0d 00        mov     _RASTER_vstep, ecx; D:\SOURCE\PREY\texture.c
  01672D  8b 44 24 10              mov     eax, [esp+8+arg_4]
  016731  4e                       dec     esi
  016732  a3 c0 33 0d 00           mov     _RASTER_count, eax; D:\SOURCE\PREY\texture.c
  016737  89 35 d8 33 0d 00        mov     _RASTER_destptr, esi; D:\SOURCE\PREY\texture.c
  01673D  85 c0                    test    eax, eax
  01673F  7e 05                    jle     short loc_16746
  016741  e8 2a 99 01 00           call    RASTER_DrawBlockLine_; raster.asm
  016746  5f                       pop     edi
  016747  5e                       pop     esi
  016748  c2 08 00                 retn    8
  01674B  90                       nop

DrawShadeSpan_:  ; 1674C
  01674C  56                       push    esi
  01674D  57                       push    edi
  01674E  55                       push    ebp
  01674F  83 ec 10                 sub     esp, 10h
  016752  89 c7                    mov     edi, eax
  016754  89 54 24 08              mov     [esp+1Ch+var_14], edx
  016758  89 5c 24 04              mov     [esp+1Ch+var_18], ebx
  01675C  89 0c 24                 mov     [esp+1Ch+var_1C], ecx
  01675F  31 d2                    xor     edx, edx
  016761  8b 5c 24 24              mov     ebx, [esp+1Ch+arg_4]
  016765  89 54 24 0c              mov     [esp+1Ch+var_10], edx
  016769  85 db                    test    ebx, ebx
  01676B  0f 8c 07 01 00 00        jl      loc_16878
  016771  8b 44 24 08              mov     eax, [esp+1Ch+var_14]
  016775  89 fa                    mov     edx, edi
  016777  c1 f8 10                 sar     eax, 10h
  01677A  c1 fa 10                 sar     edx, 10h
  01677D  85 c0                    test    eax, eax
  01677F  7d 02                    jge     short loc_16783
  016781  31 c0                    xor     eax, eax
  016783  85 d2                    test    edx, edx
  016785  7d 02                    jge     short loc_16789
  016787  31 d2                    xor     edx, edx
  016789  8a 0d e4 33 0d 00        mov     cl, byte ptr __miplevel; D:\SOURCE\PREY\texture.c
  01678F  89 d3                    mov     ebx, edx
  016791  89 c6                    mov     esi, eax
  016793  d3 fa                    sar     edx, cl
  016795  d3 f8                    sar     eax, cl
  016797  8b 0d 94 24 0d 00        mov     ecx, __currpoly; D:\SOURCE\PREY\engine.c
  01679D  8b 89 80 00 00 00        mov     ecx, [ecx+80h]
  0167A3  c1 fe 04                 sar     esi, 4
  0167A6  83 e9 02                 sub     ecx, 2
  0167A9  c1 fb 04                 sar     ebx, 4
  0167AC  39 cb                    cmp     ebx, ecx
  0167AE  7e 02                    jle     short loc_167B2
  0167B0  89 cb                    mov     ebx, ecx
  0167B2  8b 0d 94 24 0d 00        mov     ecx, __currpoly; D:\SOURCE\PREY\engine.c
  0167B8  8b 89 84 00 00 00        mov     ecx, [ecx+84h]
  0167BE  83 e9 02                 sub     ecx, 2
  0167C1  39 ce                    cmp     esi, ecx
  0167C3  7e 02                    jle     short loc_167C7
  0167C5  89 ce                    mov     esi, ecx
  0167C7  8b 0d 94 24 0d 00        mov     ecx, __currpoly; D:\SOURCE\PREY\engine.c
  0167CD  8b 89 80 00 00 00        mov     ecx, [ecx+80h]
  0167D3  49                       dec     ecx
  0167D4  0f af f1                 imul    esi, ecx
  0167D7  8b 0d f0 33 0d 00        mov     ecx, __shademap; D:\SOURCE\PREY\texture.c
  0167DD  01 f3                    add     ebx, esi
  0167DF  8a 1c 19                 mov     bl, [ecx+ebx]
  0167E2  81 e3 ff 00 00 00        and     ebx, 0FFh
  0167E8  8b 0d 20 26 04 00        mov     ecx, _prelitmap; D:\SOURCE\PREY\surface.c
  0167EE  c1 e3 08                 shl     ebx, 8
  0167F1  01 d9                    add     ecx, ebx
  0167F3  89 c3                    mov     ebx, eax
  0167F5  83 e3 0f                 and     ebx, 0Fh
  0167F8  c1 e3 04                 shl     ebx, 4
  0167FB  01 d9                    add     ecx, ebx
  0167FD  89 d3                    mov     ebx, edx
  0167FF  83 e3 0f                 and     ebx, 0Fh
  016802  8a 1c 19                 mov     bl, [ecx+ebx]
  016805  8b 0d 98 33 0d 00        mov     ecx, __maxv; D:\SOURCE\PREY\texture.c
  01680B  8b 35 9c 33 0d 00        mov     esi, __maxu; D:\SOURCE\PREY\texture.c
  016811  21 c8                    and     eax, ecx
  016813  8a 0d b8 33 0d 00        mov     cl, byte ptr __leftshift; D:\SOURCE\PREY\texture.c
  016819  21 f2                    and     edx, esi
  01681B  d3 e0                    shl     eax, cl
  01681D  01 d0                    add     eax, edx
  01681F  8b 15 f8 33 0d 00        mov     edx, __texture; D:\SOURCE\PREY\texture.c
  016825  31 c9                    xor     ecx, ecx
  016827  81 e3 ff 00 00 00        and     ebx, 0FFh
  01682D  8a 0c 02                 mov     cl, [edx+eax]
  016830  89 d8                    mov     eax, ebx
  016832  8b 15 38 33 0d 00        mov     edx, _colormap; D:\SOURCE\PREY\surface.c
  016838  c1 f8 03                 sar     eax, 3
  01683B  8b 5c 24 0c              mov     ebx, [esp+1Ch+var_10]
  01683F  c1 e0 08                 shl     eax, 8
  016842  43                       inc     ebx
  016843  01 d0                    add     eax, edx
  016845  89 5c 24 0c              mov     [esp+1Ch+var_10], ebx
  016849  8b 54 24 20              mov     edx, [esp+1Ch+arg_0]
  01684D  8a 04 01                 mov     al, [ecx+eax]
  016850  8d 6a 01                 lea     ebp, [edx+1]
  016853  88 02                    mov     [edx], al
  016855  8b 44 24 04              mov     eax, [esp+1Ch+var_18]
  016859  8b 54 24 08              mov     edx, [esp+1Ch+var_14]
  01685D  01 c7                    add     edi, eax
  01685F  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  016862  8b 4c 24 24              mov     ecx, [esp+1Ch+arg_4]
  016866  01 c2                    add     edx, eax
  016868  89 6c 24 20              mov     [esp+1Ch+arg_0], ebp
  01686C  89 54 24 08              mov     [esp+1Ch+var_14], edx
  016870  39 cb                    cmp     ebx, ecx
  016872  0f 8e f9 fe ff ff        jle     loc_16771
  016878  83 c4 10                 add     esp, 10h
  01687B  5d                       pop     ebp
  01687C  5f                       pop     edi
  01687D  5e                       pop     esi
  01687E  c2 08 00                 retn    8
  016881  8d 40 00                 lea     eax, [eax+0]

DrawUnshadedSpan_:  ; 16884
  016884  56                       push    esi
  016885  57                       push    edi
  016886  55                       push    ebp
  016887  83 ec 08                 sub     esp, 8
  01688A  8b 74 24 18              mov     esi, [esp+14h+arg_0]
  01688E  89 5c 24 04              mov     [esp+14h+var_10], ebx
  016892  89 0c 24                 mov     [esp+14h+var_14], ecx
  016895  8b 4c 24 1c              mov     ecx, [esp+14h+arg_4]
  016899  31 db                    xor     ebx, ebx
  01689B  85 c9                    test    ecx, ecx
  01689D  7c 51                    jl      short loc_168F0
  01689F  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  0168A5  89 d7                    mov     edi, edx
  0168A7  d3 ff                    sar     edi, cl
  0168A9  89 f9                    mov     ecx, edi
  0168AB  8b 3d 98 33 0d 00        mov     edi, __maxv; D:\SOURCE\PREY\texture.c
  0168B1  21 cf                    and     edi, ecx
  0168B3  8a 0d b8 33 0d 00        mov     cl, byte ptr __leftshift; D:\SOURCE\PREY\texture.c
  0168B9  89 c5                    mov     ebp, eax
  0168BB  d3 e7                    shl     edi, cl
  0168BD  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  0168C3  d3 fd                    sar     ebp, cl
  0168C5  89 e9                    mov     ecx, ebp
  0168C7  23 0d 9c 33 0d 00        and     ecx, __maxu; D:\SOURCE\PREY\texture.c
  0168CD  46                       inc     esi
  0168CE  01 f9                    add     ecx, edi
  0168D0  8b 3d f8 33 0d 00        mov     edi, __texture; D:\SOURCE\PREY\texture.c
  0168D6  43                       inc     ebx
  0168D7  8b 6c 24 1c              mov     ebp, [esp+14h+arg_4]
  0168DB  8a 0c 39                 mov     cl, [ecx+edi]
  0168DE  8b 3c 24                 mov     edi, [esp+14h+var_14]
  0168E1  88 4e ff                 mov     [esi-1], cl
  0168E4  8b 4c 24 04              mov     ecx, [esp+14h+var_10]
  0168E8  01 fa                    add     edx, edi
  0168EA  01 c8                    add     eax, ecx
  0168EC  39 eb                    cmp     ebx, ebp
  0168EE  7e af                    jle     short loc_1689F
  0168F0  83 c4 08                 add     esp, 8
  0168F3  5d                       pop     ebp
  0168F4  5f                       pop     edi
  0168F5  5e                       pop     esi
  0168F6  c2 08 00                 retn    8
  0168F9  8d 40 00                 lea     eax, [eax+0]

DrawAndZBufferSpan_:  ; 168FC
  0168FC  56                       push    esi
  0168FD  57                       push    edi
  0168FE  55                       push    ebp
  0168FF  83 ec 08                 sub     esp, 8
  016902  8b 74 24 18              mov     esi, [esp+14h+arg_0]
  016906  89 5c 24 04              mov     [esp+14h+var_10], ebx
  01690A  89 0c 24                 mov     [esp+14h+var_14], ecx
  01690D  8b 4c 24 1c              mov     ecx, [esp+14h+arg_4]
  016911  31 db                    xor     ebx, ebx
  016913  85 c9                    test    ecx, ecx
  016915  0f 8e 7c 00 00 00        jle     loc_16997
  01691B  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  016921  89 d7                    mov     edi, edx
  016923  8b 2d 98 33 0d 00        mov     ebp, __maxv; D:\SOURCE\PREY\texture.c
  016929  d3 ff                    sar     edi, cl
  01692B  8a 0d b8 33 0d 00        mov     cl, byte ptr __leftshift; D:\SOURCE\PREY\texture.c
  016931  21 ef                    and     edi, ebp
  016933  89 c5                    mov     ebp, eax
  016935  d3 e7                    shl     edi, cl
  016937  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  01693D  d3 fd                    sar     ebp, cl
  01693F  89 e9                    mov     ecx, ebp
  016941  23 0d 9c 33 0d 00        and     ecx, __maxu; D:\SOURCE\PREY\texture.c
  016947  01 f9                    add     ecx, edi
  016949  8b 3d f8 33 0d 00        mov     edi, __texture; D:\SOURCE\PREY\texture.c
  01694F  46                       inc     esi
  016950  8a 0c 39                 mov     cl, [ecx+edi]
  016953  43                       inc     ebx
  016954  88 4e ff                 mov     [esi-1], cl
  016957  8b 0d 78 33 0d 00        mov     ecx, __zbuffptr; D:\SOURCE\PREY\texture.c
  01695D  66 8b 3d bc 33 0d 00     mov     di, word ptr __fixed_w; D:\SOURCE\PREY\texture.c
  016964  8b 6c 24 04              mov     ebp, [esp+14h+var_10]
  016968  66 89 39                 mov     [ecx], di
  01696B  83 c1 02                 add     ecx, 2
  01696E  8b 3d bc 33 0d 00        mov     edi, __fixed_w; D:\SOURCE\PREY\texture.c
  016974  89 0d 78 33 0d 00        mov     __zbuffptr, ecx; D:\SOURCE\PREY\texture.c
  01697A  8b 0d e8 33 0d 00        mov     ecx, __fixed_dwdx; D:\SOURCE\PREY\texture.c
  016980  01 e8                    add     eax, ebp
  016982  01 cf                    add     edi, ecx
  016984  8b 0c 24                 mov     ecx, [esp+14h+var_14]
  016987  89 3d bc 33 0d 00        mov     __fixed_w, edi; D:\SOURCE\PREY\texture.c
  01698D  8b 7c 24 1c              mov     edi, [esp+14h+arg_4]
  016991  01 ca                    add     edx, ecx
  016993  39 fb                    cmp     ebx, edi
  016995  7c 84                    jl      short loc_1691B
  016997  83 c4 08                 add     esp, 8
  01699A  5d                       pop     ebp
  01699B  5f                       pop     edi
  01699C  5e                       pop     esi
  01699D  c2 08 00                 retn    8

DrawCachedSpan_:  ; 169A0
  0169A0  56                       push    esi
  0169A1  57                       push    edi
  0169A2  55                       push    ebp
  0169A3  83 ec 08                 sub     esp, 8
  0169A6  8b 74 24 18              mov     esi, [esp+14h+arg_0]
  0169AA  89 5c 24 04              mov     [esp+14h+var_10], ebx
  0169AE  89 0c 24                 mov     [esp+14h+var_14], ecx
  0169B1  8b 4c 24 1c              mov     ecx, [esp+14h+arg_4]
  0169B5  31 db                    xor     ebx, ebx
  0169B7  85 c9                    test    ecx, ecx
  0169B9  7e 51                    jle     short loc_16A0C
  0169BB  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  0169C1  89 d7                    mov     edi, edx
  0169C3  d3 ff                    sar     edi, cl
  0169C5  89 f9                    mov     ecx, edi
  0169C7  8b 3d 98 33 0d 00        mov     edi, __maxv; D:\SOURCE\PREY\texture.c
  0169CD  21 cf                    and     edi, ecx
  0169CF  8a 0d b8 33 0d 00        mov     cl, byte ptr __leftshift; D:\SOURCE\PREY\texture.c
  0169D5  89 c5                    mov     ebp, eax
  0169D7  d3 e7                    shl     edi, cl
  0169D9  8a 0d b4 33 0d 00        mov     cl, byte ptr __rightshift; D:\SOURCE\PREY\texture.c
  0169DF  d3 fd                    sar     ebp, cl
  0169E1  89 e9                    mov     ecx, ebp
  0169E3  23 0d 9c 33 0d 00        and     ecx, __maxu; D:\SOURCE\PREY\texture.c
  0169E9  46                       inc     esi
  0169EA  01 f9                    add     ecx, edi
  0169EC  8b 3d f8 33 0d 00        mov     edi, __texture; D:\SOURCE\PREY\texture.c
  0169F2  43                       inc     ebx
  0169F3  8b 6c 24 1c              mov     ebp, [esp+14h+arg_4]
  0169F7  8a 0c 39                 mov     cl, [ecx+edi]
  0169FA  8b 3c 24                 mov     edi, [esp+14h+var_14]
  0169FD  88 4e ff                 mov     [esi-1], cl
  016A00  8b 4c 24 04              mov     ecx, [esp+14h+var_10]
  016A04  01 fa                    add     edx, edi
  016A06  01 c8                    add     eax, ecx
  016A08  39 eb                    cmp     ebx, ebp
  016A0A  7c af                    jl      short loc_169BB
  016A0C  83 c4 08                 add     esp, 8
  016A0F  5d                       pop     ebp
  016A10  5f                       pop     edi
  016A11  5e                       pop     esi
  016A12  c2 08 00                 retn    8
  016A15  8d 40 00                 lea     eax, [eax+0]

ZBufferSpan_:  ; 16A18
  016A18  51                       push    ecx
  016A19  56                       push    esi
  016A1A  8b 35 e8 33 0d 00        mov     esi, __fixed_dwdx; D:\SOURCE\PREY\texture.c
  016A20  85 d2                    test    edx, edx
  016A22  7c 13                    jl      short loc_16A37
  016A24  89 d9                    mov     ecx, ebx
  016A26  83 c0 02                 add     eax, 2
  016A29  4a                       dec     edx
  016A2A  c1 f9 09                 sar     ecx, 9
  016A2D  01 f3                    add     ebx, esi
  016A2F  66 89 48 fe              mov     [eax-2], cx
  016A33  85 d2                    test    edx, edx
  016A35  7d ed                    jge     short loc_16A24
  016A37  89 35 e8 33 0d 00        mov     __fixed_dwdx, esi; D:\SOURCE\PREY\texture.c
  016A3D  5e                       pop     esi
  016A3E  59                       pop     ecx
  016A3F  c3                       retn

TextureSpan_:  ; 16A40
  016A40  56                       push    esi
  016A41  57                       push    edi
  016A42  55                       push    ebp
  016A43  89 e5                    mov     ebp, esp
  016A45  83 ec 3c                 sub     esp, 3Ch
  016A48  83 e4 f8                 and     esp, 0FFFFFFF8h
  016A4B  89 44 24 20              mov     [esp+3Ch+var_1C], eax
  016A4F  89 54 24 24              mov     [esp+3Ch+var_18], edx
  016A53  c1 fb 10                 sar     ebx, 10h
  016A56  89 5c 24 1c              mov     [esp+3Ch+var_20], ebx
  016A5A  31 db                    xor     ebx, ebx
  016A5C  66 89 5c 24 20           mov     word ptr [esp+3Ch+var_1C], bx
  016A61  db 44 24 20              fild    [esp+3Ch+var_1C]
  016A65  d9 05 58 33 0d 00        fld     _dudx; D:\SOURCE\PREY\texture.c
  016A6B  d8 c9                    fmul    st, st(1)
  016A6D  d9 05 64 33 0d 00        fld     _dvdx; D:\SOURCE\PREY\texture.c
  016A73  d8 ca                    fmul    st, st(2)
  016A75  d9 05 a4 33 0d 00        fld     _dwdx; D:\SOURCE\PREY\texture.c
  016A7B  8b 74 24 24              mov     esi, [esp+3Ch+var_18]
  016A7F  66 89 5c 24 24           mov     word ptr [esp+3Ch+var_18], bx
  016A84  de cb                    fmulp   st(3), st
  016A86  db 44 24 24              fild    [esp+3Ch+var_18]
  016A8A  d9 05 60 33 0d 00        fld     _dvdy; D:\SOURCE\PREY\texture.c
  016A90  d8 c9                    fmul    st, st(1)
  016A92  d9 05 a0 33 0d 00        fld     _dwdy; D:\SOURCE\PREY\texture.c
  016A98  d8 ca                    fmul    st, st(2)
  016A9A  d9 05 54 33 0d 00        fld     _dudy; D:\SOURCE\PREY\texture.c
  016AA0  de cb                    fmulp   st(3), st
  016AA2  89 c2                    mov     edx, eax
  016AA4  bb bc 33 0d 00           mov     ebx, offset __fixed_w; D:\SOURCE\PREY\texture.c
  016AA9  d9 c9                    fxch    st(1)
  016AAB  de c3                    faddp   st(3), st
  016AAD  de c4                    faddp   st(4), st
  016AAF  de c2                    faddp   st(2), st
  016AB1  d8 05 5c 33 0d 00        fadd    _dvdc; D:\SOURCE\PREY\texture.c
  016AB7  d9 ca                    fxch    st(2)
  016AB9  d8 05 68 33 0d 00        fadd    _dwdc; D:\SOURCE\PREY\texture.c
  016ABF  d9 ca                    fxch    st(2)
  016AC1  d9 5c 24 2c              fstp    [esp+3Ch+var_10]
  016AC5  d9 c9                    fxch    st(1)
  016AC7  d9 5c 24 38              fstp    [esp+3Ch+var_4]
  016ACB  d8 05 50 33 0d 00        fadd    _dudc; D:\SOURCE\PREY\texture.c
  016AD1  d9 44 24 38              fld     [esp+3Ch+var_4]
  016AD5  d9 c9                    fxch    st(1)
  016AD7  d9 5c 24 30              fstp    [esp+3Ch+var_C]
  016ADB  db 1b                    fistp   dword ptr [ebx]
  016ADD  d9 e8                    fld1
  016ADF  d8 74 24 38              fdiv    [esp+3Ch+var_4]
  016AE3  d9 44 24 30              fld     [esp+3Ch+var_C]
  016AE7  d9 c9                    fxch    st(1)
  016AE9  d9 1c 24                 fstp    [esp+3Ch+var_3C]
  016AEC  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016AEF  8d 5c 24 14              lea     ebx, [esp+3Ch+var_28]
  016AF3  db 1b                    fistp   dword ptr [ebx]
  016AF5  d9 44 24 2c              fld     [esp+3Ch+var_10]
  016AF9  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016AFC  8d 5c 24 10              lea     ebx, [esp+3Ch+var_2C]
  016B00  c1 fe 10                 sar     esi, 10h
  016B03  db 1b                    fistp   dword ptr [ebx]
  016B05  8b 5c 24 14              mov     ebx, [esp+3Ch+var_28]
  016B09  c1 fa 10                 sar     edx, 10h
  016B0C  85 db                    test    ebx, ebx
  016B0E  7d 06                    jge     short loc_16B16
  016B10  31 c9                    xor     ecx, ecx
  016B12  89 4c 24 14              mov     [esp+3Ch+var_28], ecx
  016B16  83 7c 24 10 00           cmp     [esp+3Ch+var_2C], 0
  016B1B  7d 06                    jge     short loc_16B23
  016B1D  31 c0                    xor     eax, eax
  016B1F  89 44 24 10              mov     [esp+3Ch+var_2C], eax
  016B23  8b 44 24 14              mov     eax, [esp+3Ch+var_28]
  016B27  8b 1d a8 33 0d 00        mov     ebx, __unodes; D:\SOURCE\PREY\texture.c
  016B2D  39 d8                    cmp     eax, ebx
  016B2F  7e 04                    jle     short loc_16B35
  016B31  89 5c 24 14              mov     [esp+3Ch+var_28], ebx
  016B35  8b 44 24 10              mov     eax, [esp+3Ch+var_2C]
  016B39  8b 0d 84 33 0d 00        mov     ecx, __vnodes; D:\SOURCE\PREY\texture.c
  016B3F  39 c8                    cmp     eax, ecx
  016B41  7e 04                    jle     short loc_16B47
  016B43  89 4c 24 10              mov     [esp+3Ch+var_2C], ecx
  016B47  d9 44 24 38              fld     [esp+3Ch+var_4]
  016B4B  d8 05 74 33 0d 00        fadd    _wstep; D:\SOURCE\PREY\texture.c
  016B51  d9 e8                    fld1
  016B53  d9 c9                    fxch    st(1)
  016B55  d9 5c 24 38              fstp    [esp+3Ch+var_4]
  016B59  d8 74 24 38              fdiv    [esp+3Ch+var_4]
  016B5D  d9 44 24 30              fld     [esp+3Ch+var_C]
  016B61  d8 05 70 33 0d 00        fadd    _ustep; D:\SOURCE\PREY\texture.c
  016B67  d9 54 24 30              fst     [esp+3Ch+var_C]
  016B6B  d9 c9                    fxch    st(1)
  016B6D  d9 1c 24                 fstp    [esp+3Ch+var_3C]
  016B70  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016B73  d9 44 24 2c              fld     [esp+3Ch+var_10]
  016B77  d8 05 6c 33 0d 00        fadd    _vstep; D:\SOURCE\PREY\texture.c
  016B7D  8d 5c 24 0c              lea     ebx, [esp+3Ch+var_30]
  016B81  d9 5c 24 2c              fstp    [esp+3Ch+var_10]
  016B85  db 1b                    fistp   dword ptr [ebx]
  016B87  d9 44 24 2c              fld     [esp+3Ch+var_10]
  016B8B  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016B8E  8d 5c 24 08              lea     ebx, [esp+3Ch+var_34]
  016B92  db 1b                    fistp   dword ptr [ebx]
  016B94  83 7c 24 0c 00           cmp     [esp+3Ch+var_30], 0
  016B99  7d 06                    jge     short loc_16BA1
  016B9B  31 c0                    xor     eax, eax
  016B9D  89 44 24 0c              mov     [esp+3Ch+var_30], eax
  016BA1  83 7c 24 08 00           cmp     [esp+3Ch+var_34], 0
  016BA6  7d 06                    jge     short loc_16BAE
  016BA8  31 c9                    xor     ecx, ecx
  016BAA  89 4c 24 08              mov     [esp+3Ch+var_34], ecx
  016BAE  8b 44 24 0c              mov     eax, [esp+3Ch+var_30]
  016BB2  8b 3d a8 33 0d 00        mov     edi, __unodes; D:\SOURCE\PREY\texture.c
  016BB8  39 f8                    cmp     eax, edi
  016BBA  7e 04                    jle     short loc_16BC0
  016BBC  89 7c 24 0c              mov     [esp+3Ch+var_30], edi
  016BC0  8b 44 24 08              mov     eax, [esp+3Ch+var_34]
  016BC4  8b 1d 84 33 0d 00        mov     ebx, __vnodes; D:\SOURCE\PREY\texture.c
  016BCA  39 d8                    cmp     eax, ebx
  016BCC  7e 04                    jle     short loc_16BD2
  016BCE  89 5c 24 08              mov     [esp+3Ch+var_34], ebx
  016BD2  8b 5c 24 0c              mov     ebx, [esp+3Ch+var_30]
  016BD6  8b 4c 24 14              mov     ecx, [esp+3Ch+var_28]
  016BDA  8b 04 b5 20 3f 08 00     mov     eax, _ylookup[esi*4]; D:\SOURCE\PREY\engine.c
  016BE1  8b 35 ac 24 0d 00        mov     esi, _display_buffer; D:\SOURCE\PREY\engine.c
  016BE7  01 d0                    add     eax, edx
  016BE9  8b 7c 24 10              mov     edi, [esp+3Ch+var_2C]
  016BED  01 c6                    add     esi, eax
  016BEF  29 cb                    sub     ebx, ecx
  016BF1  89 74 24 34              mov     [esp+3Ch+var_8], esi
  016BF5  01 c0                    add     eax, eax
  016BF7  be 20 4b 06 00           mov     esi, offset _zbuffer; D:\SOURCE\PREY\engine.c
  016BFC  8b 4c 24 08              mov     ecx, [esp+3Ch+var_34]
  016C00  01 c6                    add     esi, eax
  016C02  8b 44 24 34              mov     eax, [esp+3Ch+var_8]
  016C06  c1 fb 03                 sar     ebx, 3
  016C09  48                       dec     eax
  016C0A  29 f9                    sub     ecx, edi
  016C0C  89 44 24 28              mov     [esp+3Ch+var_14], eax
  016C10  89 d0                    mov     eax, edx
  016C12  8b 54 24 1c              mov     edx, [esp+3Ch+var_20]
  016C16  f7 d8                    neg     eax
  016C18  c1 f9 03                 sar     ecx, 3
  016C1B  01 d0                    add     eax, edx
  016C1D  89 35 78 33 0d 00        mov     __zbuffptr, esi; D:\SOURCE\PREY\texture.c
  016C23  89 44 24 04              mov     [esp+3Ch+var_38], eax
  016C27  83 f8 08                 cmp     eax, 8
  016C2A  0f 8c 54 01 00 00        jl      loc_16D84
  016C30  d9 44 24 38              fld     [esp+3Ch+var_4]
  016C34  d8 05 74 33 0d 00        fadd    _wstep; D:\SOURCE\PREY\texture.c
  016C3A  8d 44 24 38              lea     eax, [esp+3Ch+var_4]
  016C3E  d9 5c 24 38              fstp    [esp+3Ch+var_4]
  016C42  d9 e8                    fld1
  016C44  d8 30                    fdiv    dword ptr [eax]
  016C46  83 3d 68 25 04 00 00     cmp     __shading, 0; D:\SOURCE\PREY\engine.c
  016C4D  74 58                    jz      short loc_16CA7
  016C4F  83 3d 88 26 04 00 00     cmp     _blockshading, 0; D:\SOURCE\PREY\cli.c
  016C56  74 39                    jz      short loc_16C91
  016C58  8b 44 24 28              mov     eax, [esp+3Ch+var_14]
  016C5C  ba 08 00 00 00           mov     edx, 8
  016C61  89 1d c4 33 0d 00        mov     _RASTER_ustep, ebx; D:\SOURCE\PREY\texture.c
  016C67  a3 d8 33 0d 00           mov     _RASTER_destptr, eax; D:\SOURCE\PREY\texture.c
  016C6C  8b 44 24 14              mov     eax, [esp+3Ch+var_28]
  016C70  89 0d d0 33 0d 00        mov     _RASTER_vstep, ecx; D:\SOURCE\PREY\texture.c
  016C76  a3 cc 33 0d 00           mov     _RASTER_ufrac, eax; D:\SOURCE\PREY\texture.c
  016C7B  8b 44 24 10              mov     eax, [esp+3Ch+var_2C]
  016C7F  89 15 c0 33 0d 00        mov     _RASTER_count, edx; D:\SOURCE\PREY\texture.c
  016C85  a3 c8 33 0d 00           mov     _RASTER_vfrac, eax; D:\SOURCE\PREY\texture.c
  016C8A  e8 e1 93 01 00           call    RASTER_DrawBlockLine_; raster.asm
  016C8F  eb 2a                    jmp     short loc_16CBB
  016C91  6a 08                    push    8
  016C93  8b 44 24 38              mov     eax, [esp+40h+var_8]
  016C97  50                       push    eax
  016C98  8b 54 24 18              mov     edx, [esp+44h+var_2C]
  016C9C  8b 44 24 1c              mov     eax, [esp+44h+var_28]
  016CA0  e8 a7 fa ff ff           call    DrawShadeSpan_; D:\SOURCE\PREY\texture.c
  016CA5  eb 14                    jmp     short loc_16CBB
  016CA7  6a 08                    push    8
  016CA9  8b 74 24 38              mov     esi, [esp+40h+var_8]
  016CAD  56                       push    esi
  016CAE  8b 54 24 18              mov     edx, [esp+44h+var_2C]
  016CB2  8b 44 24 1c              mov     eax, [esp+44h+var_28]
  016CB6  e8 c9 fb ff ff           call    DrawUnshadedSpan_; D:\SOURCE\PREY\texture.c
  016CBB  89 e0                    mov     eax, esp
  016CBD  d9 18                    fstp    dword ptr [eax]
  016CBF  d9 44 24 30              fld     [esp+3Ch+var_C]
  016CC3  d8 05 70 33 0d 00        fadd    _ustep; D:\SOURCE\PREY\texture.c
  016CC9  d9 54 24 30              fst     [esp+3Ch+var_C]
  016CCD  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016CD0  8b 5c 24 28              mov     ebx, [esp+3Ch+var_14]
  016CD4  d9 44 24 2c              fld     [esp+3Ch+var_10]
  016CD8  83 c3 08                 add     ebx, 8
  016CDB  8b 44 24 0c              mov     eax, [esp+3Ch+var_30]
  016CDF  89 5c 24 28              mov     [esp+3Ch+var_14], ebx
  016CE3  d8 05 6c 33 0d 00        fadd    _vstep; D:\SOURCE\PREY\texture.c
  016CE9  89 44 24 14              mov     [esp+3Ch+var_28], eax
  016CED  d9 5c 24 2c              fstp    [esp+3Ch+var_10]
  016CF1  8b 44 24 08              mov     eax, [esp+3Ch+var_34]
  016CF5  8d 5c 24 0c              lea     ebx, [esp+3Ch+var_30]
  016CF9  89 44 24 10              mov     [esp+3Ch+var_2C], eax
  016CFD  db 1b                    fistp   dword ptr [ebx]
  016CFF  d9 44 24 2c              fld     [esp+3Ch+var_10]
  016D03  d8 0c 24                 fmul    [esp+3Ch+var_3C]
  016D06  8b 4c 24 34              mov     ecx, [esp+3Ch+var_8]
  016D0A  8d 5c 24 08              lea     ebx, [esp+3Ch+var_34]
  016D0E  83 c1 08                 add     ecx, 8
  016D11  db 1b                    fistp   dword ptr [ebx]
  016D13  8b 74 24 0c              mov     esi, [esp+3Ch+var_30]
  016D17  89 4c 24 34              mov     [esp+3Ch+var_8], ecx
  016D1B  85 f6                    test    esi, esi
  016D1D  7d 06                    jge     short loc_16D25
  016D1F  31 ff                    xor     edi, edi
  016D21  89 7c 24 0c              mov     [esp+3Ch+var_30], edi
  016D25  83 7c 24 08 00           cmp     [esp+3Ch+var_34], 0
  016D2A  7d 06                    jge     short loc_16D32
  016D2C  31 d2                    xor     edx, edx
  016D2E  89 54 24 08              mov     [esp+3Ch+var_34], edx
  016D32  8b 44 24 0c              mov     eax, [esp+3Ch+var_30]
  016D36  8b 1d a8 33 0d 00        mov     ebx, __unodes; D:\SOURCE\PREY\texture.c
  016D3C  39 d8                    cmp     eax, ebx
  016D3E  7e 04                    jle     short loc_16D44
  016D40  89 5c 24 0c              mov     [esp+3Ch+var_30], ebx
  016D44  8b 44 24 08              mov     eax, [esp+3Ch+var_34]
  016D48  8b 0d 84 33 0d 00        mov     ecx, __vnodes; D:\SOURCE\PREY\texture.c
  016D4E  39 c8                    cmp     eax, ecx
  016D50  7e 04                    jle     short loc_16D56
  016D52  89 4c 24 08              mov     [esp+3Ch+var_34], ecx
  016D56  8b 5c 24 0c              mov     ebx, [esp+3Ch+var_30]
  016D5A  8b 4c 24 14              mov     ecx, [esp+3Ch+var_28]
  016D5E  8b 7c 24 04              mov     edi, [esp+3Ch+var_38]
  016D62  8b 74 24 10              mov     esi, [esp+3Ch+var_2C]
  016D66  83 ef 08                 sub     edi, 8
  016D69  29 cb                    sub     ebx, ecx
  016D6B  8b 4c 24 08              mov     ecx, [esp+3Ch+var_34]
  016D6F  c1 fb 03                 sar     ebx, 3
  016D72  29 f1                    sub     ecx, esi
  016D74  89 7c 24 04              mov     [esp+3Ch+var_38], edi
  016D78  c1 f9 03                 sar     ecx, 3
  016D7B  83 ff 08                 cmp     edi, 8
  016D7E  0f 8d ac fe ff ff        jge     loc_16C30
  016D84  8b 44 24 04              mov     eax, [esp+3Ch+var_38]
  016D88  8b 15 68 25 04 00        mov     edx, __shading; D:\SOURCE\PREY\engine.c
  016D8E  40                       inc     eax
  016D8F  85 d2                    test    edx, edx
  016D91  74 58                    jz      short loc_16DEB
  016D93  83 3d 88 26 04 00 00     cmp     _blockshading, 0; D:\SOURCE\PREY\cli.c
  016D9A  74 3a                    jz      short loc_16DD6
  016D9C  8b 54 24 28              mov     edx, [esp+3Ch+var_14]
  016DA0  89 1d c4 33 0d 00        mov     _RASTER_ustep, ebx; D:\SOURCE\PREY\texture.c
  016DA6  89 15 d8 33 0d 00        mov     _RASTER_destptr, edx; D:\SOURCE\PREY\texture.c
  016DAC  8b 54 24 14              mov     edx, [esp+3Ch+var_28]
  016DB0  89 0d d0 33 0d 00        mov     _RASTER_vstep, ecx; D:\SOURCE\PREY\texture.c
  016DB6  89 15 cc 33 0d 00        mov     _RASTER_ufrac, edx; D:\SOURCE\PREY\texture.c
  016DBC  8b 54 24 10              mov     edx, [esp+3Ch+var_2C]
  016DC0  a3 c0 33 0d 00           mov     _RASTER_count, eax; D:\SOURCE\PREY\texture.c
  016DC5  89 15 c8 33 0d 00        mov     _RASTER_vfrac, edx; D:\SOURCE\PREY\texture.c
  016DCB  85 c0                    test    eax, eax
  016DCD  7e 2f                    jle     short loc_16DFE
  016DCF  e8 9c 92 01 00           call    RASTER_DrawBlockLine_; raster.asm
  016DD4  eb 28                    jmp     short loc_16DFE
  016DD6  50                       push    eax
  016DD7  8b 44 24 38              mov     eax, [esp+40h+var_8]
  016DDB  50                       push    eax
  016DDC  8b 54 24 18              mov     edx, [esp+44h+var_2C]
  016DE0  8b 44 24 1c              mov     eax, [esp+44h+var_28]
  016DE4  e8 63 f9 ff ff           call    DrawShadeSpan_; D:\SOURCE\PREY\texture.c
  016DE9  eb 13                    jmp     short loc_16DFE
  016DEB  50                       push    eax
  016DEC  8b 74 24 38              mov     esi, [esp+40h+var_8]
  016DF0  56                       push    esi
  016DF1  8b 54 24 18              mov     edx, [esp+44h+var_2C]
  016DF5  8b 44 24 1c              mov     eax, [esp+44h+var_28]
  016DF9  e8 86 fa ff ff           call    DrawUnshadedSpan_; D:\SOURCE\PREY\texture.c
  016DFE  89 ec                    mov     esp, ebp
  016E00  5d                       pop     ebp
  016E01  5f                       pop     edi
  016E02  5e                       pop     esi
  016E03  c3                       retn

UVatXYZ_:  ; 16E04
  016E04  51                       push    ecx
  016E05  56                       push    esi
  016E06  83 ec 0c                 sub     esp, 0Ch
  016E09  89 d1                    mov     ecx, edx
  016E0B  89 de                    mov     esi, ebx
  016E0D  d9 44 24 18              fld     [esp+14h+arg_0]
  016E11  8d 58 18                 lea     ebx, [eax+18h]
  016E14  d9 44 24 1c              fld     [esp+14h+arg_4]
  016E18  8d 50 24                 lea     edx, [eax+24h]
  016E1B  d8 63 04                 fsub    dword ptr [ebx+4]
  016E1E  d9 c9                    fxch    st(1)
  016E20  d8 23                    fsub    dword ptr [ebx]
  016E22  d9 c9                    fxch    st(1)
  016E24  d9 54 24 04              fst     [esp+14h+var_10]
  016E28  d8 4a 04                 fmul    dword ptr [edx+4]
  016E2B  d9 c9                    fxch    st(1)
  016E2D  d9 14 24                 fst     [esp+14h+var_14]
  016E30  d8 0a                    fmul    dword ptr [edx]
  016E32  d9 44 24 20              fld     [esp+14h+arg_8]
  016E36  d8 63 08                 fsub    dword ptr [ebx+8]
  016E39  d9 c9                    fxch    st(1)
  016E3B  de c2                    faddp   st(2), st
  016E3D  d9 54 24 08              fst     [esp+14h+var_C]
  016E41  d8 4a 08                 fmul    dword ptr [edx+8]
  016E44  de c1                    faddp   st(1), st
  016E46  d9 05 2c 33 0d 00        fld     __texture_scale; D:\SOURCE\PREY\loader.c
  016E4C  dc c9                    fmul    st(1), st
  016E4E  d9 44 24 04              fld     [esp+14h+var_10]
  016E52  d9 ca                    fxch    st(2)
  016E54  d9 19                    fstp    dword ptr [ecx]
  016E56  d9 c9                    fxch    st(1)
  016E58  d8 48 34                 fmul    dword ptr [eax+34h]
  016E5B  d9 04 24                 fld     [esp+14h+var_14]
  016E5E  d8 48 30                 fmul    dword ptr [eax+30h]
  016E61  de c1                    faddp   st(1), st
  016E63  d9 44 24 08              fld     [esp+14h+var_C]
  016E67  d8 48 38                 fmul    dword ptr [eax+38h]
  016E6A  de c1                    faddp   st(1), st
  016E6C  de c9                    fmulp   st(1), st
  016E6E  83 c0 30                 add     eax, 30h ; '0'
  016E71  d9 1e                    fstp    dword ptr [esi]
  016E73  83 c4 0c                 add     esp, 0Ch
  016E76  5e                       pop     esi
  016E77  59                       pop     ecx
  016E78  c2 0c 00                 retn    0Ch
  016E7B  90                       nop

XYZatUV_:  ; 16E7C
  016E7C  56                       push    esi
  016E7D  57                       push    edi
  016E7E  89 d7                    mov     edi, edx
  016E80  89 de                    mov     esi, ebx
  016E82  8d 50 18                 lea     edx, [eax+18h]
  016E85  8d 58 24                 lea     ebx, [eax+24h]
  016E88  d9 44 24 0c              fld     [esp+8+arg_0]
  016E8C  d9 03                    fld     dword ptr [ebx]
  016E8E  d8 c9                    fmul    st, st(1)
  016E90  d8 02                    fadd    dword ptr [edx]
  016E92  d9 44 24 10              fld     [esp+8+arg_4]
  016E96  d9 40 30                 fld     dword ptr [eax+30h]
  016E99  d8 c9                    fmul    st, st(1)
  016E9B  de c2                    faddp   st(2), st
  016E9D  d9 c9                    fxch    st(1)
  016E9F  d9 1f                    fstp    dword ptr [edi]
  016EA1  d9 43 04                 fld     dword ptr [ebx+4]
  016EA4  d8 ca                    fmul    st, st(2)
  016EA6  d8 42 04                 fadd    dword ptr [edx+4]
  016EA9  d9 40 34                 fld     dword ptr [eax+34h]
  016EAC  d8 ca                    fmul    st, st(2)
  016EAE  de c1                    faddp   st(1), st
  016EB0  d9 1e                    fstp    dword ptr [esi]
  016EB2  d9 43 08                 fld     dword ptr [ebx+8]
  016EB5  de ca                    fmulp   st(2), st
  016EB7  d9 c9                    fxch    st(1)
  016EB9  d8 42 08                 fadd    dword ptr [edx+8]
  016EBC  d9 40 38                 fld     dword ptr [eax+38h]
  016EBF  de ca                    fmulp   st(2), st
  016EC1  de c1                    faddp   st(1), st
  016EC3  83 c0 30                 add     eax, 30h ; '0'
  016EC6  d9 19                    fstp    dword ptr [ecx]
  016EC8  5f                       pop     edi
  016EC9  5e                       pop     esi
  016ECA  c2 08 00                 retn    8
  016ECD  00 00 00                 align 10h
