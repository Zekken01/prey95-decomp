
InitCamera_:  ; 13E40
  013E40  53                       push    ebx
  013E41  51                       push    ecx
  013E42  52                       push    edx
  013E43  56                       push    esi
  013E44  57                       push    edi
  013E45  55                       push    ebp
  013E46  89 e5                    mov     ebp, esp
  013E48  83 ec 6c                 sub     esp, 6Ch
  013E4B  83 e4 f8                 and     esp, 0FFFFFFF8h
  013E4E  89 c1                    mov     ecx, eax
  013E50  bb 98 00 00 00           mov     ebx, 98h
  013E55  31 d2                    xor     edx, edx
  013E57  e8 b4 7d 00 00           call    memset_; set386
  013E5C  ba dc 01 04 00           mov     edx, offset aCamera; "CAMERA"
  013E61  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013E66  e8 a9 bf 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  013E6B  ba e4 01 04 00           mov     edx, (offset aViewpoint+1); "viewpoint"
  013E70  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013E75  e8 9a bf 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  013E7A  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013E7F  31 d2                    xor     edx, edx
  013E81  e8 5a bd 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013E86  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013E8B  31 d2                    xor     edx, edx
  013E8D  e8 28 c2 00 00           call    strtod_; strtod
  013E92  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013E97  31 d2                    xor     edx, edx
  013E99  d9 59 60                 fstp    dword ptr [ecx+60h]
  013E9C  e8 3f bd 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013EA1  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013EA6  31 d2                    xor     edx, edx
  013EA8  e8 0d c2 00 00           call    strtod_; strtod
  013EAD  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013EB2  31 d2                    xor     edx, edx
  013EB4  d9 59 64                 fstp    dword ptr [ecx+64h]
  013EB7  e8 24 bd 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013EBC  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013EC1  31 d2                    xor     edx, edx
  013EC3  e8 f2 c1 00 00           call    strtod_; strtod
  013EC8  ba f0 01 04 00           mov     edx, (offset aGeviewnormal+2); "viewnormal"
  013ECD  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013ED2  d9 59 68                 fstp    dword ptr [ecx+68h]
  013ED5  e8 3a bf 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  013EDA  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013EDF  31 d2                    xor     edx, edx
  013EE1  e8 fa bc 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013EE6  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013EEB  31 d2                    xor     edx, edx
  013EED  e8 c8 c1 00 00           call    strtod_; strtod
  013EF2  d9 5c 24 30              fstp    [esp+6Ch+var_3C]
  013EF6  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013EFB  31 d2                    xor     edx, edx
  013EFD  e8 de bc 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013F02  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013F07  31 d2                    xor     edx, edx
  013F09  e8 ac c1 00 00           call    strtod_; strtod
  013F0E  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013F13  31 d2                    xor     edx, edx
  013F15  d9 5c 24 34              fstp    [esp+6Ch+var_38]
  013F19  e8 c2 bc 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013F1E  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  013F23  31 d2                    xor     edx, edx
  013F25  e8 90 c1 00 00           call    strtod_; strtod
  013F2A  d9 5c 24 38              fstp    [esp+6Ch+var_34]
  013F2E  8d 44 24 30              lea     eax, [esp+6Ch+var_3C]
  013F32  ba fc 01 04 00           mov     edx, (offset aViewangle+1); "viewangle"
  013F37  e8 e4 36 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  013F3C  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013F41  e8 ce be 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  013F46  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  013F4B  31 d2                    xor     edx, edx
  013F4D  e8 8e bc 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  013F52  d9 44 24 34              fld     [esp+6Ch+var_38]
  013F56  d9 e1                    fabs
  013F58  d9 44 24 30              fld     [esp+6Ch+var_3C]
  013F5C  d9 e1                    fabs
  013F5E  31 db                    xor     ebx, ebx
  013F60  ba 00 00 80 3f           mov     edx, 3F800000h
  013F65  89 5c 24 1c              mov     [esp+6Ch+var_50], ebx
  013F69  89 5c 24 20              mov     [esp+6Ch+var_4C], ebx
  013F6D  89 5c 24 0c              mov     [esp+6Ch+var_60], ebx
  013F71  89 5c 24 14              mov     [esp+6Ch+var_58], ebx
  013F75  89 54 24 18              mov     [esp+6Ch+var_54], edx
  013F79  89 54 24 10              mov     [esp+6Ch+var_5C], edx
  013F7D  d9 c9                    fxch    st(1)
  013F7F  dd 5c 24 5c              fstp    [esp+6Ch+var_10]
  013F83  dd 54 24 64              fst     [esp+6Ch+var_8]
  013F87  dc 5c 24 5c              fcomp   [esp+6Ch+var_10]
  013F8B  df e0                    fnstsw  ax
  013F8D  9e                       sahf
  013F8E  76 18                    jbe     short loc_13FA8
  013F90  d9 44 24 38              fld     [esp+6Ch+var_34]
  013F94  d9 e1                    fabs
  013F96  dc 5c 24 64              fcomp   [esp+6Ch+var_8]
  013F9A  df e0                    fnstsw  ax
  013F9C  9e                       sahf
  013F9D  68 00 00 80 bf           push    0BF800000h
  013FA2  8d 54 24 10              lea     edx, [esp+70h+var_60]
  013FA6  eb 16                    jmp     short loc_13FBE
  013FA8  d9 44 24 38              fld     [esp+6Ch+var_34]
  013FAC  d9 e1                    fabs
  013FAE  dc 5c 24 5c              fcomp   [esp+6Ch+var_10]
  013FB2  df e0                    fnstsw  ax
  013FB4  9e                       sahf
  013FB5  68 00 00 80 bf           push    0BF800000h; float
  013FBA  8d 54 24 1c              lea     edx, [esp+70h+var_54]
  013FBE  8d 44 24 34              lea     eax, [esp+70h+var_3C]
  013FC2  8d 74 24 28              lea     esi, [esp+70h+var_48]
  013FC6  6a 00                    push    0; float
  013FC8  e8 a7 37 00 00           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  013FCD  8d 5c 24 24              lea     ebx, [esp+6Ch+var_48]
  013FD1  8d 54 24 30              lea     edx, [esp+6Ch+var_3C]
  013FD5  8d 44 24 3c              lea     eax, [esp+6Ch+var_30]
  013FD9  e8 a6 36 00 00           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  013FDE  68 00 00 80 bf           push    0BF800000h; float
  013FE3  8d 54 24 40              lea     edx, [esp+70h+var_30]
  013FE7  8d 44 24 40              lea     eax, [esp+70h+var_30]
  013FEB  8d 74 24 34              lea     esi, [esp+70h+var_3C]
  013FEF  e8 e4 35 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  013FF4  8d 79 24                 lea     edi, [ecx+24h]
  013FF7  a5                       movsd
  013FF8  a5                       movsd
  013FF9  a5                       movsd
  013FFA  8d 74 24 24              lea     esi, [esp+6Ch+var_48]
  013FFE  8d 79 18                 lea     edi, [ecx+18h]
  014001  a5                       movsd
  014002  a5                       movsd
  014003  a5                       movsd
  014004  8d 74 24 3c              lea     esi, [esp+6Ch+var_30]
  014008  8d 79 0c                 lea     edi, [ecx+0Ch]
  01400B  a5                       movsd
  01400C  a5                       movsd
  01400D  a5                       movsd
  01400E  c7 81 84 00 00 00 cd cc 1f 43 mov     dword ptr [ecx+84h], 431FCCCDh
  014018  d9 81 84 00 00 00        fld     dword ptr [ecx+84h]
  01401E  d8 0d 06 02 04 00        fmul    flt_40206
  014024  68 00 00 20 43           push    43200000h; float
  014029  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01402D  8d 44 24 40              lea     eax, [esp+70h+var_30]
  014031  d9 99 88 00 00 00        fstp    dword ptr [ecx+88h]
  014037  e8 9c 35 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01403C  8d 54 24 24              lea     edx, [esp+6Ch+var_48]
  014040  8d 44 24 24              lea     eax, [esp+6Ch+var_48]
  014044  68 00 00 c8 42           push    42C80000h; float
  014049  e8 8a 35 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01404E  ff b1 84 00 00 00        push    dword ptr [ecx+84h]; float
  014054  8d 54 24 34              lea     edx, [esp+70h+var_3C]
  014058  8d 44 24 34              lea     eax, [esp+70h+var_3C]
  01405C  8d 5c 24 34              lea     ebx, [esp+70h+var_3C]
  014060  e8 73 35 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  014065  d9 44 24 3c              fld     [esp+6Ch+var_30]
  014069  d9 44 24 40              fld     [esp+6Ch+var_2C]
  01406D  d9 44 24 44              fld     [esp+6Ch+var_28]
  014071  8d 54 24 24              lea     edx, [esp+6Ch+var_48]
  014075  8d 44 24 48              lea     eax, [esp+6Ch+var_24]
  014079  d9 ca                    fxch    st(2)
  01407B  d8 44 24 24              fadd    [esp+6Ch+var_48]
  01407F  d9 c9                    fxch    st(1)
  014081  d8 44 24 28              fadd    [esp+6Ch+var_44]
  014085  d9 ca                    fxch    st(2)
  014087  d8 44 24 2c              fadd    [esp+6Ch+var_40]
  01408B  d9 c9                    fxch    st(1)
  01408D  d8 44 24 30              fadd    [esp+6Ch+var_3C]
  014091  d9 ca                    fxch    st(2)
  014093  d8 44 24 34              fadd    [esp+6Ch+var_38]
  014097  d9 c9                    fxch    st(1)
  014099  d8 44 24 38              fadd    [esp+6Ch+var_34]
  01409D  d9 ca                    fxch    st(2)
  01409F  d9 1c 24                 fstp    [esp+6Ch+var_6C]
  0140A2  d9 5c 24 04              fstp    [esp+6Ch+var_68]
  0140A6  d9 5c 24 08              fstp    [esp+6Ch+var_64]
  0140AA  e8 f1 34 00 00           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  0140AF  89 e0                    mov     eax, esp
  0140B1  e8 6a 35 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  0140B6  8d 44 24 48              lea     eax, [esp+6Ch+var_24]
  0140BA  e8 61 35 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  0140BF  8d 44 24 30              lea     eax, [esp+6Ch+var_3C]
  0140C3  e8 58 35 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  0140C8  d9 44 24 04              fld     [esp+6Ch+var_68]
  0140CC  d8 4c 24 34              fmul    [esp+6Ch+var_38]
  0140D0  d9 04 24                 fld     [esp+6Ch+var_6C]
  0140D3  d8 4c 24 30              fmul    [esp+6Ch+var_3C]
  0140D7  de c1                    faddp   st(1), st
  0140D9  d9 44 24 08              fld     [esp+6Ch+var_64]
  0140DD  d8 4c 24 38              fmul    [esp+6Ch+var_34]
  0140E1  de c1                    faddp   st(1), st
  0140E3  d9 54 24 54              fst     [esp+6Ch+var_18]
  0140E7  d8 4c 24 54              fmul    [esp+6Ch+var_18]
  0140EB  d9 e8                    fld1
  0140ED  de e1                    fsubrp  st(1), st
  0140EF  d9 fa                    fsqrt
  0140F1  d9 05 70 26 04 00        fld     flt_42670
  0140F7  d9 41 10                 fld     dword ptr [ecx+10h]
  0140FA  d8 c9                    fmul    st, st(1)
  0140FC  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  0140FF  d8 ca                    fmul    st, st(2)
  014101  d9 41 28                 fld     dword ptr [ecx+28h]
  014104  de cb                    fmulp   st(3), st
  014106  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  014109  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  01410F  d9 41 18                 fld     dword ptr [ecx+18h]
  014112  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  014118  8b 44 24 54              mov     eax, [esp+6Ch+var_18]
  01411C  d9 cd                    fxch    st(5)
  01411E  d9 5c 24 58              fstp    [esp+6Ch+var_14]
  014122  89 41 78                 mov     [ecx+78h], eax
  014125  8b 44 24 58              mov     eax, [esp+6Ch+var_14]
  014129  89 41 7c                 mov     [ecx+7Ch], eax
  01412C  d9 44 24 4c              fld     [esp+6Ch+var_20]
  014130  d8 4c 24 34              fmul    [esp+6Ch+var_38]
  014134  d9 c9                    fxch    st(1)
  014136  de c3                    faddp   st(3), st
  014138  d9 44 24 48              fld     [esp+6Ch+var_24]
  01413C  d8 4c 24 30              fmul    [esp+6Ch+var_3C]
  014140  d9 41 14                 fld     dword ptr [ecx+14h]
  014143  d8 0d 74 26 04 00        fmul    flt_42674
  014149  d9 c9                    fxch    st(1)
  01414B  de c2                    faddp   st(2), st
  01414D  de c3                    faddp   st(3), st
  01414F  d9 44 24 50              fld     [esp+6Ch+var_1C]
  014153  d8 4c 24 38              fmul    [esp+6Ch+var_34]
  014157  d9 cb                    fxch    st(3)
  014159  d9 59 54                 fstp    dword ptr [ecx+54h]
  01415C  d9 41 10                 fld     dword ptr [ecx+10h]
  01415F  d9 cd                    fxch    st(5)
  014161  de c2                    faddp   st(2), st
  014163  d9 cc                    fxch    st(4)
  014165  d8 0d 4c 26 04 00        fmul    flt_4264C
  01416B  d9 41 20                 fld     dword ptr [ecx+20h]
  01416E  d8 0d 74 26 04 00        fmul    flt_42674
  014174  d9 41 24                 fld     dword ptr [ecx+24h]
  014177  d9 c9                    fxch    st(1)
  014179  de c3                    faddp   st(3), st
  01417B  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  014181  d9 ca                    fxch    st(2)
  014183  d9 59 58                 fstp    dword ptr [ecx+58h]
  014186  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  014189  d9 ca                    fxch    st(2)
  01418B  de c4                    faddp   st(4), st
  01418D  d9 c9                    fxch    st(1)
  01418F  d8 0d 4c 26 04 00        fmul    flt_4264C
  014195  d9 41 2c                 fld     dword ptr [ecx+2Ch]
  014198  d8 0d 74 26 04 00        fmul    flt_42674
  01419E  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  0141A1  d9 c9                    fxch    st(1)
  0141A3  de c5                    faddp   st(5), st
  0141A5  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  0141AB  d9 cc                    fxch    st(4)
  0141AD  d9 59 5c                 fstp    dword ptr [ecx+5Ch]
  0141B0  d9 41 28                 fld     dword ptr [ecx+28h]
  0141B3  d9 cc                    fxch    st(4)
  0141B5  de c2                    faddp   st(2), st
  0141B7  d9 cb                    fxch    st(3)
  0141B9  d8 0d 4c 26 04 00        fmul    flt_4264C
  0141BF  d9 41 14                 fld     dword ptr [ecx+14h]
  0141C2  d8 0d 50 26 04 00        fmul    flt_42650
  0141C8  d9 41 18                 fld     dword ptr [ecx+18h]
  0141CB  d9 c9                    fxch    st(1)
  0141CD  de c3                    faddp   st(3), st
  0141CF  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  0141D5  d9 ca                    fxch    st(2)
  0141D7  d9 59 30                 fstp    dword ptr [ecx+30h]
  0141DA  d9 41 10                 fld     dword ptr [ecx+10h]
  0141DD  d9 ca                    fxch    st(2)
  0141DF  de c4                    faddp   st(4), st
  0141E1  d9 c9                    fxch    st(1)
  0141E3  d8 0d 58 26 04 00        fmul    flt_42658
  0141E9  d9 41 20                 fld     dword ptr [ecx+20h]
  0141EC  d8 0d 50 26 04 00        fmul    flt_42650
  0141F2  d9 41 24                 fld     dword ptr [ecx+24h]
  0141F5  d9 c9                    fxch    st(1)
  0141F7  de c5                    faddp   st(5), st
  0141F9  d8 0d 48 26 04 00        fmul    __IVEC; D:\SOURCE\PREY\vector3.c
  0141FF  d9 cc                    fxch    st(4)
  014201  d9 59 34                 fstp    dword ptr [ecx+34h]
  014204  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  014207  d9 cc                    fxch    st(4)
  014209  de c2                    faddp   st(2), st
  01420B  d9 cb                    fxch    st(3)
  01420D  d8 0d 58 26 04 00        fmul    flt_42658
  014213  d9 41 2c                 fld     dword ptr [ecx+2Ch]
  014216  d8 0d 50 26 04 00        fmul    flt_42650
  01421C  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  01421F  d9 c9                    fxch    st(1)
  014221  de c3                    faddp   st(3), st
  014223  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  014229  d9 ca                    fxch    st(2)
  01422B  d9 59 38                 fstp    dword ptr [ecx+38h]
  01422E  d9 41 28                 fld     dword ptr [ecx+28h]
  014231  d9 ca                    fxch    st(2)
  014233  de c4                    faddp   st(4), st
  014235  d9 c9                    fxch    st(1)
  014237  d8 0d 58 26 04 00        fmul    flt_42658
  01423D  d9 41 14                 fld     dword ptr [ecx+14h]
  014240  d8 0d 5c 26 04 00        fmul    flt_4265C
  014246  d9 41 18                 fld     dword ptr [ecx+18h]
  014249  d9 c9                    fxch    st(1)
  01424B  de c5                    faddp   st(5), st
  01424D  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  014253  d9 cc                    fxch    st(4)
  014255  d9 59 3c                 fstp    dword ptr [ecx+3Ch]
  014258  d9 41 10                 fld     dword ptr [ecx+10h]
  01425B  d9 cc                    fxch    st(4)
  01425D  de c2                    faddp   st(2), st
  01425F  d9 cb                    fxch    st(3)
  014261  d8 0d 64 26 04 00        fmul    flt_42664
  014267  d9 41 20                 fld     dword ptr [ecx+20h]
  01426A  d8 0d 5c 26 04 00        fmul    flt_4265C
  014270  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  014273  d9 c9                    fxch    st(1)
  014275  de c3                    faddp   st(3), st
  014277  d8 0d 64 26 04 00        fmul    flt_42664
  01427D  d9 ca                    fxch    st(2)
  01427F  d9 59 40                 fstp    dword ptr [ecx+40h]
  014282  d9 41 24                 fld     dword ptr [ecx+24h]
  014285  d8 0d 54 26 04 00        fmul    __JVEC; D:\SOURCE\PREY\vector3.c
  01428B  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  01428E  d9 c9                    fxch    st(1)
  014290  de c5                    faddp   st(5), st
  014292  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  014298  d9 41 2c                 fld     dword ptr [ecx+2Ch]
  01429B  d8 0d 5c 26 04 00        fmul    flt_4265C
  0142A1  d9 c9                    fxch    st(1)
  0142A3  de c2                    faddp   st(2), st
  0142A5  d9 41 18                 fld     dword ptr [ecx+18h]
  0142A8  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  0142AE  de c3                    faddp   st(3), st
  0142B0  de c4                    faddp   st(4), st
  0142B2  d9 41 14                 fld     dword ptr [ecx+14h]
  0142B5  d8 0d 68 26 04 00        fmul    flt_42668
  0142BB  d9 41 20                 fld     dword ptr [ecx+20h]
  0142BE  d8 0d 68 26 04 00        fmul    flt_42668
  0142C4  d9 c9                    fxch    st(1)
  0142C6  de c2                    faddp   st(2), st
  0142C8  de c2                    faddp   st(2), st
  0142CA  d9 cb                    fxch    st(3)
  0142CC  d9 59 44                 fstp    dword ptr [ecx+44h]
  0142CF  d9 c9                    fxch    st(1)
  0142D1  de c3                    faddp   st(3), st
  0142D3  d9 c9                    fxch    st(1)
  0142D5  d9 59 48                 fstp    dword ptr [ecx+48h]
  0142D8  d9 c9                    fxch    st(1)
  0142DA  d9 5c 24 54              fstp    [esp+6Ch+var_18]
  0142DE  8b 44 24 54              mov     eax, [esp+6Ch+var_18]
  0142E2  d9 59 4c                 fstp    dword ptr [ecx+4Ch]
  0142E5  89 81 80 00 00 00        mov     [ecx+80h], eax
  0142EB  d9 41 28                 fld     dword ptr [ecx+28h]
  0142EE  d8 0d 64 26 04 00        fmul    flt_42664
  0142F4  d9 41 24                 fld     dword ptr [ecx+24h]
  0142F7  d8 0d 60 26 04 00        fmul    __KVEC; D:\SOURCE\PREY\vector3.c
  0142FD  de c1                    faddp   st(1), st
  0142FF  d9 41 2c                 fld     dword ptr [ecx+2Ch]
  014302  d8 0d 68 26 04 00        fmul    flt_42668
  014308  bb cd cc cc 3f           mov     ebx, 3FCCCCCDh
  01430D  be 80 02 00 00           mov     esi, 280h
  014312  de c1                    faddp   st(1), st
  014314  89 1d 0c 33 0d 00        mov     __aspect_ratio, ebx; D:\SOURCE\PREY\loader.c
  01431A  d9 59 50                 fstp    dword ptr [ecx+50h]
  01431D  b9 00 00 20 3f           mov     ecx, 3F200000h
  014322  89 35 20 33 0d 00        mov     __fixed_inv_aspect_ratio, esi; D:\SOURCE\PREY\loader.c
  014328  89 0d 28 33 0d 00        mov     __inv_aspect_ratio, ecx; D:\SOURCE\PREY\loader.c
  01432E  89 ec                    mov     esp, ebp
  014330  5d                       pop     ebp
  014331  5f                       pop     edi
  014332  5e                       pop     esi
  014333  5a                       pop     edx
  014334  59                       pop     ecx
  014335  5b                       pop     ebx
  014336  c3                       retn
  014337  90                       nop

ReadBSPPolygon_:  ; 14338
  014338  53                       push    ebx
  014339  51                       push    ecx
  01433A  52                       push    edx
  01433B  56                       push    esi
  01433C  57                       push    edi
  01433D  55                       push    ebp
  01433E  81 ec cc 00 00 00        sub     esp, 0CCh
  014344  89 c5                    mov     ebp, eax
  014346  8d 94 24 c8 00 00 00     lea     edx, [esp+0E4h+var_1C]
  01434D  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014352  31 db                    xor     ebx, ebx
  014354  e8 f7 ba 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  014359  8b 94 24 c8 00 00 00     mov     edx, [esp+0E4h+var_1C]
  014360  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  014367  29 d0                    sub     eax, edx
  014369  c1 e0 02                 shl     eax, 2
  01436C  29 d0                    sub     eax, edx
  01436E  8b 75 30                 mov     esi, [ebp+30h]
  014371  c1 e0 04                 shl     eax, 4
  014374  01 c6                    add     esi, eax
  014376  8a 15 1c 26 04 00        mov     dl, byte_4261C
  01437C  89 e1                    mov     ecx, esp
  01437E  88 16                    mov     [esi], dl
  014380  fe c2                    inc     dl
  014382  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014387  88 15 1c 26 04 00        mov     byte_4261C, dl
  01438D  ba 0c 02 04 00           mov     edx, (offset aIverts+2); "verts"
  014392  31 ff                    xor     edi, edi
  014394  e8 7b ba 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014399  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  01439E  31 d2                    xor     edx, edx
  0143A0  e8 b7 b6 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  0143A5  83 f8 01                 cmp     eax, 1
  0143A8  75 14                    jnz     short loc_143BE
  0143AA  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0143AF  89 ca                    mov     edx, ecx
  0143B1  31 db                    xor     ebx, ebx
  0143B3  e8 98 ba 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  0143B8  47                       inc     edi
  0143B9  83 c1 04                 add     ecx, 4
  0143BC  eb db                    jmp     short loc_14399
  0143BE  89 7e 04                 mov     [esi+4], edi
  0143C1  8d 04 bd 00 00 00 00     lea     eax, ds:0[edi*4]
  0143C8  31 d2                    xor     edx, edx
  0143CA  e8 85 7b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0143CF  8b 5e 04                 mov     ebx, [esi+4]
  0143D2  89 46 08                 mov     [esi+8], eax
  0143D5  85 db                    test    ebx, ebx
  0143D7  7e 1e                    jle     short loc_143F7
  0143D9  31 c0                    xor     eax, eax
  0143DB  8b 3c 04                 mov     edi, [esp+eax+0E4h+var_E4]
  0143DE  8b 4d 38                 mov     ecx, [ebp+38h]
  0143E1  c1 e7 05                 shl     edi, 5
  0143E4  01 f9                    add     ecx, edi
  0143E6  8b 7e 08                 mov     edi, [esi+8]
  0143E9  89 0c 07                 mov     [edi+eax], ecx
  0143EC  42                       inc     edx
  0143ED  8b 4e 04                 mov     ecx, [esi+4]
  0143F0  83 c0 04                 add     eax, 4
  0143F3  39 ca                    cmp     edx, ecx
  0143F5  7c e4                    jl      short loc_143DB
  0143F7  ba 14 02 04 00           mov     edx, (offset aZtname+2); "tname"
  0143FC  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014401  e8 0e ba 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014406  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  01440B  31 d2                    xor     edx, edx
  01440D  e8 ce b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014412  ba 1c 02 04 00           mov     edx, (offset aENull+2); "NULL"
  014417  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01441C  e8 4f be 00 00           call    strcmp_; cmp386
  014421  85 c0                    test    eax, eax
  014423  74 15                    jz      short loc_1443A
  014425  bb 01 00 00 00           mov     ebx, 1
  01442A  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01442F  8b 15 18 3d 0d 00        mov     edx, _mainzone; D:\SOURCE\PREY\preymain.c
  014435  e8 4e 84 00 00           call    WAD_CacheLumpName_; P:\LIBMACT\wad.c
  01443A  89 46 5c                 mov     [esi+5Ch], eax
  01443D  ba 24 02 04 00           mov     edx, (offset a2Ztu+3); "tu"
  014442  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014447  e8 c8 b9 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  01444C  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014451  31 d2                    xor     edx, edx
  014453  e8 88 b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014458  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01445D  31 d2                    xor     edx, edx
  01445F  e8 56 bc 00 00           call    strtod_; strtod
  014464  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014469  31 d2                    xor     edx, edx
  01446B  d9 5e 24                 fstp    dword ptr [esi+24h]
  01446E  e8 6d b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014473  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014478  31 d2                    xor     edx, edx
  01447A  e8 3b bc 00 00           call    strtod_; strtod
  01447F  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014484  31 d2                    xor     edx, edx
  014486  d9 5e 28                 fstp    dword ptr [esi+28h]
  014489  e8 52 b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01448E  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014493  31 d2                    xor     edx, edx
  014495  e8 20 bc 00 00           call    strtod_; strtod
  01449A  ba 28 02 04 00           mov     edx, (offset aNtv+1); "tv"
  01449F  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0144A4  d9 5e 2c                 fstp    dword ptr [esi+2Ch]
  0144A7  e8 68 b9 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  0144AC  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0144B1  31 d2                    xor     edx, edx
  0144B3  e8 28 b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0144B8  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0144BD  31 d2                    xor     edx, edx
  0144BF  e8 f6 bb 00 00           call    strtod_; strtod
  0144C4  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0144C9  31 d2                    xor     edx, edx
  0144CB  d9 5e 30                 fstp    dword ptr [esi+30h]
  0144CE  e8 0d b7 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0144D3  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0144D8  31 d2                    xor     edx, edx
  0144DA  e8 db bb 00 00           call    strtod_; strtod
  0144DF  d9 5e 34                 fstp    dword ptr [esi+34h]
  0144E2  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0144E7  31 d2                    xor     edx, edx
  0144E9  e8 f2 b6 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0144EE  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0144F3  31 d2                    xor     edx, edx
  0144F5  e8 c0 bb 00 00           call    strtod_; strtod
  0144FA  ba 2c 02 04 00           mov     edx, (offset aTo+1); "to"
  0144FF  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014504  d9 5e 38                 fstp    dword ptr [esi+38h]
  014507  e8 08 b9 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  01450C  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014511  31 d2                    xor     edx, edx
  014513  e8 c8 b6 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014518  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01451D  31 d2                    xor     edx, edx
  01451F  e8 96 bb 00 00           call    strtod_; strtod
  014524  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014529  31 d2                    xor     edx, edx
  01452B  d9 5e 18                 fstp    dword ptr [esi+18h]
  01452E  e8 ad b6 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014533  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014538  31 d2                    xor     edx, edx
  01453A  8d 4e 20                 lea     ecx, [esi+20h]
  01453D  e8 78 bb 00 00           call    strtod_; strtod
  014542  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014547  31 d2                    xor     edx, edx
  014549  d9 5e 1c                 fstp    dword ptr [esi+1Ch]
  01454C  e8 8f b6 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014551  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014556  31 d2                    xor     edx, edx
  014558  8d 5e 1c                 lea     ebx, [esi+1Ch]
  01455B  e8 5a bb 00 00           call    strtod_; strtod
  014560  ff b6 a8 00 00 00        push    dword ptr [esi+0A8h]; float
  014566  8d 56 18                 lea     edx, [esi+18h]
  014569  ff b6 a0 00 00 00        push    dword ptr [esi+0A0h]; float
  01456F  89 f0                    mov     eax, esi
  014571  d9 5e 20                 fstp    dword ptr [esi+20h]
  014574  e8 03 29 00 00           call    XYZatUV_; D:\SOURCE\PREY\texture.c
  014579  89 f0                    mov     eax, esi
  01457B  e8 b8 12 00 00           call    InitPolygon_; D:\SOURCE\PREY\loader.c
  014580  8b 84 24 c8 00 00 00     mov     eax, [esp+0E4h+var_1C]
  014587  81 c4 cc 00 00 00        add     esp, 0CCh
  01458D  5d                       pop     ebp
  01458E  5f                       pop     edi
  01458F  5e                       pop     esi
  014590  5a                       pop     edx
  014591  59                       pop     ecx
  014592  5b                       pop     ebx
  014593  c3                       retn

FreeBSPPolygon_:  ; 14594
  014594  8b 40 08                 mov     eax, [eax+8]
  014597  90                       nop

FreeVertexComponents_:  ; 14598
  014598  e9 ff 79 00 00           jmp     SafeFree_; P:\LIBMACT\util_lib.c
  01459D  8d 40 00                 lea     eax, [eax+0]

ReadBSPNode_:  ; 145A0
  0145A0  53                       push    ebx
  0145A1  51                       push    ecx
  0145A2  52                       push    edx
  0145A3  56                       push    esi
  0145A4  57                       push    edi
  0145A5  55                       push    ebp
  0145A6  81 ec b4 0f 00 00        sub     esp, 0FB4h
  0145AC  89 c6                    mov     esi, eax
  0145AE  ba 30 02 04 00           mov     edx, (offset aNode+1); "node"
  0145B3  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0145B8  e8 57 b8 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  0145BD  31 db                    xor     ebx, ebx
  0145BF  8d 94 24 a0 0f 00 00     lea     edx, [esp+0FCCh+var_2C]
  0145C6  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0145CB  e8 80 b8 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  0145D0  8b 94 24 a0 0f 00 00     mov     edx, [esp+0FCCh+var_2C]
  0145D7  89 d0                    mov     eax, edx
  0145D9  c1 e0 04                 shl     eax, 4
  0145DC  01 d0                    add     eax, edx
  0145DE  8b 4e 2c                 mov     ecx, [esi+2Ch]
  0145E1  c1 e0 02                 shl     eax, 2
  0145E4  bb 44 00 00 00           mov     ebx, 44h ; 'D'
  0145E9  01 c1                    add     ecx, eax
  0145EB  31 d2                    xor     edx, edx
  0145ED  89 c8                    mov     eax, ecx
  0145EF  e8 1c 76 00 00           call    memset_; set386
  0145F4  8b 84 24 a0 0f 00 00     mov     eax, [esp+0FCCh+var_2C]
  0145FB  ba 38 02 04 00           mov     edx, (offset aA+3); "A"
  014600  89 41 04                 mov     [ecx+4], eax
  014603  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014608  e8 07 b8 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  01460D  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014612  31 d2                    xor     edx, edx
  014614  e8 c7 b5 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014619  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01461E  31 d2                    xor     edx, edx
  014620  e8 95 ba 00 00           call    strtod_; strtod
  014625  ba 3c 02 04 00           mov     edx, (offset aB+2); "B"
  01462A  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  01462F  d9 59 18                 fstp    dword ptr [ecx+18h]
  014632  e8 dd b7 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014637  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  01463C  31 d2                    xor     edx, edx
  01463E  e8 9d b5 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014643  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014648  31 d2                    xor     edx, edx
  01464A  e8 6b ba 00 00           call    strtod_; strtod
  01464F  ba 40 02 04 00           mov     edx, (offset aRc+2); "C"
  014654  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014659  d9 59 1c                 fstp    dword ptr [ecx+1Ch]
  01465C  e8 b3 b7 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014661  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014666  31 d2                    xor     edx, edx
  014668  e8 73 b5 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01466D  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014672  31 d2                    xor     edx, edx
  014674  e8 41 ba 00 00           call    strtod_; strtod
  014679  d9 59 20                 fstp    dword ptr [ecx+20h]
  01467C  ba 44 02 04 00           mov     edx, (offset aUrd+2); "D"
  014681  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014686  e8 89 b7 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  01468B  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014690  31 d2                    xor     edx, edx
  014692  e8 49 b5 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014697  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01469C  31 d2                    xor     edx, edx
  01469E  e8 17 ba 00 00           call    strtod_; strtod
  0146A3  d9 59 24                 fstp    dword ptr [ecx+24h]
  0146A6  89 c8                    mov     eax, ecx
  0146A8  ba 48 02 04 00           mov     edx, (offset aThinid+2); "inid"
  0146AD  e8 e6 10 00 00           call    GetNodeOffsets_; D:\SOURCE\PREY\loader.c
  0146B2  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0146B7  e8 58 b7 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  0146BC  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0146C1  31 d2                    xor     edx, edx
  0146C3  e8 18 b5 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0146C8  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0146CD  ba 50 02 04 00           mov     edx, (offset aAlOutid+3); "outid"
  0146D2  e8 3a bc 00 00           call    atoi_; atoi
  0146D7  89 41 08                 mov     [ecx+8], eax
  0146DA  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0146DF  e8 30 b7 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  0146E4  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0146E9  31 d2                    xor     edx, edx
  0146EB  e8 f0 b4 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0146F0  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0146F5  e8 17 bc 00 00           call    atoi_; atoi
  0146FA  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  0146FD  75 04                    jnz     short loc_14703
  0146FF  31 c0                    xor     eax, eax
  014701  eb 08                    jmp     short loc_1470B
  014703  c1 e0 03                 shl     eax, 3
  014706  8b 56 40                 mov     edx, [esi+40h]
  014709  01 d0                    add     eax, edx
  01470B  ba 01 00 00 00           mov     edx, 1
  014710  89 41 0c                 mov     [ecx+0Ch], eax
  014713  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014718  bb a0 0f 00 00           mov     ebx, 0FA0h
  01471D  e8 be b4 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014722  ba 01 00 00 00           mov     edx, 1
  014727  89 e0                    mov     eax, esp
  014729  66 c7 01 00 00           mov     word ptr [ecx], 0
  01472E  89 94 24 ac 0f 00 00     mov     [esp+0FCCh+var_20], edx
  014735  31 d2                    xor     edx, edx
  014737  66 c7 41 02 00 00        mov     word ptr [ecx+2], 0
  01473D  e8 ce 74 00 00           call    memset_; set386
  014742  ba 58 02 04 00           mov     edx, (offset aIzsamenormal+2); "samenormal"
  014747  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01474C  e8 1f bb 00 00           call    strcmp_; cmp386
  014751  85 c0                    test    eax, eax
  014753  0f 85 9c 00 00 00        jnz     loc_147F5
  014759  89 84 24 b0 0f 00 00     mov     [esp+0FCCh+var_1C], eax
  014760  ba 01 00 00 00           mov     edx, 1
  014765  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  01476A  e8 71 b4 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01476F  ba 64 02 04 00           mov     edx, (offset aZpolygon+1); "polygon"
  014774  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014779  e8 f2 ba 00 00           call    strcmp_; cmp386
  01477E  85 c0                    test    eax, eax
  014780  75 1f                    jnz     short loc_147A1
  014782  89 f0                    mov     eax, esi
  014784  e8 af fb ff ff           call    ReadBSPPolygon_; D:\SOURCE\PREY\loader.c
  014789  0f bf 11                 movsx   edx, word ptr [ecx]
  01478C  89 04 94                 mov     [esp+edx*4+0FCCh+var_FCC], eax
  01478F  66 8b 11                 mov     dx, [ecx]
  014792  31 c0                    xor     eax, eax
  014794  42                       inc     edx
  014795  89 84 24 ac 0f 00 00     mov     [esp+0FCCh+var_20], eax
  01479C  66 89 11                 mov     [ecx], dx
  01479F  eb 0b                    jmp     short loc_147AC
  0147A1  c7 84 24 b0 0f 00 00 01 00 00 00 mov     [esp+0FCCh+var_1C], 1
  0147AC  8b 94 24 ac 0f 00 00     mov     edx, [esp+0FCCh+var_20]
  0147B3  85 d2                    test    edx, edx
  0147B5  75 30                    jnz     short loc_147E7
  0147B7  0f bf 01                 movsx   eax, word ptr [ecx]
  0147BA  c1 e0 02                 shl     eax, 2
  0147BD  e8 92 77 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0147C2  89 41 30                 mov     [ecx+30h], eax
  0147C5  31 c0                    xor     eax, eax
  0147C7  eb 17                    jmp     short loc_147E0
  0147C9  69 3c 04 b0 00 00 00     imul    edi, [esp+eax+0FCCh+var_FCC], 0B0h
  0147D0  8b 5e 30                 mov     ebx, [esi+30h]
  0147D3  83 c0 04                 add     eax, 4
  0147D6  01 df                    add     edi, ebx
  0147D8  8b 59 30                 mov     ebx, [ecx+30h]
  0147DB  42                       inc     edx
  0147DC  89 7c 03 fc              mov     [ebx+eax-4], edi
  0147E0  0f bf 19                 movsx   ebx, word ptr [ecx]
  0147E3  39 da                    cmp     edx, ebx
  0147E5  7c e2                    jl      short loc_147C9
  0147E7  83 bc 24 b0 0f 00 00 00  cmp     [esp+0FCCh+var_1C], 0
  0147EF  0f 84 6b ff ff ff        jz      loc_14760
  0147F5  bb a0 0f 00 00           mov     ebx, 0FA0h
  0147FA  89 e0                    mov     eax, esp
  0147FC  31 d2                    xor     edx, edx
  0147FE  e8 0d 74 00 00           call    memset_; set386
  014803  ba 6c 02 04 00           mov     edx, offset aOppnormal; "oppnormal"
  014808  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01480D  e8 5e ba 00 00           call    strcmp_; cmp386
  014812  85 c0                    test    eax, eax
  014814  0f 85 78 00 00 00        jnz     loc_14892
  01481A  31 ed                    xor     ebp, ebp
  01481C  ba 01 00 00 00           mov     edx, 1
  014821  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014826  e8 b5 b3 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01482B  ba 64 02 04 00           mov     edx, (offset aZpolygon+1); "polygon"
  014830  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014835  e8 36 ba 00 00           call    strcmp_; cmp386
  01483A  85 c0                    test    eax, eax
  01483C  75 15                    jnz     short loc_14853
  01483E  89 f0                    mov     eax, esi
  014840  e8 f3 fa ff ff           call    ReadBSPPolygon_; D:\SOURCE\PREY\loader.c
  014845  8b 11                    mov     edx, [ecx]
  014847  c1 fa 10                 sar     edx, 10h
  01484A  89 04 94                 mov     [esp+edx*4+0FCCh+var_FCC], eax
  01484D  66 ff 41 02              inc     word ptr [ecx+2]
  014851  eb 05                    jmp     short loc_14858
  014853  bd 01 00 00 00           mov     ebp, 1
  014858  8b 01                    mov     eax, [ecx]
  01485A  c1 f8 10                 sar     eax, 10h
  01485D  c1 e0 02                 shl     eax, 2
  014860  31 d2                    xor     edx, edx
  014862  e8 ed 76 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  014867  89 41 34                 mov     [ecx+34h], eax
  01486A  31 c0                    xor     eax, eax
  01486C  eb 17                    jmp     short loc_14885
  01486E  69 1c 04 b0 00 00 00     imul    ebx, [esp+eax+0FCCh+var_FCC], 0B0h
  014875  8b 7e 30                 mov     edi, [esi+30h]
  014878  83 c0 04                 add     eax, 4
  01487B  01 df                    add     edi, ebx
  01487D  8b 59 34                 mov     ebx, [ecx+34h]
  014880  42                       inc     edx
  014881  89 7c 03 fc              mov     [ebx+eax-4], edi
  014885  8b 19                    mov     ebx, [ecx]
  014887  c1 fb 10                 sar     ebx, 10h
  01488A  39 da                    cmp     edx, ebx
  01488C  7c e0                    jl      short loc_1486E
  01488E  85 ed                    test    ebp, ebp
  014890  74 8a                    jz      short loc_1481C
  014892  ba 78 02 04 00           mov     edx, (offset aEnfront+2); "front"
  014897  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01489C  e8 cf b9 00 00           call    strcmp_; cmp386
  0148A1  85 c0                    test    eax, eax
  0148A3  75 3b                    jnz     short loc_148E0
  0148A5  8d 94 24 a4 0f 00 00     lea     edx, [esp+0FCCh+var_28]
  0148AC  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0148B1  31 db                    xor     ebx, ebx
  0148B3  e8 98 b5 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  0148B8  8b 94 24 a4 0f 00 00     mov     edx, [esp+0FCCh+var_28]
  0148BF  89 d0                    mov     eax, edx
  0148C1  c1 e0 04                 shl     eax, 4
  0148C4  01 d0                    add     eax, edx
  0148C6  c1 e0 02                 shl     eax, 2
  0148C9  8b 56 2c                 mov     edx, [esi+2Ch]
  0148CC  01 c2                    add     edx, eax
  0148CE  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0148D3  89 51 3c                 mov     [ecx+3Ch], edx
  0148D6  ba 01 00 00 00           mov     edx, 1
  0148DB  e8 00 b3 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0148E0  ba 80 02 04 00           mov     edx, (offset aBack+2); "back"
  0148E5  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  0148EA  e8 81 b9 00 00           call    strcmp_; cmp386
  0148EF  85 c0                    test    eax, eax
  0148F1  75 3b                    jnz     short loc_1492E
  0148F3  8d 94 24 a8 0f 00 00     lea     edx, [esp+0FCCh+var_24]
  0148FA  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0148FF  31 db                    xor     ebx, ebx
  014901  e8 4a b5 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  014906  8b 94 24 a8 0f 00 00     mov     edx, [esp+0FCCh+var_24]
  01490D  89 d0                    mov     eax, edx
  01490F  c1 e0 04                 shl     eax, 4
  014912  01 d0                    add     eax, edx
  014914  c1 e0 02                 shl     eax, 2
  014917  8b 56 2c                 mov     edx, [esi+2Ch]
  01491A  01 c2                    add     edx, eax
  01491C  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014921  89 51 40                 mov     [ecx+40h], edx
  014924  ba 01 00 00 00           mov     edx, 1
  014929  e8 b2 b2 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01492E  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014933  e8 78 b2 00 00           call    TOKEN_UnGet_; P:\LIBMACT\tokenlib.c
  014938  31 db                    xor     ebx, ebx
  01493A  31 d2                    xor     edx, edx
  01493C  0f bf 01                 movsx   eax, word ptr [ecx]
  01493F  39 c3                    cmp     ebx, eax
  014941  7c 06                    jl      short loc_14949
  014943  31 db                    xor     ebx, ebx
  014945  31 d2                    xor     edx, edx
  014947  eb 51                    jmp     short loc_1499A
  014949  8b 41 30                 mov     eax, [ecx+30h]
  01494C  d9 41 18                 fld     dword ptr [ecx+18h]
  01494F  8b 04 02                 mov     eax, [edx+eax]
  014952  83 c2 04                 add     edx, 4
  014955  43                       inc     ebx
  014956  d9 58 0c                 fstp    dword ptr [eax+0Ch]
  014959  83 c0 0c                 add     eax, 0Ch
  01495C  8b 71 1c                 mov     esi, [ecx+1Ch]
  01495F  89 70 04                 mov     [eax+4], esi
  014962  8b 71 20                 mov     esi, [ecx+20h]
  014965  89 70 08                 mov     [eax+8], esi
  014968  0f bf 01                 movsx   eax, word ptr [ecx]
  01496B  39 c3                    cmp     ebx, eax
  01496D  7c da                    jl      short loc_14949
  01496F  31 db                    xor     ebx, ebx
  014971  31 d2                    xor     edx, edx
  014973  eb 25                    jmp     short loc_1499A
  014975  d9 41 18                 fld     dword ptr [ecx+18h]
  014978  8b 41 34                 mov     eax, [ecx+34h]
  01497B  d9 e0                    fchs
  01497D  8b 04 03                 mov     eax, [ebx+eax]
  014980  83 c3 04                 add     ebx, 4
  014983  42                       inc     edx
  014984  d9 58 0c                 fstp    dword ptr [eax+0Ch]
  014987  83 c0 0c                 add     eax, 0Ch
  01498A  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  01498D  d9 e0                    fchs
  01498F  d9 58 04                 fstp    dword ptr [eax+4]
  014992  d9 41 20                 fld     dword ptr [ecx+20h]
  014995  d9 e0                    fchs
  014997  d9 58 08                 fstp    dword ptr [eax+8]
  01499A  8b 01                    mov     eax, [ecx]
  01499C  c1 f8 10                 sar     eax, 10h
  01499F  39 c2                    cmp     edx, eax
  0149A1  7c d2                    jl      short loc_14975
  0149A3  81 c4 b4 0f 00 00        add     esp, 0FB4h
  0149A9  5d                       pop     ebp
  0149AA  5f                       pop     edi
  0149AB  5e                       pop     esi
  0149AC  5a                       pop     edx
  0149AD  59                       pop     ecx
  0149AE  5b                       pop     ebx
  0149AF  c3                       retn

FreeBSPNode_:  ; 149B0
  0149B0  52                       push    edx
  0149B1  89 c2                    mov     edx, eax
  0149B3  66 83 38 00              cmp     word ptr [eax], 0
  0149B7  74 08                    jz      short loc_149C1
  0149B9  8b 40 30                 mov     eax, [eax+30h]
  0149BC  e8 db 75 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0149C1  66 83 7a 02 00           cmp     word ptr [edx+2], 0
  0149C6  74 08                    jz      short loc_149D0
  0149C8  8b 42 34                 mov     eax, [edx+34h]
  0149CB  e8 cc 75 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0149D0  5a                       pop     edx
  0149D1  c3                       retn
  0149D2  8b c0                    mov     eax, eax

LoadVertexComponents_:  ; 149D4
  0149D4  51                       push    ecx
  0149D5  56                       push    esi
  0149D6  57                       push    edi
  0149D7  89 c1                    mov     ecx, eax
  0149D9  89 d6                    mov     esi, edx
  0149DB  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0149E0  89 da                    mov     edx, ebx
  0149E2  e8 2d b4 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  0149E7  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  0149EC  89 f2                    mov     edx, esi
  0149EE  31 db                    xor     ebx, ebx
  0149F0  e8 5b b4 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  0149F5  8b 06                    mov     eax, [esi]
  0149F7  c1 e0 04                 shl     eax, 4
  0149FA  e8 55 75 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0149FF  89 01                    mov     [ecx], eax
  014A01  89 c3                    mov     ebx, eax
  014A03  8b 16                    mov     edx, [esi]
  014A05  31 c9                    xor     ecx, ecx
  014A07  85 d2                    test    edx, edx
  014A09  7e 27                    jle     short loc_14A32
  014A0B  ba 01 00 00 00           mov     edx, 1
  014A10  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014A15  e8 c6 b1 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014A1A  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014A1F  31 d2                    xor     edx, edx
  014A21  41                       inc     ecx
  014A22  e8 93 b6 00 00           call    strtod_; strtod
  014A27  d9 1b                    fstp    dword ptr [ebx]
  014A29  8b 3e                    mov     edi, [esi]
  014A2B  83 c3 10                 add     ebx, 10h
  014A2E  39 f9                    cmp     ecx, edi
  014A30  7c d9                    jl      short loc_14A0B
  014A32  5f                       pop     edi
  014A33  5e                       pop     esi
  014A34  59                       pop     ecx
  014A35  c3                       retn
  014A36  8b c0                    mov     eax, eax

LoadVertices_:  ; 14A38
  014A38  53                       push    ebx
  014A39  51                       push    ecx
  014A3A  52                       push    edx
  014A3B  56                       push    esi
  014A3C  57                       push    edi
  014A3D  55                       push    ebp
  014A3E  83 ec 04                 sub     esp, 4
  014A41  89 c6                    mov     esi, eax
  014A43  ba 88 02 04 00           mov     edx, offset aNumverts; "numverts"
  014A48  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014A4D  e8 c2 b3 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014A52  31 db                    xor     ebx, ebx
  014A54  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014A59  8d 56 04                 lea     edx, [esi+4]
  014A5C  e8 ef b3 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  014A61  8b 46 04                 mov     eax, [esi+4]
  014A64  89 04 24                 mov     [esp+1Ch+var_1C], eax
  014A67  c1 e0 05                 shl     eax, 5
  014A6A  8b 14 24                 mov     edx, [esp+1Ch+var_1C]
  014A6D  e8 e2 74 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  014A72  89 46 38                 mov     [esi+38h], eax
  014A75  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  014A7C  29 d0                    sub     eax, edx
  014A7E  c1 e0 02                 shl     eax, 2
  014A81  31 ff                    xor     edi, edi
  014A83  e8 cc 74 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  014A88  89 c3                    mov     ebx, eax
  014A8A  8b 4e 38                 mov     ecx, [esi+38h]
  014A8D  89 46 34                 mov     [esi+34h], eax
  014A90  85 d2                    test    edx, edx
  014A92  0f 8e 8d 00 00 00        jle     loc_14B25
  014A98  bd 30 48 0e 00           mov     ebp, offset _token; P:\LIBMACT\tokenlib.c
  014A9D  ba 01 00 00 00           mov     edx, 1
  014AA2  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014AA7  e8 34 b1 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014AAC  89 e8                    mov     eax, ebp
  014AAE  e8 5e b8 00 00           call    atoi_; atoi
  014AB3  89 c2                    mov     edx, eax
  014AB5  c1 e2 04                 shl     edx, 4
  014AB8  8b 46 20                 mov     eax, [esi+20h]
  014ABB  01 d0                    add     eax, edx
  014ABD  31 d2                    xor     edx, edx
  014ABF  89 03                    mov     [ebx], eax
  014AC1  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014AC6  e8 15 b1 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014ACB  89 e8                    mov     eax, ebp
  014ACD  e8 3f b8 00 00           call    atoi_; atoi
  014AD2  c1 e0 04                 shl     eax, 4
  014AD5  8b 56 24                 mov     edx, [esi+24h]
  014AD8  01 c2                    add     edx, eax
  014ADA  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014ADF  89 53 04                 mov     [ebx+4], edx
  014AE2  31 d2                    xor     edx, edx
  014AE4  e8 f7 b0 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014AE9  89 e8                    mov     eax, ebp
  014AEB  e8 21 b8 00 00           call    atoi_; atoi
  014AF0  89 c2                    mov     edx, eax
  014AF2  c1 e2 04                 shl     edx, 4
  014AF5  8b 46 28                 mov     eax, [esi+28h]
  014AF8  01 d0                    add     eax, edx
  014AFA  89 43 08                 mov     [ebx+8], eax
  014AFD  8b 03                    mov     eax, [ebx]
  014AFF  8b 10                    mov     edx, [eax]
  014B01  89 11                    mov     [ecx], edx
  014B03  8b 43 04                 mov     eax, [ebx+4]
  014B06  83 c3 0c                 add     ebx, 0Ch
  014B09  8b 10                    mov     edx, [eax]
  014B0B  89 51 04                 mov     [ecx+4], edx
  014B0E  8b 43 fc                 mov     eax, [ebx-4]
  014B11  83 c1 20                 add     ecx, 20h ; ' '
  014B14  47                       inc     edi
  014B15  d9 00                    fld     dword ptr [eax]
  014B17  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  014B1A  d9 59 e8                 fstp    dword ptr [ecx-18h]
  014B1D  39 c7                    cmp     edi, eax
  014B1F  0f 8c 78 ff ff ff        jl      loc_14A9D
  014B25  83 c4 04                 add     esp, 4
  014B28  5d                       pop     ebp
  014B29  5f                       pop     edi
  014B2A  5e                       pop     esi
  014B2B  5a                       pop     edx
  014B2C  59                       pop     ecx
  014B2D  5b                       pop     ebx
  014B2E  c3                       retn
  014B2F  90                       nop

FreeVertices_:  ; 14B30
  014B30  52                       push    edx
  014B31  89 c2                    mov     edx, eax
  014B33  8b 40 38                 mov     eax, [eax+38h]
  014B36  e8 61 74 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014B3B  8b 42 34                 mov     eax, [edx+34h]
  014B3E  e8 59 74 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014B43  5a                       pop     edx
  014B44  c3                       retn
  014B45  8d 40 00                 lea     eax, [eax+0]

LoadMap_:  ; 14B48
  014B48  51                       push    ecx
  014B49  56                       push    esi
  014B4A  57                       push    edi
  014B4B  55                       push    ebp
  014B4C  81 ec a4 01 00 00        sub     esp, 1A4h
  014B52  89 84 24 9c 01 00 00     mov     [esp+1B4h+var_18], eax
  014B59  89 d5                    mov     ebp, edx
  014B5B  89 9c 24 a0 01 00 00     mov     [esp+1B4h+var_14], ebx
  014B62  89 e7                    mov     edi, esp
  014B64  89 c6                    mov     esi, eax
  014B66  57                       push    edi
  014B67  8a 06                    mov     al, [esi]
  014B69  88 07                    mov     [edi], al
  014B6B  3c 00                    cmp     al, 0
  014B6D  74 10                    jz      short loc_14B7F
  014B6F  8a 46 01                 mov     al, [esi+1]
  014B72  83 c6 02                 add     esi, 2
  014B75  88 47 01                 mov     [edi+1], al
  014B78  83 c7 02                 add     edi, 2
  014B7B  3c 00                    cmp     al, 0
  014B7D  75 e8                    jnz     short loc_14B67
  014B7F  5f                       pop     edi
  014B80  be 94 02 04 00           mov     esi, (offset aIewBsp+3); ".bsp"
  014B85  89 e7                    mov     edi, esp
  014B87  57                       push    edi
  014B88  2b c9                    sub     ecx, ecx
  014B8A  49                       dec     ecx
  014B8B  b0 00                    mov     al, 0
  014B8D  f2 ae                    repne scasb
  014B8F  4f                       dec     edi
  014B90  8a 06                    mov     al, [esi]
  014B92  88 07                    mov     [edi], al
  014B94  3c 00                    cmp     al, 0
  014B96  74 10                    jz      short loc_14BA8
  014B98  8a 46 01                 mov     al, [esi+1]
  014B9B  83 c6 02                 add     esi, 2
  014B9E  88 47 01                 mov     [edi+1], al
  014BA1  83 c7 02                 add     edi, 2
  014BA4  3c 00                    cmp     al, 0
  014BA6  75 e8                    jnz     short loc_14B90
  014BA8  5f                       pop     edi
  014BA9  89 e0                    mov     eax, esp
  014BAB  e8 bc 8b 00 00           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  014BB0  85 c0                    test    eax, eax
  014BB2  75 17                    jnz     short loc_14BCB
  014BB4  89 e0                    mov     eax, esp
  014BB6  50                       push    eax
  014BB7  68 9c 02 04 00           push    (offset aGecouldNotFind+2); "Could not find: %s\n"
  014BBC  e8 ab 2d 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  014BC1  83 c4 08                 add     esp, 8
  014BC4  31 c0                    xor     eax, eax
  014BC6  e9 24 02 00 00           jmp     loc_14DEF
  014BCB  8d 9c 24 98 01 00 00     lea     ebx, [esp+1B4h+var_1C]
  014BD2  8b 84 24 9c 01 00 00     mov     eax, [esp+1B4h+var_18]
  014BD9  e8 c2 06 00 00           call    InitVolumeData_; D:\SOURCE\PREY\loader.c
  014BDE  83 bc 24 98 01 00 00 00  cmp     [esp+1B4h+var_1C], 0
  014BE6  75 0d                    jnz     short loc_14BF5
  014BE8  31 c0                    xor     eax, eax
  014BEA  81 c4 a4 01 00 00        add     esp, 1A4h
  014BF0  5d                       pop     ebp
  014BF1  5f                       pop     edi
  014BF2  5e                       pop     esi
  014BF3  59                       pop     ecx
  014BF4  c3                       retn
  014BF5  55                       push    ebp
  014BF6  68 b0 02 04 00           push    offset aWorldAddressP; " world address %p\n"
  014BFB  ba c4 02 04 00           mov     edx, (offset aMtexturelength+1); "texturelength"
  014C00  e8 67 2d 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  014C05  83 c4 08                 add     esp, 8
  014C08  89 e0                    mov     eax, esp
  014C0A  31 db                    xor     ebx, ebx
  014C0C  e8 7f b4 00 00           call    TOKEN_Load_; P:\LIBMACT\tokenlib.c
  014C11  a3 14 33 0d 00           mov     _thandle, eax; D:\SOURCE\PREY\loader.c
  014C16  e8 81 ac 00 00           call    TOKEN_Reset_; P:\LIBMACT\tokenlib.c
  014C1B  8b 84 24 a0 01 00 00     mov     eax, [esp+1B4h+var_14]
  014C22  89 1d 1c 33 0d 00        mov     _shademem, ebx; D:\SOURCE\PREY\loader.c
  014C28  e8 13 f2 ff ff           call    InitCamera_; D:\SOURCE\PREY\loader.c
  014C2D  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014C32  e8 dd b1 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014C37  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014C3C  31 d2                    xor     edx, edx
  014C3E  e8 9d af 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  014C43  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  014C48  31 d2                    xor     edx, edx
  014C4A  e8 6b b4 00 00           call    strtod_; strtod
  014C4F  d9 15 24 33 0d 00        fst     __texture_unit_length; D:\SOURCE\PREY\loader.c
  014C55  d8 0d 24 33 0d 00        fmul    __texture_unit_length; D:\SOURCE\PREY\loader.c
  014C5B  d9 e8                    fld1
  014C5D  de f1                    fdivrp  st(1), st
  014C5F  8d 55 14                 lea     edx, [ebp+14h]
  014C62  bb d4 02 04 00           mov     ebx, offset aXcomponents; "xcomponents"
  014C67  8d 45 20                 lea     eax, [ebp+20h]
  014C6A  d9 1d 2c 33 0d 00        fstp    __texture_scale; D:\SOURCE\PREY\loader.c
  014C70  e8 5f fd ff ff           call    LoadVertexComponents_; D:\SOURCE\PREY\loader.c
  014C75  8d 55 18                 lea     edx, [ebp+18h]
  014C78  bb e0 02 04 00           mov     ebx, offset aYcomponents; "ycomponents"
  014C7D  8d 45 24                 lea     eax, [ebp+24h]
  014C80  b9 00 00 80 3f           mov     ecx, 3F800000h
  014C85  e8 4a fd ff ff           call    LoadVertexComponents_; D:\SOURCE\PREY\loader.c
  014C8A  8d 55 1c                 lea     edx, [ebp+1Ch]
  014C8D  bb ec 02 04 00           mov     ebx, offset aZcomponents; "zcomponents"
  014C92  8d 45 28                 lea     eax, [ebp+28h]
  014C95  31 f6                    xor     esi, esi
  014C97  e8 38 fd ff ff           call    LoadVertexComponents_; D:\SOURCE\PREY\loader.c
  014C9C  89 e8                    mov     eax, ebp
  014C9E  8d 94 24 00 01 00 00     lea     edx, [esp+1B4h+var_B4]
  014CA5  e8 8e fd ff ff           call    LoadVertices_; D:\SOURCE\PREY\loader.c
  014CAA  89 8c 24 0c 01 00 00     mov     [esp+1B4h+var_A8], ecx
  014CB1  89 b4 24 10 01 00 00     mov     [esp+1B4h+var_A4], esi
  014CB8  89 b4 24 14 01 00 00     mov     [esp+1B4h+var_A0], esi
  014CBF  89 b4 24 18 01 00 00     mov     [esp+1B4h+var_9C], esi
  014CC6  89 8c 24 1c 01 00 00     mov     [esp+1B4h+var_98], ecx
  014CCD  89 b4 24 20 01 00 00     mov     [esp+1B4h+var_94], esi
  014CD4  89 b4 24 24 01 00 00     mov     [esp+1B4h+var_90], esi
  014CDB  89 b4 24 28 01 00 00     mov     [esp+1B4h+var_8C], esi
  014CE2  89 8c 24 2c 01 00 00     mov     [esp+1B4h+var_88], ecx
  014CE9  89 b4 24 68 01 00 00     mov     [esp+1B4h+var_4C], esi
  014CF0  89 b4 24 64 01 00 00     mov     [esp+1B4h+var_50], esi
  014CF7  89 e8                    mov     eax, ebp
  014CF9  89 b4 24 60 01 00 00     mov     [esp+1B4h+var_54], esi
  014D00  e8 e3 c4 ff ff           call    TransformVertices_; D:\SOURCE\PREY\engine.c
  014D05  ba f8 02 04 00           mov     edx, offset aNumpolys; "numpolys"
  014D0A  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014D0F  31 db                    xor     ebx, ebx
  014D11  e8 fe b0 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014D16  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014D1B  89 ea                    mov     edx, ebp
  014D1D  e8 2e b1 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  014D22  8b 45 00                 mov     eax, [ebp+0]
  014D25  8d 14 85 00 00 00 00     lea     edx, ds:0[eax*4]
  014D2C  29 c2                    sub     edx, eax
  014D2E  c1 e2 02                 shl     edx, 2
  014D31  29 c2                    sub     edx, eax
  014D33  89 d0                    mov     eax, edx
  014D35  c1 e0 04                 shl     eax, 4
  014D38  e8 17 72 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  014D3D  89 45 30                 mov     [ebp+30h], eax
  014D40  89 ea                    mov     edx, ebp
  014D42  8b 84 24 98 01 00 00     mov     eax, [esp+1B4h+var_1C]
  014D49  e8 72 08 00 00           call    InitPolygonShademaps_; D:\SOURCE\PREY\loader.c
  014D4E  ba 04 03 04 00           mov     edx, (offset aIznumnodes+2); "numnodes"
  014D53  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014D58  31 db                    xor     ebx, ebx
  014D5A  e8 b5 b0 00 00           call    TOKEN_GetSpecific_; P:\LIBMACT\tokenlib.c
  014D5F  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014D64  8d 55 08                 lea     edx, [ebp+8]
  014D67  e8 e4 b0 00 00           call    TOKEN_GetInteger_; P:\LIBMACT\tokenlib.c
  014D6C  8b 45 08                 mov     eax, [ebp+8]
  014D6F  89 c2                    mov     edx, eax
  014D71  c1 e2 04                 shl     edx, 4
  014D74  01 d0                    add     eax, edx
  014D76  c1 e0 02                 shl     eax, 2
  014D79  e8 d6 71 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  014D7E  8b 4d 08                 mov     ecx, [ebp+8]
  014D81  51                       push    ecx
  014D82  68 10 03 04 00           push    (offset aZreadingBspTre+1); "Reading BSP tree, %ld nodes\n"
  014D87  31 d2                    xor     edx, edx
  014D89  89 45 2c                 mov     [ebp+2Ch], eax
  014D8C  e8 db 2b 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  014D91  8b 75 08                 mov     esi, [ebp+8]
  014D94  83 c4 08                 add     esp, 8
  014D97  85 f6                    test    esi, esi
  014D99  7e 0d                    jle     short loc_14DA8
  014D9B  89 e8                    mov     eax, ebp
  014D9D  e8 fe f7 ff ff           call    ReadBSPNode_; D:\SOURCE\PREY\loader.c
  014DA2  42                       inc     edx
  014DA3  3b 55 08                 cmp     edx, [ebp+8]
  014DA6  7c f3                    jl      short loc_14D9B
  014DA8  8b 84 24 a0 01 00 00     mov     eax, [esp+1B4h+var_14]
  014DAF  e8 b0 e1 ff ff           call    SetMipdists_; D:\SOURCE\PREY\clip.c
  014DB4  83 ec 08                 sub     esp, 8
  014DB7  d9 05 1c 33 0d 00        fld     _shademem; D:\SOURCE\PREY\loader.c
  014DBD  dd 1c 24                 fstp    [esp+1BCh+var_1BC]
  014DC0  68 30 03 04 00           push    (offset aAckShadememF+3); "\n shademem %f"
  014DC5  8b 2d a8 24 0d 00        mov     ebp, _outp; D:\SOURCE\PREY\engine.c
  014DCB  55                       push    ebp
  014DCC  e8 97 b5 00 00           call    fprintf_; fprintf
  014DD1  83 c4 10                 add     esp, 10h
  014DD4  8b 84 24 98 01 00 00     mov     eax, [esp+1B4h+var_1C]
  014DDB  e8 08 8f 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  014DE0  a1 14 33 0d 00           mov     eax, _thandle; D:\SOURCE\PREY\loader.c
  014DE5  e8 d6 b1 00 00           call    TOKEN_Free_; P:\LIBMACT\tokenlib.c
  014DEA  b8 01 00 00 00           mov     eax, 1
  014DEF  81 c4 a4 01 00 00        add     esp, 1A4h
  014DF5  5d                       pop     ebp
  014DF6  5f                       pop     edi
  014DF7  5e                       pop     esi
  014DF8  59                       pop     ecx
  014DF9  c3                       retn
  014DFA  8b c0                    mov     eax, eax

InsureDataIntegrity_:  ; 14DFC
  014DFC  53                       push    ebx
  014DFD  51                       push    ecx
  014DFE  52                       push    edx
  014DFF  56                       push    esi
  014E00  57                       push    edi
  014E01  55                       push    ebp
  014E02  89 e5                    mov     ebp, esp
  014E04  83 ec 2c                 sub     esp, 2Ch
  014E07  83 e4 f8                 and     esp, 0FFFFFFF8h
  014E0A  89 44 24 10              mov     [esp+2Ch+var_1C], eax
  014E0E  ba 40 03 04 00           mov     edx, offset aWt; "wt"
  014E13  b8 44 03 04 00           mov     eax, (offset aVenguvDat+1); "enguv.dat"
  014E18  e8 11 6c 00 00           call    fopen_; fopen
  014E1D  89 44 24 14              mov     [esp+2Ch+var_18], eax
  014E21  8b 44 24 10              mov     eax, [esp+2Ch+var_1C]
  014E25  31 d2                    xor     edx, edx
  014E27  8b 58 08                 mov     ebx, [eax+8]
  014E2A  89 54 24 08              mov     [esp+2Ch+var_24], edx
  014E2E  85 db                    test    ebx, ebx
  014E30  0f 8e b7 00 00 00        jle     loc_14EED
  014E36  89 54 24 04              mov     [esp+2Ch+var_28], edx
  014E3A  8b 54 24 10              mov     edx, [esp+2Ch+var_1C]
  014E3E  8b 4c 24 04              mov     ecx, [esp+2Ch+var_28]
  014E42  31 f6                    xor     esi, esi
  014E44  31 ff                    xor     edi, edi
  014E46  8b 52 2c                 mov     edx, [edx+2Ch]
  014E49  89 74 24 18              mov     [esp+2Ch+var_14], esi
  014E4D  01 ca                    add     edx, ecx
  014E4F  eb 6e                    jmp     short loc_14EBF
  014E51  8b 42 30                 mov     eax, [edx+30h]
  014E54  8b 34 07                 mov     esi, [edi+eax]
  014E57  8b 4e 04                 mov     ecx, [esi+4]
  014E5A  31 db                    xor     ebx, ebx
  014E5C  85 c9                    test    ecx, ecx
  014E5E  7e 53                    jle     short loc_14EB3
  014E60  31 c9                    xor     ecx, ecx
  014E62  8b 46 08                 mov     eax, [esi+8]
  014E65  8b 04 01                 mov     eax, [ecx+eax]
  014E68  d9 42 1c                 fld     dword ptr [edx+1Ch]
  014E6B  d8 48 04                 fmul    dword ptr [eax+4]
  014E6E  d9 42 18                 fld     dword ptr [edx+18h]
  014E71  d8 08                    fmul    dword ptr [eax]
  014E73  de c1                    faddp   st(1), st
  014E75  d9 42 20                 fld     dword ptr [edx+20h]
  014E78  d8 48 08                 fmul    dword ptr [eax+8]
  014E7B  de c1                    faddp   st(1), st
  014E7D  d8 42 24                 fadd    dword ptr [edx+24h]
  014E80  dd 54 24 1c              fst     [esp+2Ch+var_10]
  014E84  d9 e1                    fabs
  014E86  dc 1d 73 03 04 00        fcomp   dbl_40373
  014E8C  df e0                    fnstsw  ax
  014E8E  9e                       sahf
  014E8F  76 17                    jbe     short loc_14EA8
  014E91  8b 44 24 20              mov     eax, dword ptr [esp+2Ch+var_10+4]
  014E95  50                       push    eax
  014E96  8b 44 24 20              mov     eax, dword ptr [esp+30h+var_10]
  014E9A  50                       push    eax
  014E9B  68 50 03 04 00           push    (offset aSpDistF+2); "\ndist = %f!"
  014EA0  e8 ca 80 00 00           call    printf_; printf
  014EA5  83 c4 0c                 add     esp, 0Ch
  014EA8  43                       inc     ebx
  014EA9  8b 46 04                 mov     eax, [esi+4]
  014EAC  83 c1 04                 add     ecx, 4
  014EAF  39 c3                    cmp     ebx, eax
  014EB1  7c af                    jl      short loc_14E62
  014EB3  8b 5c 24 18              mov     ebx, [esp+2Ch+var_14]
  014EB7  43                       inc     ebx
  014EB8  83 c7 04                 add     edi, 4
  014EBB  89 5c 24 18              mov     [esp+2Ch+var_14], ebx
  014EBF  8b 5c 24 18              mov     ebx, [esp+2Ch+var_14]
  014EC3  0f bf 02                 movsx   eax, word ptr [edx]
  014EC6  39 d8                    cmp     eax, ebx
  014EC8  7f 87                    jg      short loc_14E51
  014ECA  8b 4c 24 04              mov     ecx, [esp+2Ch+var_28]
  014ECE  8b 74 24 08              mov     esi, [esp+2Ch+var_24]
  014ED2  8b 54 24 10              mov     edx, [esp+2Ch+var_1C]
  014ED6  83 c1 44                 add     ecx, 44h ; 'D'
  014ED9  46                       inc     esi
  014EDA  8b 7a 08                 mov     edi, [edx+8]
  014EDD  89 4c 24 04              mov     [esp+2Ch+var_28], ecx
  014EE1  89 74 24 08              mov     [esp+2Ch+var_24], esi
  014EE5  39 fe                    cmp     esi, edi
  014EE7  0f 8c 4d ff ff ff        jl      loc_14E3A
  014EED  31 c0                    xor     eax, eax
  014EEF  89 44 24 0c              mov     [esp+2Ch+var_20], eax
  014EF3  8b 44 24 10              mov     eax, [esp+2Ch+var_1C]
  014EF7  83 38 00                 cmp     dword ptr [eax], 0
  014EFA  0f 8e a5 00 00 00        jle     loc_14FA5
  014F00  31 c9                    xor     ecx, ecx
  014F02  89 0c 24                 mov     [esp+2Ch+var_2C], ecx
  014F05  8b 7c 24 0c              mov     edi, [esp+2Ch+var_20]
  014F09  57                       push    edi
  014F0A  8b 4c 24 14              mov     ecx, [esp+30h+var_1C]
  014F0E  8b 74 24 04              mov     esi, [esp+30h+var_2C]
  014F12  68 5c 03 04 00           push    offset aPolyLd; "\n\npoly %ld\n"
  014F17  8b 44 24 1c              mov     eax, [esp+34h+var_18]
  014F1B  8b 49 30                 mov     ecx, [ecx+30h]
  014F1E  50                       push    eax
  014F1F  01 f1                    add     ecx, esi
  014F21  31 ff                    xor     edi, edi
  014F23  e8 40 b4 00 00           call    fprintf_; fprintf
  014F28  8b 51 04                 mov     edx, [ecx+4]
  014F2B  83 c4 0c                 add     esp, 0Ch
  014F2E  85 d2                    test    edx, edx
  014F30  7e 50                    jle     short loc_14F82
  014F32  31 f6                    xor     esi, esi
  014F34  8b 41 08                 mov     eax, [ecx+8]
  014F37  8b 04 06                 mov     eax, [esi+eax]
  014F3A  ff 70 08                 push    dword ptr [eax+8]; float
  014F3D  8d 5c 24 2c              lea     ebx, [esp+30h+var_4]
  014F41  ff 70 04                 push    dword ptr [eax+4]; float
  014F44  8d 54 24 2c              lea     edx, [esp+34h+var_8]
  014F48  ff 30                    push    dword ptr [eax]; float
  014F4A  89 c8                    mov     eax, ecx
  014F4C  e8 b3 1e 00 00           call    UVatXYZ_; D:\SOURCE\PREY\texture.c
  014F51  d9 44 24 28              fld     [esp+2Ch+var_4]
  014F55  83 ec 08                 sub     esp, 8
  014F58  dd 1c 24                 fstp    [esp+34h+var_34]
  014F5B  d9 44 24 2c              fld     [esp+34h+var_8]
  014F5F  83 ec 08                 sub     esp, 8
  014F62  dd 1c 24                 fstp    [esp+3Ch+var_3C]
  014F65  68 68 03 04 00           push    offset aUFVF; "\nu %f v %f"
  014F6A  8b 5c 24 28              mov     ebx, [esp+40h+var_18]
  014F6E  53                       push    ebx
  014F6F  83 c6 04                 add     esi, 4
  014F72  47                       inc     edi
  014F73  e8 f0 b3 00 00           call    fprintf_; fprintf
  014F78  8b 41 04                 mov     eax, [ecx+4]
  014F7B  83 c4 18                 add     esp, 18h
  014F7E  39 c7                    cmp     edi, eax
  014F80  7c b2                    jl      short loc_14F34
  014F82  8b 3c 24                 mov     edi, [esp+2Ch+var_2C]
  014F85  8b 44 24 0c              mov     eax, [esp+2Ch+var_20]
  014F89  8b 54 24 10              mov     edx, [esp+2Ch+var_1C]
  014F8D  81 c7 b0 00 00 00        add     edi, 0B0h
  014F93  40                       inc     eax
  014F94  8b 1a                    mov     ebx, [edx]
  014F96  89 3c 24                 mov     [esp+2Ch+var_2C], edi
  014F99  89 44 24 0c              mov     [esp+2Ch+var_20], eax
  014F9D  39 d8                    cmp     eax, ebx
  014F9F  0f 8c 60 ff ff ff        jl      loc_14F05
  014FA5  8b 44 24 14              mov     eax, [esp+2Ch+var_18]
  014FA9  e8 16 6b 00 00           call    fclose_; fclose
  014FAE  31 c0                    xor     eax, eax; int
  014FB0  e8 d5 b3 00 00           call    exit_; exit
  014FB5  89 ec                    mov     esp, ebp
  014FB7  5d                       pop     ebp
  014FB8  5f                       pop     edi
  014FB9  5e                       pop     esi
  014FBA  5a                       pop     edx
  014FBB  59                       pop     ecx
  014FBC  5b                       pop     ebx
  014FBD  c3                       retn
  014FBE  8b c0                    mov     eax, eax

FreeWorld_:  ; 14FC0
  014FC0  53                       push    ebx
  014FC1  51                       push    ecx
  014FC2  52                       push    edx
  014FC3  56                       push    esi
  014FC4  57                       push    edi
  014FC5  55                       push    ebp
  014FC6  89 c2                    mov     edx, eax
  014FC8  e8 73 05 00 00           call    FreeVolumeData_; D:\SOURCE\PREY\loader.c
  014FCD  8b 42 20                 mov     eax, [edx+20h]
  014FD0  e8 c7 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014FD5  8b 42 24                 mov     eax, [edx+24h]
  014FD8  e8 bf 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014FDD  8b 42 28                 mov     eax, [edx+28h]
  014FE0  e8 b7 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014FE5  8b 42 38                 mov     eax, [edx+38h]
  014FE8  e8 af 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014FED  8b 42 34                 mov     eax, [edx+34h]
  014FF0  e8 a7 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  014FF5  8b 1a                    mov     ebx, [edx]
  014FF7  31 c9                    xor     ecx, ecx
  014FF9  85 db                    test    ebx, ebx
  014FFB  7e 1b                    jle     short loc_15018
  014FFD  31 f6                    xor     esi, esi
  014FFF  8b 42 30                 mov     eax, [edx+30h]
  015002  8b 44 06 08              mov     eax, [esi+eax+8]
  015006  41                       inc     ecx
  015007  e8 90 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01500C  8b 3a                    mov     edi, [edx]
  01500E  81 c6 b0 00 00 00        add     esi, 0B0h
  015014  39 f9                    cmp     ecx, edi
  015016  7c e7                    jl      short loc_14FFF
  015018  89 d1                    mov     ecx, edx
  01501A  8b 2a                    mov     ebp, [edx]
  01501C  31 f6                    xor     esi, esi
  01501E  85 ed                    test    ebp, ebp
  015020  7e 27                    jle     short loc_15049
  015022  31 db                    xor     ebx, ebx
  015024  8b 41 30                 mov     eax, [ecx+30h]
  015027  8b 44 03 78              mov     eax, [ebx+eax+78h]
  01502B  e8 6c 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015030  8b 41 30                 mov     eax, [ecx+30h]
  015033  8b 44 03 7c              mov     eax, [ebx+eax+7Ch]
  015037  46                       inc     esi
  015038  e8 5f 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01503D  8b 01                    mov     eax, [ecx]
  01503F  81 c3 b0 00 00 00        add     ebx, 0B0h
  015045  39 c6                    cmp     esi, eax
  015047  7c db                    jl      short loc_15024
  015049  8b 42 30                 mov     eax, [edx+30h]
  01504C  e8 4b 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015051  8b 5a 08                 mov     ebx, [edx+8]
  015054  31 c9                    xor     ecx, ecx
  015056  85 db                    test    ebx, ebx
  015058  7e 33                    jle     short loc_1508D
  01505A  31 f6                    xor     esi, esi
  01505C  8b 5a 2c                 mov     ebx, [edx+2Ch]
  01505F  01 f3                    add     ebx, esi
  015061  66 8b 03                 mov     ax, [ebx]
  015064  89 df                    mov     edi, ebx
  015066  66 85 c0                 test    ax, ax
  015069  74 08                    jz      short loc_15073
  01506B  8b 43 30                 mov     eax, [ebx+30h]
  01506E  e8 29 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015073  66 83 7f 02 00           cmp     word ptr [edi+2], 0
  015078  74 08                    jz      short loc_15082
  01507A  8b 47 34                 mov     eax, [edi+34h]
  01507D  e8 1a 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015082  41                       inc     ecx
  015083  8b 7a 08                 mov     edi, [edx+8]
  015086  83 c6 44                 add     esi, 44h ; 'D'
  015089  39 f9                    cmp     ecx, edi
  01508B  7c cf                    jl      short loc_1505C
  01508D  8b 42 2c                 mov     eax, [edx+2Ch]
  015090  e8 07 6f 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015095  5d                       pop     ebp
  015096  5f                       pop     edi
  015097  5e                       pop     esi
  015098  5a                       pop     edx
  015099  59                       pop     ecx
  01509A  5b                       pop     ebx
  01509B  c3                       retn

InitCellPolyhedron_:  ; 1509C
  01509C  53                       push    ebx
  01509D  51                       push    ecx
  01509E  56                       push    esi
  01509F  57                       push    edi
  0150A0  55                       push    ebp
  0150A1  83 ec 28                 sub     esp, 28h
  0150A4  89 44 24 24              mov     [esp+3Ch+var_18], eax
  0150A8  89 d5                    mov     ebp, edx
  0150AA  bb 20 00 00 00           mov     ebx, 20h ; ' '
  0150AF  31 d2                    xor     edx, edx
  0150B1  e8 5a 6b 00 00           call    memset_; set386
  0150B6  8b 54 24 24              mov     edx, [esp+3Ch+var_18]
  0150BA  bb 04 00 00 00           mov     ebx, 4
  0150BF  8b 45 00                 mov     eax, [ebp+0]
  0150C2  83 c2 08                 add     edx, 8
  0150C5  e8 be 86 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0150CA  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  0150CE  8b 50 08                 mov     edx, [eax+8]
  0150D1  85 d2                    test    edx, edx
  0150D3  74 6b                    jz      short loc_15140
  0150D5  89 d0                    mov     eax, edx
  0150D7  31 f6                    xor     esi, esi
  0150D9  c1 e0 05                 shl     eax, 5
  0150DC  8b 54 24 24              mov     edx, [esp+3Ch+var_18]
  0150E0  e8 6f 6e 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0150E5  89 c1                    mov     ecx, eax
  0150E7  8b 5a 08                 mov     ebx, [edx+8]
  0150EA  89 42 10                 mov     [edx+10h], eax
  0150ED  85 db                    test    ebx, ebx
  0150EF  7e 4f                    jle     short loc_15140
  0150F1  bf 08 00 00 00           mov     edi, 8
  0150F6  8d 54 24 10              lea     edx, [esp+3Ch+var_2C]
  0150FA  89 fb                    mov     ebx, edi
  0150FC  8b 45 00                 mov     eax, [ebp+0]
  0150FF  e8 84 86 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015104  8d 54 24 08              lea     edx, [esp+3Ch+var_34]
  015108  89 fb                    mov     ebx, edi
  01510A  8b 45 00                 mov     eax, [ebp+0]
  01510D  e8 76 86 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015112  89 e2                    mov     edx, esp
  015114  89 fb                    mov     ebx, edi
  015116  8b 45 00                 mov     eax, [ebp+0]
  015119  46                       inc     esi
  01511A  e8 69 86 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01511F  dd 44 24 10              fld     [esp+3Ch+var_2C]
  015123  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  015127  d9 19                    fstp    dword ptr [ecx]
  015129  dd 44 24 08              fld     [esp+3Ch+var_34]
  01512D  d9 59 04                 fstp    dword ptr [ecx+4]
  015130  dd 04 24                 fld     [esp+3Ch+var_3C]
  015133  d9 59 08                 fstp    dword ptr [ecx+8]
  015136  8b 50 08                 mov     edx, [eax+8]
  015139  83 c1 20                 add     ecx, 20h ; ' '
  01513C  39 d6                    cmp     esi, edx
  01513E  7c b6                    jl      short loc_150F6
  015140  8b 54 24 24              mov     edx, [esp+3Ch+var_18]
  015144  bb 04 00 00 00           mov     ebx, 4
  015149  8b 45 00                 mov     eax, [ebp+0]
  01514C  83 c2 0c                 add     edx, 0Ch
  01514F  e8 34 86 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015154  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  015158  8b 58 0c                 mov     ebx, [eax+0Ch]
  01515B  85 db                    test    ebx, ebx
  01515D  0f 84 e7 00 00 00        jz      loc_1524A
  015163  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  01516A  29 d8                    sub     eax, ebx
  01516C  c1 e0 02                 shl     eax, 2
  01516F  29 d8                    sub     eax, ebx
  015171  c1 e0 04                 shl     eax, 4
  015174  8b 54 24 24              mov     edx, [esp+3Ch+var_18]
  015178  e8 d7 6d 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01517D  89 42 14                 mov     [edx+14h], eax
  015180  8b 52 0c                 mov     edx, [edx+0Ch]
  015183  8d 1c 95 00 00 00 00     lea     ebx, ds:0[edx*4]
  01518A  29 d3                    sub     ebx, edx
  01518C  c1 e3 02                 shl     ebx, 2
  01518F  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  015193  29 d3                    sub     ebx, edx
  015195  8b 40 14                 mov     eax, [eax+14h]
  015198  c1 e3 04                 shl     ebx, 4
  01519B  31 d2                    xor     edx, edx
  01519D  31 c9                    xor     ecx, ecx
  01519F  e8 6c 6a 00 00           call    memset_; set386
  0151A4  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  0151A8  8b 7c 24 24              mov     edi, [esp+3Ch+var_18]
  0151AC  89 4c 24 20              mov     [esp+3Ch+var_1C], ecx
  0151B0  8b 70 0c                 mov     esi, [eax+0Ch]
  0151B3  8b 7f 14                 mov     edi, [edi+14h]
  0151B6  85 f6                    test    esi, esi
  0151B8  0f 8e 8c 00 00 00        jle     loc_1524A
  0151BE  8d 47 04                 lea     eax, [edi+4]
  0151C1  89 44 24 1c              mov     [esp+3Ch+var_20], eax
  0151C5  bb 04 00 00 00           mov     ebx, 4
  0151CA  8b 54 24 1c              mov     edx, [esp+3Ch+var_20]
  0151CE  8b 45 00                 mov     eax, [ebp+0]
  0151D1  e8 b2 85 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0151D6  8b 47 04                 mov     eax, [edi+4]
  0151D9  c1 e0 02                 shl     eax, 2
  0151DC  e8 73 6d 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0151E1  89 47 08                 mov     [edi+8], eax
  0151E4  89 c6                    mov     esi, eax
  0151E6  8b 47 04                 mov     eax, [edi+4]
  0151E9  31 c9                    xor     ecx, ecx
  0151EB  85 c0                    test    eax, eax
  0151ED  7e 2e                    jle     short loc_1521D
  0151EF  bb 04 00 00 00           mov     ebx, 4
  0151F4  8d 54 24 18              lea     edx, [esp+3Ch+var_24]
  0151F8  8b 45 00                 mov     eax, [ebp+0]
  0151FB  e8 88 85 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015200  8b 54 24 18              mov     edx, [esp+3Ch+var_24]
  015204  8b 44 24 24              mov     eax, [esp+3Ch+var_18]
  015208  c1 e2 05                 shl     edx, 5
  01520B  8b 40 10                 mov     eax, [eax+10h]
  01520E  01 d0                    add     eax, edx
  015210  89 06                    mov     [esi], eax
  015212  41                       inc     ecx
  015213  8b 57 04                 mov     edx, [edi+4]
  015216  83 c6 04                 add     esi, 4
  015219  39 d1                    cmp     ecx, edx
  01521B  7c d2                    jl      short loc_151EF
  01521D  8b 44 24 1c              mov     eax, [esp+3Ch+var_20]
  015221  8b 54 24 20              mov     edx, [esp+3Ch+var_1C]
  015225  05 b0 00 00 00           add     eax, 0B0h
  01522A  42                       inc     edx
  01522B  89 44 24 1c              mov     [esp+3Ch+var_20], eax
  01522F  89 54 24 20              mov     [esp+3Ch+var_1C], edx
  015233  89 d0                    mov     eax, edx
  015235  8b 54 24 24              mov     edx, [esp+3Ch+var_18]
  015239  8b 5a 0c                 mov     ebx, [edx+0Ch]
  01523C  81 c7 b0 00 00 00        add     edi, 0B0h
  015242  39 d8                    cmp     eax, ebx
  015244  0f 8c 7b ff ff ff        jl      loc_151C5
  01524A  83 c4 28                 add     esp, 28h
  01524D  5d                       pop     ebp
  01524E  5f                       pop     edi
  01524F  5e                       pop     esi
  015250  59                       pop     ecx
  015251  5b                       pop     ebx
  015252  c3                       retn
  015253  90                       nop

FreeCellPolyhedron_:  ; 15254
  015254  53                       push    ebx
  015255  51                       push    ecx
  015256  52                       push    edx
  015257  56                       push    esi
  015258  57                       push    edi
  015259  89 c1                    mov     ecx, eax
  01525B  83 78 08 00              cmp     dword ptr [eax+8], 0
  01525F  74 08                    jz      short loc_15269
  015261  8b 40 10                 mov     eax, [eax+10h]
  015264  e8 33 6d 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015269  8b 71 0c                 mov     esi, [ecx+0Ch]
  01526C  8b 51 14                 mov     edx, [ecx+14h]
  01526F  31 db                    xor     ebx, ebx
  015271  85 f6                    test    esi, esi
  015273  7e 16                    jle     short loc_1528B
  015275  8b 42 08                 mov     eax, [edx+8]
  015278  e8 1f 6d 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01527D  43                       inc     ebx
  01527E  8b 79 0c                 mov     edi, [ecx+0Ch]
  015281  81 c2 b0 00 00 00        add     edx, 0B0h
  015287  39 fb                    cmp     ebx, edi
  015289  7c ea                    jl      short loc_15275
  01528B  83 79 0c 00              cmp     dword ptr [ecx+0Ch], 0
  01528F  74 08                    jz      short loc_15299
  015291  8b 41 14                 mov     eax, [ecx+14h]
  015294  e8 03 6d 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015299  5f                       pop     edi
  01529A  5e                       pop     esi
  01529B  5a                       pop     edx
  01529C  59                       pop     ecx
  01529D  5b                       pop     ebx
  01529E  c3                       retn
  01529F  90                       nop

InitVolumeData_:  ; 152A0
  0152A0  51                       push    ecx
  0152A1  56                       push    esi
  0152A2  57                       push    edi
  0152A3  55                       push    ebp
  0152A4  81 ec 18 01 00 00        sub     esp, 118h
  0152AA  89 94 24 08 01 00 00     mov     [esp+128h+var_20], edx
  0152B1  89 dd                    mov     ebp, ebx
  0152B3  89 e7                    mov     edi, esp
  0152B5  89 c6                    mov     esi, eax
  0152B7  57                       push    edi
  0152B8  8a 06                    mov     al, [esi]
  0152BA  88 07                    mov     [edi], al
  0152BC  3c 00                    cmp     al, 0
  0152BE  74 10                    jz      short loc_152D0
  0152C0  8a 46 01                 mov     al, [esi+1]
  0152C3  83 c6 02                 add     esi, 2
  0152C6  88 47 01                 mov     [edi+1], al
  0152C9  83 c7 02                 add     edi, 2
  0152CC  3c 00                    cmp     al, 0
  0152CE  75 e8                    jnz     short loc_152B8
  0152D0  5f                       pop     edi
  0152D1  be 7c 03 04 00           mov     esi, (offset aMBin+1); ".bin"
  0152D6  89 e7                    mov     edi, esp
  0152D8  57                       push    edi
  0152D9  2b c9                    sub     ecx, ecx
  0152DB  49                       dec     ecx
  0152DC  b0 00                    mov     al, 0
  0152DE  f2 ae                    repne scasb
  0152E0  4f                       dec     edi
  0152E1  8a 06                    mov     al, [esi]
  0152E3  88 07                    mov     [edi], al
  0152E5  3c 00                    cmp     al, 0
  0152E7  74 10                    jz      short loc_152F9
  0152E9  8a 46 01                 mov     al, [esi+1]
  0152EC  83 c6 02                 add     esi, 2
  0152EF  88 47 01                 mov     [edi+1], al
  0152F2  83 c7 02                 add     edi, 2
  0152F5  3c 00                    cmp     al, 0
  0152F7  75 e8                    jnz     short loc_152E1
  0152F9  5f                       pop     edi
  0152FA  89 e0                    mov     eax, esp
  0152FC  e8 6b 84 00 00           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  015301  85 c0                    test    eax, eax
  015303  75 1b                    jnz     short loc_15320
  015305  89 e0                    mov     eax, esp
  015307  50                       push    eax
  015308  68 9c 02 04 00           push    (offset aGecouldNotFind+2); "Could not find: %s\n"
  01530D  e8 5a 26 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  015312  83 c4 08                 add     esp, 8
  015315  c7 03 00 00 00 00        mov     dword ptr [ebx], 0
  01531B  e9 15 02 00 00           jmp     loc_15535
  015320  89 e0                    mov     eax, esp
  015322  31 d2                    xor     edx, edx
  015324  e8 97 83 00 00           call    SafeOpenRead_; P:\LIBMACT\file_lib.c
  015329  8b 94 24 08 01 00 00     mov     edx, [esp+128h+var_20]
  015330  89 03                    mov     [ebx], eax
  015332  bb 04 00 00 00           mov     ebx, 4
  015337  83 c2 0c                 add     edx, 0Ch
  01533A  e8 49 84 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01533F  8b 94 24 08 01 00 00     mov     edx, [esp+128h+var_20]
  015346  bb 04 00 00 00           mov     ebx, 4
  01534B  8b 45 00                 mov     eax, [ebp+0]
  01534E  83 c2 10                 add     edx, 10h
  015351  e8 32 84 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015356  8b 94 24 08 01 00 00     mov     edx, [esp+128h+var_20]
  01535D  bb 04 00 00 00           mov     ebx, 4
  015362  8b 45 00                 mov     eax, [ebp+0]
  015365  83 c2 08                 add     edx, 8
  015368  e8 1b 84 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01536D  8b 84 24 08 01 00 00     mov     eax, [esp+128h+var_20]
  015374  8b 40 0c                 mov     eax, [eax+0Ch]
  015377  89 84 24 10 01 00 00     mov     [esp+128h+var_18], eax
  01537E  8b 84 24 08 01 00 00     mov     eax, [esp+128h+var_20]
  015385  8b 40 10                 mov     eax, [eax+10h]
  015388  89 84 24 0c 01 00 00     mov     [esp+128h+var_1C], eax
  01538F  8b 84 24 08 01 00 00     mov     eax, [esp+128h+var_20]
  015396  8b 40 08                 mov     eax, [eax+8]
  015399  89 84 24 04 01 00 00     mov     [esp+128h+var_24], eax
  0153A0  8b 84 24 10 01 00 00     mov     eax, [esp+128h+var_18]
  0153A7  83 c0 07                 add     eax, 7
  0153AA  c1 f8 03                 sar     eax, 3
  0153AD  a3 10 33 0d 00           mov     __numincellbytes, eax; D:\SOURCE\PREY\loader.c
  0153B2  8b 84 24 04 01 00 00     mov     eax, [esp+128h+var_24]
  0153B9  83 c0 07                 add     eax, 7
  0153BC  c1 f8 03                 sar     eax, 3
  0153BF  a3 00 33 0d 00           mov     __numnodebytes, eax; D:\SOURCE\PREY\loader.c
  0153C4  a1 10 33 0d 00           mov     eax, __numincellbytes; D:\SOURCE\PREY\loader.c
  0153C9  e8 86 6b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0153CE  a3 18 33 0d 00           mov     __currincellvis, eax; D:\SOURCE\PREY\loader.c
  0153D3  a1 00 33 0d 00           mov     eax, __numnodebytes; D:\SOURCE\PREY\loader.c
  0153D8  e8 77 6b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0153DD  a3 04 33 0d 00           mov     __currnodevis, eax; D:\SOURCE\PREY\loader.c
  0153E2  8b 84 24 10 01 00 00     mov     eax, [esp+128h+var_18]
  0153E9  8b 94 24 08 01 00 00     mov     edx, [esp+128h+var_20]
  0153F0  c1 e0 05                 shl     eax, 5
  0153F3  31 f6                    xor     esi, esi
  0153F5  e8 5a 6b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0153FA  89 42 3c                 mov     [edx+3Ch], eax
  0153FD  8b 94 24 10 01 00 00     mov     edx, [esp+128h+var_18]
  015404  89 c7                    mov     edi, eax
  015406  85 d2                    test    edx, edx
  015408  7e 6a                    jle     short loc_15474
  01540A  8d 48 04                 lea     ecx, [eax+4]
  01540D  89 ea                    mov     edx, ebp
  01540F  89 f8                    mov     eax, edi
  015411  bb 04 00 00 00           mov     ebx, 4
  015416  e8 81 fc ff ff           call    InitCellPolyhedron_; D:\SOURCE\PREY\loader.c
  01541B  89 ca                    mov     edx, ecx
  01541D  8b 45 00                 mov     eax, [ebp+0]
  015420  e8 63 83 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015425  8b 47 04                 mov     eax, [edi+4]
  015428  e8 27 6b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01542D  89 47 1c                 mov     [edi+1Ch], eax
  015430  89 c2                    mov     edx, eax
  015432  8b 5f 04                 mov     ebx, [edi+4]
  015435  8b 45 00                 mov     eax, [ebp+0]
  015438  e8 4b 83 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01543D  bb 04 00 00 00           mov     ebx, 4
  015442  89 fa                    mov     edx, edi
  015444  8b 45 00                 mov     eax, [ebp+0]
  015447  e8 3c 83 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01544C  8b 07                    mov     eax, [edi]
  01544E  46                       inc     esi
  01544F  e8 00 6b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  015454  89 47 18                 mov     [edi+18h], eax
  015457  89 c2                    mov     edx, eax
  015459  8b 1f                    mov     ebx, [edi]
  01545B  8b 45 00                 mov     eax, [ebp+0]
  01545E  83 c1 20                 add     ecx, 20h ; ' '
  015461  e8 22 83 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015466  8b 9c 24 10 01 00 00     mov     ebx, [esp+128h+var_18]
  01546D  83 c7 20                 add     edi, 20h ; ' '
  015470  39 de                    cmp     esi, ebx
  015472  7c 99                    jl      short loc_1540D
  015474  8b 84 24 0c 01 00 00     mov     eax, [esp+128h+var_1C]
  01547B  8b 94 24 08 01 00 00     mov     edx, [esp+128h+var_20]
  015482  8b b4 24 0c 01 00 00     mov     esi, [esp+128h+var_1C]
  015489  c1 e0 03                 shl     eax, 3
  01548C  31 c9                    xor     ecx, ecx
  01548E  e8 c1 6a 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  015493  89 8c 24 14 01 00 00     mov     [esp+128h+var_14], ecx
  01549A  89 c7                    mov     edi, eax
  01549C  89 42 40                 mov     [edx+40h], eax
  01549F  85 f6                    test    esi, esi
  0154A1  0f 8e 8e 00 00 00        jle     loc_15535
  0154A7  bb 04 00 00 00           mov     ebx, 4
  0154AC  8d 94 24 04 01 00 00     lea     edx, [esp+128h+var_24]
  0154B3  8b 45 00                 mov     eax, [ebp+0]
  0154B6  e8 cd 82 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0154BB  8b 84 24 04 01 00 00     mov     eax, [esp+128h+var_24]
  0154C2  89 07                    mov     [edi], eax
  0154C4  85 c0                    test    eax, eax
  0154C6  74 0a                    jz      short loc_154D2
  0154C8  01 c0                    add     eax, eax
  0154CA  e8 85 6a 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0154CF  89 47 04                 mov     [edi+4], eax
  0154D2  8b b4 24 04 01 00 00     mov     esi, [esp+128h+var_24]
  0154D9  31 c9                    xor     ecx, ecx
  0154DB  85 f6                    test    esi, esi
  0154DD  7e 35                    jle     short loc_15514
  0154DF  31 f6                    xor     esi, esi
  0154E1  bb 04 00 00 00           mov     ebx, 4
  0154E6  8d 94 24 00 01 00 00     lea     edx, [esp+128h+var_28]
  0154ED  8b 45 00                 mov     eax, [ebp+0]
  0154F0  e8 93 82 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0154F5  8b 47 04                 mov     eax, [edi+4]
  0154F8  8d 14 30                 lea     edx, [eax+esi]
  0154FB  8b 84 24 00 01 00 00     mov     eax, [esp+128h+var_28]
  015502  66 89 02                 mov     [edx], ax
  015505  41                       inc     ecx
  015506  8b 84 24 04 01 00 00     mov     eax, [esp+128h+var_24]
  01550D  83 c6 02                 add     esi, 2
  015510  39 c1                    cmp     ecx, eax
  015512  7c cd                    jl      short loc_154E1
  015514  8b 84 24 14 01 00 00     mov     eax, [esp+128h+var_14]
  01551B  8b 94 24 0c 01 00 00     mov     edx, [esp+128h+var_1C]
  015522  40                       inc     eax
  015523  83 c7 08                 add     edi, 8
  015526  89 84 24 14 01 00 00     mov     [esp+128h+var_14], eax
  01552D  39 d0                    cmp     eax, edx
  01552F  0f 8c 72 ff ff ff        jl      loc_154A7
  015535  81 c4 18 01 00 00        add     esp, 118h
  01553B  5d                       pop     ebp
  01553C  5f                       pop     edi
  01553D  5e                       pop     esi
  01553E  59                       pop     ecx
  01553F  c3                       retn

FreeVolumeData_:  ; 15540
  015540  53                       push    ebx
  015541  51                       push    ecx
  015542  52                       push    edx
  015543  56                       push    esi
  015544  57                       push    edi
  015545  55                       push    ebp
  015546  89 c1                    mov     ecx, eax
  015548  8b 70 0c                 mov     esi, [eax+0Ch]
  01554B  8b 50 3c                 mov     edx, [eax+3Ch]
  01554E  31 db                    xor     ebx, ebx
  015550  85 f6                    test    esi, esi
  015552  7e 22                    jle     short loc_15576
  015554  89 d0                    mov     eax, edx
  015556  e8 f9 fc ff ff           call    FreeCellPolyhedron_; D:\SOURCE\PREY\loader.c
  01555B  8b 42 1c                 mov     eax, [edx+1Ch]
  01555E  e8 39 6a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015563  8b 42 18                 mov     eax, [edx+18h]
  015566  43                       inc     ebx
  015567  e8 30 6a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01556C  8b 79 0c                 mov     edi, [ecx+0Ch]
  01556F  83 c2 20                 add     edx, 20h ; ' '
  015572  39 fb                    cmp     ebx, edi
  015574  7c de                    jl      short loc_15554
  015576  8b 69 10                 mov     ebp, [ecx+10h]
  015579  8b 59 40                 mov     ebx, [ecx+40h]
  01557C  31 d2                    xor     edx, edx
  01557E  85 ed                    test    ebp, ebp
  015580  7e 13                    jle     short loc_15595
  015582  8b 43 04                 mov     eax, [ebx+4]
  015585  e8 12 6a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01558A  42                       inc     edx
  01558B  8b 41 10                 mov     eax, [ecx+10h]
  01558E  83 c3 08                 add     ebx, 8
  015591  39 c2                    cmp     edx, eax
  015593  7c ed                    jl      short loc_15582
  015595  a1 18 33 0d 00           mov     eax, __currincellvis; D:\SOURCE\PREY\loader.c
  01559A  e8 fd 69 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01559F  a1 04 33 0d 00           mov     eax, __currnodevis; D:\SOURCE\PREY\loader.c
  0155A4  e8 f3 69 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0155A9  8b 41 3c                 mov     eax, [ecx+3Ch]
  0155AC  e8 eb 69 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0155B1  8b 41 40                 mov     eax, [ecx+40h]
  0155B4  e8 e3 69 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0155B9  5d                       pop     ebp
  0155BA  5f                       pop     edi
  0155BB  5e                       pop     esi
  0155BC  5a                       pop     edx
  0155BD  59                       pop     ecx
  0155BE  5b                       pop     ebx
  0155BF  c3                       retn

InitPolygonShademaps_:  ; 155C0
  0155C0  53                       push    ebx
  0155C1  51                       push    ecx
  0155C2  56                       push    esi
  0155C3  57                       push    edi
  0155C4  55                       push    ebp
  0155C5  83 ec 18                 sub     esp, 18h
  0155C8  89 c7                    mov     edi, eax
  0155CA  89 54 24 10              mov     [esp+2Ch+var_1C], edx
  0155CE  e8 01 09 00 00           call    SURFACE_InitMapList_; D:\SOURCE\PREY\surface.c
  0155D3  bb 04 00 00 00           mov     ebx, 4
  0155D8  8d 54 24 0c              lea     edx, [esp+2Ch+var_20]
  0155DC  89 f8                    mov     eax, edi
  0155DE  e8 a5 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0155E3  31 d2                    xor     edx, edx
  0155E5  8b 5c 24 0c              mov     ebx, [esp+2Ch+var_20]
  0155E9  89 54 24 14              mov     [esp+2Ch+var_18], edx
  0155ED  85 db                    test    ebx, ebx
  0155EF  0f 8e 54 01 00 00        jle     loc_15749
  0155F5  bb 04 00 00 00           mov     ebx, 4
  0155FA  8d 54 24 08              lea     edx, [esp+2Ch+var_24]
  0155FE  89 f8                    mov     eax, edi
  015600  e8 83 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015605  69 74 24 08 b0 00 00 00  imul    esi, [esp+2Ch+var_24], 0B0h
  01560D  8b 44 24 10              mov     eax, [esp+2Ch+var_1C]
  015611  bb 08 00 00 00           mov     ebx, 8
  015616  8b 40 30                 mov     eax, [eax+30h]
  015619  89 e2                    mov     edx, esp
  01561B  01 c6                    add     esi, eax
  01561D  89 f8                    mov     eax, edi
  01561F  e8 64 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015624  dd 04 24                 fld     [esp+2Ch+var_2C]
  015627  bb 08 00 00 00           mov     ebx, 8
  01562C  89 e2                    mov     edx, esp
  01562E  89 f8                    mov     eax, edi
  015630  d9 9e a0 00 00 00        fstp    dword ptr [esi+0A0h]
  015636  e8 4d 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01563B  dd 04 24                 fld     [esp+2Ch+var_2C]
  01563E  bb 08 00 00 00           mov     ebx, 8
  015643  89 e2                    mov     edx, esp
  015645  89 f8                    mov     eax, edi
  015647  d9 9e a4 00 00 00        fstp    dword ptr [esi+0A4h]
  01564D  e8 36 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015652  dd 04 24                 fld     [esp+2Ch+var_2C]
  015655  bb 08 00 00 00           mov     ebx, 8
  01565A  89 e2                    mov     edx, esp
  01565C  89 f8                    mov     eax, edi
  01565E  d9 9e a8 00 00 00        fstp    dword ptr [esi+0A8h]
  015664  e8 1f 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015669  dd 04 24                 fld     [esp+2Ch+var_2C]
  01566C  bb 04 00 00 00           mov     ebx, 4
  015671  8d 96 80 00 00 00        lea     edx, [esi+80h]
  015677  89 f8                    mov     eax, edi
  015679  d9 9e ac 00 00 00        fstp    dword ptr [esi+0ACh]
  01567F  e8 04 81 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015684  bb 04 00 00 00           mov     ebx, 4
  015689  8d 96 84 00 00 00        lea     edx, [esi+84h]
  01568F  89 f8                    mov     eax, edi
  015691  e8 f2 80 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  015696  8b 9e 80 00 00 00        mov     ebx, [esi+80h]
  01569C  8b 86 84 00 00 00        mov     eax, [esi+84h]
  0156A2  0f af d8                 imul    ebx, eax
  0156A5  8b 96 80 00 00 00        mov     edx, [esi+80h]
  0156AB  4a                       dec     edx
  0156AC  48                       dec     eax
  0156AD  0f af c2                 imul    eax, edx
  0156B0  e8 9f 68 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0156B5  89 46 78                 mov     [esi+78h], eax
  0156B8  89 d8                    mov     eax, ebx
  0156BA  e8 95 68 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0156BF  89 c5                    mov     ebp, eax
  0156C1  89 c2                    mov     edx, eax
  0156C3  89 f8                    mov     eax, edi
  0156C5  e8 be 80 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0156CA  89 e8                    mov     eax, ebp
  0156CC  8b 4e 78                 mov     ecx, [esi+78h]
  0156CF  8b 9e 84 00 00 00        mov     ebx, [esi+84h]
  0156D5  8b 96 80 00 00 00        mov     edx, [esi+80h]
  0156DB  e8 04 09 00 00           call    SURFACE_MungeShadeMap_; D:\SOURCE\PREY\surface.c
  0156E0  89 e8                    mov     eax, ebp
  0156E2  bb 18 00 00 00           mov     ebx, 18h
  0156E7  e8 b0 68 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0156EC  31 d2                    xor     edx, edx
  0156EE  8d 46 60                 lea     eax, [esi+60h]
  0156F1  e8 1a 65 00 00           call    memset_; set386
  0156F6  8b 86 84 00 00 00        mov     eax, [esi+84h]
  0156FC  c1 e0 02                 shl     eax, 2
  0156FF  31 db                    xor     ebx, ebx
  015701  e8 4e 68 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  015706  8b 96 84 00 00 00        mov     edx, [esi+84h]
  01570C  89 46 7c                 mov     [esi+7Ch], eax
  01570F  31 c0                    xor     eax, eax
  015711  85 d2                    test    edx, edx
  015713  7e 1f                    jle     short loc_15734
  015715  31 d2                    xor     edx, edx
  015717  8b 4e 7c                 mov     ecx, [esi+7Ch]
  01571A  89 04 11                 mov     [ecx+edx], eax
  01571D  8b 8e 80 00 00 00        mov     ecx, [esi+80h]
  015723  49                       dec     ecx
  015724  43                       inc     ebx
  015725  01 c8                    add     eax, ecx
  015727  8b 8e 84 00 00 00        mov     ecx, [esi+84h]
  01572D  83 c2 04                 add     edx, 4
  015730  39 cb                    cmp     ebx, ecx
  015732  7c e3                    jl      short loc_15717
  015734  8b 4c 24 14              mov     ecx, [esp+2Ch+var_18]
  015738  41                       inc     ecx
  015739  8b 74 24 0c              mov     esi, [esp+2Ch+var_20]
  01573D  89 4c 24 14              mov     [esp+2Ch+var_18], ecx
  015741  39 f1                    cmp     ecx, esi
  015743  0f 8c ac fe ff ff        jl      loc_155F5
  015749  e8 be 09 00 00           call    SURFACE_GenerateMaps_; D:\SOURCE\PREY\surface.c
  01574E  e8 a1 07 00 00           call    SURFACE_FreeMapList_; D:\SOURCE\PREY\surface.c
  015753  83 c4 18                 add     esp, 18h
  015756  5d                       pop     ebp
  015757  5f                       pop     edi
  015758  5e                       pop     esi
  015759  59                       pop     ecx
  01575A  5b                       pop     ebx
  01575B  c3                       retn

FreePolygonShademaps_:  ; 1575C
  01575C  53                       push    ebx
  01575D  51                       push    ecx
  01575E  52                       push    edx
  01575F  56                       push    esi
  015760  89 c3                    mov     ebx, eax
  015762  8b 10                    mov     edx, [eax]
  015764  31 c9                    xor     ecx, ecx
  015766  85 d2                    test    edx, edx
  015768  7e 27                    jle     short loc_15791
  01576A  31 d2                    xor     edx, edx
  01576C  8b 43 30                 mov     eax, [ebx+30h]
  01576F  8b 44 02 78              mov     eax, [edx+eax+78h]
  015773  e8 24 68 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015778  8b 43 30                 mov     eax, [ebx+30h]
  01577B  8b 44 02 7c              mov     eax, [edx+eax+7Ch]
  01577F  41                       inc     ecx
  015780  e8 17 68 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015785  8b 33                    mov     esi, [ebx]
  015787  81 c2 b0 00 00 00        add     edx, 0B0h
  01578D  39 f1                    cmp     ecx, esi
  01578F  7c db                    jl      short loc_1576C
  015791  5e                       pop     esi
  015792  5a                       pop     edx
  015793  59                       pop     ecx
  015794  5b                       pop     ebx
  015795  c3                       retn
  015796  8b c0                    mov     eax, eax

GetNodeOffsets_:  ; 15798
  015798  52                       push    edx
  015799  83 ec 0c                 sub     esp, 0Ch
  01579C  89 c2                    mov     edx, eax
  01579E  d9 40 18                 fld     dword ptr [eax+18h]
  0157A1  d9 e1                    fabs
  0157A3  d9 42 1c                 fld     dword ptr [edx+1Ch]
  0157A6  d9 e1                    fabs
  0157A8  d9 42 20                 fld     dword ptr [edx+20h]
  0157AB  d9 e1                    fabs
  0157AD  d9 ca                    fxch    st(2)
  0157AF  d9 1c 24                 fstp    [esp+10h+var_10]
  0157B2  d9 5c 24 08              fstp    [esp+10h+var_8]
  0157B6  d9 5c 24 04              fstp    [esp+10h+var_C]
  0157BA  d9 04 24                 fld     [esp+10h+var_10]
  0157BD  d8 5c 24 08              fcomp   [esp+10h+var_8]
  0157C1  df e0                    fnstsw  ax
  0157C3  9e                       sahf
  0157C4  76 24                    jbe     short loc_157EA
  0157C6  d9 04 24                 fld     [esp+10h+var_10]
  0157C9  d8 5c 24 04              fcomp   [esp+10h+var_C]
  0157CD  df e0                    fnstsw  ax
  0157CF  9e                       sahf
  0157D0  76 3d                    jbe     short loc_1580F
  0157D2  c7 42 10 04 00 00 00     mov     dword ptr [edx+10h], 4
  0157D9  c7 42 14 08 00 00 00     mov     dword ptr [edx+14h], 8
  0157E0  d9 ee                    fldz
  0157E2  d8 5a 18                 fcomp   dword ptr [edx+18h]
  0157E5  df e0                    fnstsw  ax
  0157E7  9e                       sahf
  0157E8  eb 3b                    jmp     short loc_15825
  0157EA  d9 44 24 08              fld     [esp+10h+var_8]
  0157EE  d8 5c 24 04              fcomp   [esp+10h+var_C]
  0157F2  df e0                    fnstsw  ax
  0157F4  9e                       sahf
  0157F5  76 18                    jbe     short loc_1580F
  0157F7  c7 42 10 08 00 00 00     mov     dword ptr [edx+10h], 8
  0157FE  c7 42 14 00 00 00 00     mov     dword ptr [edx+14h], 0
  015805  d9 ee                    fldz
  015807  d8 5a 1c                 fcomp   dword ptr [edx+1Ch]
  01580A  df e0                    fnstsw  ax
  01580C  9e                       sahf
  01580D  eb 16                    jmp     short loc_15825
  01580F  c7 42 10 00 00 00 00     mov     dword ptr [edx+10h], 0
  015816  c7 42 14 04 00 00 00     mov     dword ptr [edx+14h], 4
  01581D  d9 ee                    fldz
  01581F  d8 5a 20                 fcomp   dword ptr [edx+20h]
  015822  df e0                    fnstsw  ax
  015824  9e                       sahf
  015825  0f 92 c0                 setb    al
  015828  25 ff 00 00 00           and     eax, 0FFh
  01582D  89 42 38                 mov     [edx+38h], eax
  015830  83 c4 0c                 add     esp, 0Ch
  015833  5a                       pop     edx
  015834  c3                       retn
  015835  8d 40 00                 lea     eax, [eax+0]

InitPolygon_:  ; 15838
  015838  53                       push    ebx
  015839  51                       push    ecx
  01583A  52                       push    edx
  01583B  56                       push    esi
  01583C  57                       push    edi
  01583D  55                       push    ebp
  01583E  89 e5                    mov     ebp, esp
  015840  83 ec 58                 sub     esp, 58h
  015843  83 e4 f8                 and     esp, 0FFFFFFF8h
  015846  89 c3                    mov     ebx, eax
  015848  ba ec 78 ad 60           mov     edx, 60AD78ECh
  01584D  bf ec 78 ad e0           mov     edi, 0E0AD78ECh
  015852  8b 40 04                 mov     eax, [eax+4]
  015855  31 c9                    xor     ecx, ecx
  015857  89 54 24 38              mov     [esp+58h+var_20], edx
  01585B  89 54 24 3c              mov     [esp+58h+var_1C], edx
  01585F  89 7c 24 34              mov     [esp+58h+var_24], edi
  015863  89 7c 24 40              mov     [esp+58h+var_18], edi
  015867  89 7c 24 44              mov     [esp+58h+var_14], edi
  01586B  89 4c 24 08              mov     [esp+58h+var_50], ecx
  01586F  89 4c 24 10              mov     [esp+58h+var_48], ecx
  015873  89 4c 24 0c              mov     [esp+58h+var_4C], ecx
  015877  89 54 24 48              mov     [esp+58h+var_10], edx
  01587B  85 c0                    test    eax, eax
  01587D  0f 8e 05 01 00 00        jle     loc_15988
  015883  8b 73 08                 mov     esi, [ebx+8]
  015886  8b 16                    mov     edx, [esi]
  015888  d9 44 24 3c              fld     [esp+58h+var_1C]
  01588C  d8 5a 0c                 fcomp   dword ptr [edx+0Ch]
  01588F  df e0                    fnstsw  ax
  015891  9e                       sahf
  015892  73 06                    jnb     short loc_1589A
  015894  8b 44 24 3c              mov     eax, [esp+58h+var_1C]
  015898  eb 03                    jmp     short loc_1589D
  01589A  8b 42 0c                 mov     eax, [edx+0Ch]
  01589D  89 44 24 18              mov     [esp+58h+var_40], eax
  0158A1  8b 44 24 18              mov     eax, [esp+58h+var_40]
  0158A5  d9 44 24 38              fld     [esp+58h+var_20]
  0158A9  89 44 24 3c              mov     [esp+58h+var_1C], eax
  0158AD  d8 5a 10                 fcomp   dword ptr [edx+10h]
  0158B0  df e0                    fnstsw  ax
  0158B2  9e                       sahf
  0158B3  73 06                    jnb     short loc_158BB
  0158B5  8b 44 24 38              mov     eax, [esp+58h+var_20]
  0158B9  eb 03                    jmp     short loc_158BE
  0158BB  8b 42 10                 mov     eax, [edx+10h]
  0158BE  89 44 24 1c              mov     [esp+58h+var_3C], eax
  0158C2  8b 44 24 1c              mov     eax, [esp+58h+var_3C]
  0158C6  d9 44 24 48              fld     [esp+58h+var_10]
  0158CA  89 44 24 38              mov     [esp+58h+var_20], eax
  0158CE  d8 5a 14                 fcomp   dword ptr [edx+14h]
  0158D1  df e0                    fnstsw  ax
  0158D3  9e                       sahf
  0158D4  73 06                    jnb     short loc_158DC
  0158D6  8b 44 24 48              mov     eax, [esp+58h+var_10]
  0158DA  eb 03                    jmp     short loc_158DF
  0158DC  8b 42 14                 mov     eax, [edx+14h]
  0158DF  89 44 24 24              mov     [esp+58h+var_34], eax
  0158E3  8b 44 24 24              mov     eax, [esp+58h+var_34]
  0158E7  d9 44 24 44              fld     [esp+58h+var_14]
  0158EB  89 44 24 48              mov     [esp+58h+var_10], eax
  0158EF  d8 5a 0c                 fcomp   dword ptr [edx+0Ch]
  0158F2  df e0                    fnstsw  ax
  0158F4  9e                       sahf
  0158F5  76 06                    jbe     short loc_158FD
  0158F7  8b 44 24 44              mov     eax, [esp+58h+var_14]
  0158FB  eb 03                    jmp     short loc_15900
  0158FD  8b 42 0c                 mov     eax, [edx+0Ch]
  015900  89 44 24 20              mov     [esp+58h+var_38], eax
  015904  8b 44 24 20              mov     eax, [esp+58h+var_38]
  015908  d9 44 24 40              fld     [esp+58h+var_18]
  01590C  89 44 24 44              mov     [esp+58h+var_14], eax
  015910  d8 5a 10                 fcomp   dword ptr [edx+10h]
  015913  df e0                    fnstsw  ax
  015915  9e                       sahf
  015916  76 06                    jbe     short loc_1591E
  015918  8b 44 24 40              mov     eax, [esp+58h+var_18]
  01591C  eb 03                    jmp     short loc_15921
  01591E  8b 42 10                 mov     eax, [edx+10h]
  015921  89 44 24 30              mov     [esp+58h+var_28], eax
  015925  8b 44 24 30              mov     eax, [esp+58h+var_28]
  015929  d9 44 24 34              fld     [esp+58h+var_24]
  01592D  89 44 24 40              mov     [esp+58h+var_18], eax
  015931  d8 5a 14                 fcomp   dword ptr [edx+14h]
  015934  df e0                    fnstsw  ax
  015936  9e                       sahf
  015937  76 06                    jbe     short loc_1593F
  015939  8b 44 24 34              mov     eax, [esp+58h+var_24]
  01593D  eb 03                    jmp     short loc_15942
  01593F  8b 42 14                 mov     eax, [edx+14h]
  015942  89 44 24 14              mov     [esp+58h+var_44], eax
  015946  d9 44 24 0c              fld     [esp+58h+var_4C]
  01594A  d9 44 24 10              fld     [esp+58h+var_48]
  01594E  d9 44 24 08              fld     [esp+58h+var_50]
  015952  8b 44 24 14              mov     eax, [esp+58h+var_44]
  015956  83 c6 04                 add     esi, 4
  015959  41                       inc     ecx
  01595A  89 44 24 34              mov     [esp+58h+var_24], eax
  01595E  d9 ca                    fxch    st(2)
  015960  d8 42 0c                 fadd    dword ptr [edx+0Ch]
  015963  d9 c9                    fxch    st(1)
  015965  d8 42 10                 fadd    dword ptr [edx+10h]
  015968  d9 ca                    fxch    st(2)
  01596A  d8 42 14                 fadd    dword ptr [edx+14h]
  01596D  d9 c9                    fxch    st(1)
  01596F  d9 5c 24 0c              fstp    [esp+58h+var_4C]
  015973  d9 c9                    fxch    st(1)
  015975  d9 5c 24 10              fstp    [esp+58h+var_48]
  015979  8b 53 04                 mov     edx, [ebx+4]
  01597C  d9 5c 24 08              fstp    [esp+58h+var_50]
  015980  39 d1                    cmp     ecx, edx
  015982  0f 8c fe fe ff ff        jl      loc_15886
  015988  d9 44 24 0c              fld     [esp+58h+var_4C]
  01598C  db 43 04                 fild    dword ptr [ebx+4]
  01598F  d9 e8                    fld1
  015991  de f1                    fdivrp  st(1), st
  015993  d9 c9                    fxch    st(1)
  015995  d8 c9                    fmul    st, st(1)
  015997  8b 44 24 3c              mov     eax, [esp+58h+var_1C]
  01599B  d9 44 24 10              fld     [esp+58h+var_48]
  01599F  89 83 88 00 00 00        mov     [ebx+88h], eax
  0159A5  8b 44 24 38              mov     eax, [esp+58h+var_20]
  0159A9  d8 ca                    fmul    st, st(2)
  0159AB  89 83 8c 00 00 00        mov     [ebx+8Ch], eax
  0159B1  8b 44 24 48              mov     eax, [esp+58h+var_10]
  0159B5  d9 44 24 08              fld     [esp+58h+var_50]
  0159B9  89 83 90 00 00 00        mov     [ebx+90h], eax
  0159BF  8b 44 24 44              mov     eax, [esp+58h+var_14]
  0159C3  de cb                    fmulp   st(3), st
  0159C5  89 83 94 00 00 00        mov     [ebx+94h], eax
  0159CB  8b 44 24 40              mov     eax, [esp+58h+var_18]
  0159CF  8b 73 04                 mov     esi, [ebx+4]
  0159D2  89 83 98 00 00 00        mov     [ebx+98h], eax
  0159D8  8b 44 24 34              mov     eax, [esp+58h+var_24]
  0159DC  31 c9                    xor     ecx, ecx
  0159DE  89 83 9c 00 00 00        mov     [ebx+9Ch], eax
  0159E4  89 4c 24 54              mov     [esp+58h+var_4], ecx
  0159E8  d9 c9                    fxch    st(1)
  0159EA  d9 5b 48                 fstp    dword ptr [ebx+48h]
  0159ED  d9 5b 4c                 fstp    dword ptr [ebx+4Ch]
  0159F0  d9 5b 50                 fstp    dword ptr [ebx+50h]
  0159F3  85 f6                    test    esi, esi
  0159F5  7e 57                    jle     short loc_15A4E
  0159F7  8b 73 08                 mov     esi, [ebx+8]
  0159FA  8b 16                    mov     edx, [esi]
  0159FC  d9 42 0c                 fld     dword ptr [edx+0Ch]
  0159FF  d8 63 48                 fsub    dword ptr [ebx+48h]
  015A02  dc c8                    fmul    st, st
  015A04  d9 42 10                 fld     dword ptr [edx+10h]
  015A07  d8 63 4c                 fsub    dword ptr [ebx+4Ch]
  015A0A  dc c8                    fmul    st, st
  015A0C  d9 42 14                 fld     dword ptr [edx+14h]
  015A0F  d9 c9                    fxch    st(1)
  015A11  de c2                    faddp   st(2), st
  015A13  d8 63 50                 fsub    dword ptr [ebx+50h]
  015A16  dc c8                    fmul    st, st
  015A18  de c1                    faddp   st(1), st
  015A1A  d9 44 24 54              fld     [esp+58h+var_4]
  015A1E  d9 c9                    fxch    st(1)
  015A20  d9 5c 24 2c              fstp    [esp+58h+var_2C]
  015A24  d8 5c 24 2c              fcomp   [esp+58h+var_2C]
  015A28  df e0                    fnstsw  ax
  015A2A  9e                       sahf
  015A2B  76 06                    jbe     short loc_15A33
  015A2D  8b 44 24 54              mov     eax, [esp+58h+var_4]
  015A31  eb 04                    jmp     short loc_15A37
  015A33  8b 44 24 2c              mov     eax, [esp+58h+var_2C]
  015A37  89 44 24 28              mov     [esp+58h+var_30], eax
  015A3B  8b 44 24 28              mov     eax, [esp+58h+var_30]
  015A3F  83 c6 04                 add     esi, 4
  015A42  41                       inc     ecx
  015A43  8b 7b 04                 mov     edi, [ebx+4]
  015A46  89 44 24 54              mov     [esp+58h+var_4], eax
  015A4A  39 f9                    cmp     ecx, edi
  015A4C  7c ac                    jl      short loc_159FA
  015A4E  d9 44 24 54              fld     [esp+58h+var_4]
  015A52  d9 fa                    fsqrt
  015A54  d9 5b 54                 fstp    dword ptr [ebx+54h]
  015A57  89 ec                    mov     esp, ebp
  015A59  5d                       pop     ebp
  015A5A  5f                       pop     edi
  015A5B  5e                       pop     esi
  015A5C  5a                       pop     edx
  015A5D  59                       pop     ecx
  015A5E  5b                       pop     ebx
  015A5F  c3                       retn
