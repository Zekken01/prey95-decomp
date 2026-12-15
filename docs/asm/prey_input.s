
CorrectCamera_:  ; 13710
  013710  53                       push    ebx
  013711  52                       push    edx
  013712  56                       push    esi
  013713  57                       push    edi
  013714  83 ec 44                 sub     esp, 44h
  013717  89 c3                    mov     ebx, eax
  013719  d9 e8                    fld1
  01371B  d9 40 1c                 fld     dword ptr [eax+1Ch]
  01371E  d9 e0                    fchs
  013720  d9 5c 24 3c              fstp    [esp+54h+var_18]
  013724  d8 64 24 3c              fsub    [esp+54h+var_18]
  013728  d9 e1                    fabs
  01372A  dc 1d 0c 01 04 00        fcomp   dbl_4010C
  013730  df e0                    fnstsw  ax
  013732  9e                       sahf
  013733  73 16                    jnb     short loc_1374B
  013735  d9 44 24 3c              fld     [esp+54h+var_18]
  013739  d8 c8                    fmul    st, st
  01373B  8b 44 24 3c              mov     eax, [esp+54h+var_18]
  01373F  d9 e8                    fld1
  013741  de e1                    fsubrp  st(1), st
  013743  89 44 24 38              mov     [esp+54h+var_1C], eax
  013747  d9 fa                    fsqrt
  013749  eb 14                    jmp     short loc_1375F
  01374B  dd 05 14 01 04 00        fld     dbl_40114
  013751  d9 c0                    fld     st
  013753  d9 ff                    fcos
  013755  d9 c9                    fxch    st(1)
  013757  d9 fe                    fsin
  013759  d9 c9                    fxch    st(1)
  01375B  d9 5c 24 38              fstp    [esp+54h+var_1C]
  01375F  d9 5c 24 40              fstp    [esp+54h+var_14]
  013763  8b 43 20                 mov     eax, [ebx+20h]
  013766  31 d2                    xor     edx, edx
  013768  89 44 24 24              mov     [esp+54h+var_30], eax
  01376C  89 54 24 28              mov     [esp+54h+var_2C], edx
  013770  8d 74 24 0c              lea     esi, [esp+54h+var_48]
  013774  d9 43 18                 fld     dword ptr [ebx+18h]
  013777  8d 44 24 24              lea     eax, [esp+54h+var_30]
  01377B  8d 54 24 24              lea     edx, [esp+54h+var_30]
  01377F  d9 e0                    fchs
  013781  d9 5c 24 2c              fstp    [esp+54h+var_28]
  013785  e8 96 3e 00 00           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  01378A  ff 74 24 40              push    [esp+54h+var_14]; float
  01378E  8d 43 0c                 lea     eax, [ebx+0Ch]
  013791  ff 74 24 3c              push    [esp+58h+var_1C]; float
  013795  e8 da 3f 00 00           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  01379A  8d 74 24 0c              lea     esi, [esp+54h+var_48]
  01379E  8d 7b 0c                 lea     edi, [ebx+0Ch]
  0137A1  ff 74 24 40              push    [esp+54h+var_14]; float
  0137A5  8d 54 24 28              lea     edx, [esp+58h+var_30]
  0137A9  a5                       movsd
  0137AA  a5                       movsd
  0137AB  a5                       movsd
  0137AC  8d 43 18                 lea     eax, [ebx+18h]
  0137AF  8d 74 24 04              lea     esi, [esp+58h+var_54]
  0137B3  ff 74 24 3c              push    [esp+58h+var_1C]; float
  0137B7  e8 b8 3f 00 00           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  0137BC  89 e6                    mov     esi, esp
  0137BE  8d 7b 18                 lea     edi, [ebx+18h]
  0137C1  ff 74 24 40              push    [esp+54h+var_14]; float
  0137C5  8d 54 24 28              lea     edx, [esp+58h+var_30]
  0137C9  a5                       movsd
  0137CA  a5                       movsd
  0137CB  a5                       movsd
  0137CC  8d 43 24                 lea     eax, [ebx+24h]
  0137CF  8d 74 24 1c              lea     esi, [esp+58h+var_3C]
  0137D3  ff 74 24 3c              push    [esp+58h+var_1C]; float
  0137D7  e8 98 3f 00 00           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  0137DC  8d 74 24 18              lea     esi, [esp+54h+var_3C]
  0137E0  8d 7b 24                 lea     edi, [ebx+24h]
  0137E3  a5                       movsd
  0137E4  a5                       movsd
  0137E5  a5                       movsd
  0137E6  83 c4 44                 add     esp, 44h
  0137E9  5f                       pop     edi
  0137EA  5e                       pop     esi
  0137EB  5a                       pop     edx
  0137EC  5b                       pop     ebx
  0137ED  c3                       retn
  0137EE  8b c0                    mov     eax, eax

KeyboardControl_:  ; 137F0
  0137F0  53                       push    ebx
  0137F1  51                       push    ecx
  0137F2  56                       push    esi
  0137F3  57                       push    edi
  0137F4  55                       push    ebp
  0137F5  89 e5                    mov     ebp, esp
  0137F7  81 ec 0c 01 00 00        sub     esp, 10Ch
  0137FD  83 e4 f8                 and     esp, 0FFFFFFF8h
  013800  89 c6                    mov     esi, eax
  013802  89 94 24 08 01 00 00     mov     [esp+10Ch+var_4], edx
  013809  bb 0c 00 00 00           mov     ebx, 0Ch
  01380E  8d 84 24 d4 00 00 00     lea     eax, [esp+10Ch+var_38]
  013815  31 d2                    xor     edx, edx
  013817  e8 f4 83 00 00           call    memset_; set386
  01381C  bb 0c 00 00 00           mov     ebx, 0Ch
  013821  8d 84 24 e0 00 00 00     lea     eax, [esp+10Ch+var_2C]
  013828  31 d2                    xor     edx, edx
  01382A  e8 e1 83 00 00           call    memset_; set386
  01382F  80 3d cf 40 0e 00 00     cmp     byte_E40CF, 0
  013836  74 1d                    jz      short loc_13855
  013838  30 d2                    xor     dl, dl
  01383A  88 15 cf 40 0e 00        mov     byte_E40CF, dl
  013840  e8 1b 47 00 00           call    CLI_Active_; D:\SOURCE\PREY\cli_util.c
  013845  85 c0                    test    eax, eax
  013847  74 07                    jz      short loc_13850
  013849  e8 06 47 00 00           call    CLI_Disable_; D:\SOURCE\PREY\cli_util.c
  01384E  eb 05                    jmp     short loc_13855
  013850  e8 f3 46 00 00           call    CLI_Enable_; D:\SOURCE\PREY\cli_util.c
  013855  e8 06 47 00 00           call    CLI_Active_; D:\SOURCE\PREY\cli_util.c
  01385A  85 c0                    test    eax, eax
  01385C  0f 85 d2 05 00 00        jnz     loc_13E34
  013862  80 3d f8 40 0e 00 00     cmp     byte_E40F8, 0
  013869  74 4a                    jz      short loc_138B5
  01386B  80 3d e0 40 0e 00 00     cmp     byte_E40E0, 0
  013872  74 41                    jz      short loc_138B5
  013874  b8 1c 01 04 00           mov     eax, offset aCamDmp; "cam.dmp"
  013879  31 d2                    xor     edx, edx
  01387B  bb 98 00 00 00           mov     ebx, 98h
  013880  e8 fb 9d 00 00           call    SafeOpenWrite_; P:\LIBMACT\file_lib.c
  013885  8b 94 24 08 01 00 00     mov     edx, [esp+10Ch+var_4]
  01388C  89 c1                    mov     ecx, eax
  01388E  e8 65 9f 00 00           call    SafeWrite_; P:\LIBMACT\file_lib.c
  013893  89 c8                    mov     eax, ecx
  013895  e8 4e a4 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  01389A  68 24 01 04 00           push    offset aCameraSaved; "camera saved\n"
  01389F  30 ff                    xor     bh, bh
  0138A1  e8 c6 40 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  0138A6  83 c4 04                 add     esp, 4
  0138A9  88 3d f8 40 0e 00        mov     byte_E40F8, bh
  0138AF  88 3d e0 40 0e 00        mov     byte_E40E0, bh
  0138B5  80 3d f8 40 0e 00 00     cmp     byte_E40F8, 0
  0138BC  74 6c                    jz      short loc_1392A
  0138BE  80 3d e6 40 0e 00 00     cmp     byte_E40E6, 0
  0138C5  74 63                    jz      short loc_1392A
  0138C7  b8 1c 01 04 00           mov     eax, offset aCamDmp; "cam.dmp"
  0138CC  31 d2                    xor     edx, edx
  0138CE  bb 98 00 00 00           mov     ebx, 98h
  0138D3  e8 e8 9d 00 00           call    SafeOpenRead_; P:\LIBMACT\file_lib.c
  0138D8  8b 94 24 08 01 00 00     mov     edx, [esp+10Ch+var_4]
  0138DF  89 c1                    mov     ecx, eax
  0138E1  e8 a2 9e 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  0138E6  89 c8                    mov     eax, ecx
  0138E8  e8 fb a3 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  0138ED  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  0138F4  83 ec 08                 sub     esp, 8
  0138F7  d9 40 68                 fld     dword ptr [eax+68h]
  0138FA  dd 1c 24                 fstp    [esp+114h+var_114]
  0138FD  83 ec 08                 sub     esp, 8
  013900  d9 40 64                 fld     dword ptr [eax+64h]
  013903  dd 1c 24                 fstp    [esp+11Ch+var_11C]
  013906  83 ec 08                 sub     esp, 8
  013909  d9 40 60                 fld     dword ptr [eax+60h]
  01390C  dd 1c 24                 fstp    [esp+124h+var_124]
  01390F  68 34 01 04 00           push    (offset aTtcameraLoaded+2); "camera loaded at %f %f %f\n"
  013914  e8 53 40 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  013919  83 c4 1c                 add     esp, 1Ch
  01391C  30 e4                    xor     ah, ah
  01391E  88 25 f8 40 0e 00        mov     byte_E40F8, ah
  013924  88 25 e6 40 0e 00        mov     byte_E40E6, ah
  01392A  80 3d f1 40 0e 00 00     cmp     byte_E40F1, 0
  013931  74 33                    jz      short loc_13966
  013933  8b 16                    mov     edx, [esi]
  013935  31 c9                    xor     ecx, ecx
  013937  85 d2                    test    edx, edx
  013939  7e 23                    jle     short loc_1395E
  01393B  31 db                    xor     ebx, ebx
  01393D  8b 46 30                 mov     eax, [esi+30h]
  013940  01 d8                    add     eax, ebx
  013942  83 c0 0c                 add     eax, 0Ch
  013945  68 00 00 80 bf           push    0BF800000h; float
  01394A  89 c2                    mov     edx, eax
  01394C  41                       inc     ecx
  01394D  e8 86 3c 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  013952  8b 3e                    mov     edi, [esi]
  013954  81 c3 b0 00 00 00        add     ebx, 0B0h
  01395A  39 f9                    cmp     ecx, edi
  01395C  7c df                    jl      short loc_1393D
  01395E  30 db                    xor     bl, bl
  013960  88 1d f1 40 0e 00        mov     byte_E40F1, bl
  013966  80 3d f9 40 0e 00 00     cmp     byte_E40F9, 0
  01396D  75 0c                    jnz     short loc_1397B
  01396F  a1 4c 43 0e 00           mov     eax, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  013974  c1 e8 02                 shr     eax, 2
  013977  a8 01                    test    al, 1
  013979  74 31                    jz      short loc_139AC
  01397B  ba d8 26 04 00           mov     edx, offset _UnitGravityVector; D:\SOURCE\PREY\actor.c
  013980  8d 84 24 c8 00 00 00     lea     eax, [esp+10Ch+var_44]
  013987  68 00 00 7a c4           push    0C47A0000h; float
  01398C  e8 47 3c 00 00           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  013991  8d 94 24 c8 00 00 00     lea     edx, [esp+10Ch+var_44]
  013998  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  01399F  30 c9                    xor     cl, cl
  0139A1  e8 6e 63 00 00           call    Accelerate_; D:\SOURCE\PREY\actor.c
  0139A6  88 0d f9 40 0e 00        mov     byte_E40F9, cl
  0139AC  80 3d e1 40 0e 00 00     cmp     byte_E40E1, 0
  0139B3  74 11                    jz      short loc_139C6
  0139B5  c7 05 10 26 04 00 01 00 00 00 mov     _timing, 1; D:\SOURCE\PREY\input.c
  0139BF  30 c0                    xor     al, al
  0139C1  a2 e1 40 0e 00           mov     byte_E40E1, al
  0139C6  80 3d ea 40 0e 00 00     cmp     byte_E40EA, 0
  0139CD  75 09                    jnz     short loc_139D8
  0139CF  80 3d f6 40 0e 00 00     cmp     byte_E40F6, 0
  0139D6  74 07                    jz      short loc_139DF
  0139D8  b8 01 00 00 00           mov     eax, 1
  0139DD  eb 02                    jmp     short loc_139E1
  0139DF  31 c0                    xor     eax, eax
  0139E1  40                       inc     eax
  0139E2  89 84 24 fc 00 00 00     mov     [esp+10Ch+var_10], eax
  0139E9  db 84 24 fc 00 00 00     fild    [esp+10Ch+var_10]
  0139F0  d9 c0                    fld     st
  0139F2  dc 0d a6 01 04 00        fmul    dbl_401A6
  0139F8  d9 c9                    fxch    st(1)
  0139FA  dc 0d ae 01 04 00        fmul    dbl_401AE
  013A00  d9 c9                    fxch    st(1)
  013A02  d9 9c 24 04 01 00 00     fstp    [esp+10Ch+var_8]
  013A09  d9 9c 24 00 01 00 00     fstp    [esp+10Ch+var_C]
  013A10  80 3d 1d 41 0e 00 00     cmp     byte_E411D, 0
  013A17  74 10                    jz      short loc_13A29
  013A19  8b 84 24 00 01 00 00     mov     eax, [esp+10Ch+var_C]
  013A20  89 84 24 e4 00 00 00     mov     [esp+10Ch+var_28], eax
  013A27  eb 19                    jmp     short loc_13A42
  013A29  80 3d 1c 41 0e 00 00     cmp     byte_E411C, 0
  013A30  74 10                    jz      short loc_13A42
  013A32  d9 84 24 00 01 00 00     fld     [esp+10Ch+var_C]
  013A39  d9 e0                    fchs
  013A3B  d9 9c 24 e4 00 00 00     fstp    [esp+10Ch+var_28]
  013A42  80 3d de 40 0e 00 00     cmp     byte_E40DE, 0
  013A49  74 12                    jz      short loc_13A5D
  013A4B  d9 84 24 04 01 00 00     fld     [esp+10Ch+var_8]
  013A52  d9 e0                    fchs
  013A54  d9 9c 24 d8 00 00 00     fstp    [esp+10Ch+var_34]
  013A5B  eb 17                    jmp     short loc_13A74
  013A5D  80 3d ec 40 0e 00 00     cmp     byte_E40EC, 0
  013A64  74 0e                    jz      short loc_13A74
  013A66  8b 84 24 04 01 00 00     mov     eax, [esp+10Ch+var_8]
  013A6D  89 84 24 d8 00 00 00     mov     [esp+10Ch+var_34], eax
  013A74  80 3d ed 40 0e 00 00     cmp     byte_E40ED, 0
  013A7B  74 12                    jz      short loc_13A8F
  013A7D  d9 84 24 04 01 00 00     fld     [esp+10Ch+var_8]
  013A84  d9 e0                    fchs
  013A86  d9 9c 24 d4 00 00 00     fstp    [esp+10Ch+var_38]
  013A8D  eb 17                    jmp     short loc_13AA6
  013A8F  80 3d ee 40 0e 00 00     cmp     byte_E40EE, 0
  013A96  74 0e                    jz      short loc_13AA6
  013A98  8b 84 24 04 01 00 00     mov     eax, [esp+10Ch+var_8]
  013A9F  89 84 24 d4 00 00 00     mov     [esp+10Ch+var_38], eax
  013AA6  80 3d 1a 41 0e 00 00     cmp     byte_E411A, 0
  013AAD  74 10                    jz      short loc_13ABF
  013AAF  8b 84 24 04 01 00 00     mov     eax, [esp+10Ch+var_8]
  013AB6  89 84 24 dc 00 00 00     mov     [esp+10Ch+var_30], eax
  013ABD  eb 19                    jmp     short loc_13AD8
  013ABF  80 3d 1b 41 0e 00 00     cmp     byte_E411B, 0
  013AC6  74 10                    jz      short loc_13AD8
  013AC8  d9 84 24 04 01 00 00     fld     [esp+10Ch+var_8]
  013ACF  d9 e0                    fchs
  013AD1  d9 9c 24 dc 00 00 00     fstp    [esp+10Ch+var_30]
  013AD8  80 3d 23 41 0e 00 00     cmp     byte_E4123, 0
  013ADF  74 10                    jz      short loc_13AF1
  013AE1  8b 84 24 00 01 00 00     mov     eax, [esp+10Ch+var_C]
  013AE8  89 84 24 e0 00 00 00     mov     [esp+10Ch+var_2C], eax
  013AEF  eb 19                    jmp     short loc_13B0A
  013AF1  80 3d 24 41 0e 00 00     cmp     byte_E4124, 0
  013AF8  74 10                    jz      short loc_13B0A
  013AFA  d9 84 24 00 01 00 00     fld     [esp+10Ch+var_C]
  013B01  d9 e0                    fchs
  013B03  d9 9c 24 e0 00 00 00     fstp    [esp+10Ch+var_2C]
  013B0A  e8 79 b2 00 00           call    CONTROL_GetButtonInput_; P:\LIBMACT\control.c
  013B0F  a1 4c 43 0e 00           mov     eax, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  013B14  d1 e8                    shr     eax, 1
  013B16  a8 01                    test    al, 1
  013B18  74 0e                    jz      short loc_13B28
  013B1A  8b 84 24 04 01 00 00     mov     eax, [esp+10Ch+var_8]
  013B21  89 84 24 dc 00 00 00     mov     [esp+10Ch+var_30], eax
  013B28  8d 84 24 80 00 00 00     lea     eax, [esp+10Ch+var_8C]
  013B2F  e8 68 ae 00 00           call    CONTROL_GetMovementInput_; P:\LIBMACT\control.c
  013B34  db 84 24 88 00 00 00     fild    [esp+10Ch+var_84]
  013B3B  dc 0d b6 01 04 00        fmul    dbl_401B6
  013B41  db 84 24 8c 00 00 00     fild    [esp+10Ch+var_80]
  013B48  dc 0d be 01 04 00        fmul    dbl_401BE
  013B4E  d9 84 24 e0 00 00 00     fld     [esp+10Ch+var_2C]
  013B55  d9 84 24 e4 00 00 00     fld     [esp+10Ch+var_28]
  013B5C  d9 cb                    fxch    st(3)
  013B5E  d8 c1                    fadd    st, st(1)
  013B60  d9 ca                    fxch    st(2)
  013B62  d8 c3                    fadd    st, st(3)
  013B64  d9 ca                    fxch    st(2)
  013B66  dd d9                    fstp    st(1)
  013B68  d9 c9                    fxch    st(1)
  013B6A  dd da                    fstp    st(2)
  013B6C  d9 9c 24 e0 00 00 00     fstp    [esp+10Ch+var_2C]
  013B73  d9 9c 24 e4 00 00 00     fstp    [esp+10Ch+var_28]
  013B7A  80 3d d1 40 0e 00 00     cmp     byte_E40D1, 0
  013B81  74 22                    jz      short loc_13BA5
  013B83  8a 0d b5 24 0d 00        mov     cl, _currdrawmode; D:\SOURCE\PREY\engine.c
  013B89  fe c1                    inc     cl
  013B8B  88 0d b5 24 0d 00        mov     _currdrawmode, cl; D:\SOURCE\PREY\engine.c
  013B91  80 f9 03                 cmp     cl, 3
  013B94  75 07                    jnz     short loc_13B9D
  013B96  30 c0                    xor     al, al
  013B98  a2 b5 24 0d 00           mov     _currdrawmode, al; D:\SOURCE\PREY\engine.c
  013B9D  30 e4                    xor     ah, ah
  013B9F  88 25 d1 40 0e 00        mov     byte_E40D1, ah
  013BA5  80 3d e6 40 0e 00 00     cmp     byte_E40E6, 0
  013BAC  74 2c                    jz      short loc_13BDA
  013BAE  80 35 14 26 04 00 01     xor     byte ptr _autolevel, 1; D:\SOURCE\PREY\input.c
  013BB5  83 3d 14 26 04 00 00     cmp     _autolevel, 0; D:\SOURCE\PREY\input.c
  013BBC  74 07                    jz      short loc_13BC5
  013BBE  68 50 01 04 00           push    (offset aAutoLevelingOn+1); "auto leveling on\n"
  013BC3  eb 05                    jmp     short loc_13BCA
  013BC5  68 64 01 04 00           push    (offset aAutoLevelingOf+2); "auto leveling off\n"
  013BCA  e8 9d 3d 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  013BCF  83 c4 04                 add     esp, 4
  013BD2  30 db                    xor     bl, bl
  013BD4  88 1d e6 40 0e 00        mov     byte_E40E6, bl
  013BDA  80 3d e2 40 0e 00 00     cmp     byte_E40E2, 0
  013BE1  74 2c                    jz      short loc_13C0F
  013BE3  80 35 18 26 04 00 01     xor     byte ptr _gravity, 1; D:\SOURCE\PREY\input.c
  013BEA  83 3d 18 26 04 00 00     cmp     _gravity, 0; D:\SOURCE\PREY\input.c
  013BF1  74 07                    jz      short loc_13BFA
  013BF3  68 78 01 04 00           push    (offset aGravityOn+1); "gravity on\n"
  013BF8  eb 05                    jmp     short loc_13BFF
  013BFA  68 84 01 04 00           push    offset aGravityOff; "gravity off\n"
  013BFF  e8 68 3d 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  013C04  83 c4 04                 add     esp, 4
  013C07  30 ed                    xor     ch, ch
  013C09  88 2d e2 40 0e 00        mov     byte_E40E2, ch
  013C0F  80 3d e1 40 0e 00 00     cmp     byte_E40E1, 0
  013C16  74 6f                    jz      short loc_13C87
  013C18  80 3d f3 40 0e 00 00     cmp     byte_E40F3, 0
  013C1F  74 1e                    jz      short loc_13C3F
  013C21  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  013C28  d9 80 84 00 00 00        fld     dword ptr [eax+84h]
  013C2E  dc 05 d2 01 04 00        fadd    dbl_401D2
  013C34  d9 98 84 00 00 00        fstp    dword ptr [eax+84h]
  013C3A  e9 7a 00 00 00           jmp     loc_13CB9
  013C3F  80 3d f4 40 0e 00 00     cmp     byte_E40F4, 0
  013C46  0f 84 6d 00 00 00        jz      loc_13CB9
  013C4C  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  013C53  d9 80 84 00 00 00        fld     dword ptr [eax+84h]
  013C59  d9 c0                    fld     st
  013C5B  dc 05 c6 01 04 00        fadd    dbl_401C6
  013C61  dd d9                    fstp    st(1)
  013C63  d9 90 84 00 00 00        fst     dword ptr [eax+84h]
  013C69  d8 1d ce 01 04 00        fcomp   flt_401CE
  013C6F  df e0                    fnstsw  ax
  013C71  9e                       sahf
  013C72  76 45                    jbe     short loc_13CB9
  013C74  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  013C7B  c7 80 84 00 00 00 00 00 c8 42 mov     dword ptr [eax+84h], 42C80000h
  013C85  eb 32                    jmp     short loc_13CB9
  013C87  80 3d f3 40 0e 00 00     cmp     byte_E40F3, 0
  013C8E  74 12                    jz      short loc_13CA2
  013C90  d9 84 24 00 01 00 00     fld     [esp+10Ch+var_C]
  013C97  d9 e0                    fchs
  013C99  d9 9c 24 e8 00 00 00     fstp    [esp+10Ch+var_24]
  013CA0  eb 17                    jmp     short loc_13CB9
  013CA2  80 3d f4 40 0e 00 00     cmp     byte_E40F4, 0
  013CA9  74 0e                    jz      short loc_13CB9
  013CAB  8b 84 24 00 01 00 00     mov     eax, [esp+10Ch+var_C]
  013CB2  89 84 24 e8 00 00 00     mov     [esp+10Ch+var_24], eax
  013CB9  80 3d ce 40 0e 00 00     cmp     byte_E40CE, 0
  013CC0  0f 84 1c 01 00 00        jz      loc_13DE2
  013CC6  8d bc 24 b8 00 00 00     lea     edi, [esp+10Ch+var_54]
  013CCD  be f0 36 01 00           mov     esi, offset aPrey; "prey"
  013CD2  a5                       movsd
  013CD3  a5                       movsd
  013CD4  a5                       movsd
  013CD5  66 a5                    movsw
  013CD7  a4                       movsb
  013CD8  8d bc 24 98 00 00 00     lea     edi, [esp+10Ch+var_74]
  013CDF  be ff 36 01 00           mov     esi, offset aLbm; ".lbm"
  013CE4  31 d2                    xor     edx, edx
  013CE6  a5                       movsd
  013CE7  a5                       movsd
  013CE8  a5                       movsd
  013CE9  66 a5                    movsw
  013CEB  a4                       movsb
  013CEC  8d b4 24 b8 00 00 00     lea     esi, [esp+10Ch+var_54]
  013CF3  89 e7                    mov     edi, esp
  013CF5  57                       push    edi
  013CF6  8a 06                    mov     al, [esi]
  013CF8  88 07                    mov     [edi], al
  013CFA  3c 00                    cmp     al, 0
  013CFC  74 10                    jz      short loc_13D0E
  013CFE  8a 46 01                 mov     al, [esi+1]
  013D01  83 c6 02                 add     esi, 2
  013D04  88 47 01                 mov     [edi+1], al
  013D07  83 c7 02                 add     edi, 2
  013D0A  3c 00                    cmp     al, 0
  013D0C  75 e8                    jnz     short loc_13CF6
  013D0E  5f                       pop     edi
  013D0F  52                       push    edx
  013D10  68 94 01 04 00           push    (offset aLd+3); "%ld"
  013D15  8d 84 24 b0 00 00 00     lea     eax, [esp+114h+var_64]
  013D1C  50                       push    eax
  013D1D  e8 f9 b3 00 00           call    sprintf_; sprintf
  013D22  83 c4 0c                 add     esp, 0Ch
  013D25  8d b4 24 a8 00 00 00     lea     esi, [esp+10Ch+var_64]
  013D2C  89 e7                    mov     edi, esp
  013D2E  57                       push    edi
  013D2F  2b c9                    sub     ecx, ecx
  013D31  49                       dec     ecx
  013D32  b0 00                    mov     al, 0
  013D34  f2 ae                    repne scasb
  013D36  4f                       dec     edi
  013D37  8a 06                    mov     al, [esi]
  013D39  88 07                    mov     [edi], al
  013D3B  3c 00                    cmp     al, 0
  013D3D  74 10                    jz      short loc_13D4F
  013D3F  8a 46 01                 mov     al, [esi+1]
  013D42  83 c6 02                 add     esi, 2
  013D45  88 47 01                 mov     [edi+1], al
  013D48  83 c7 02                 add     edi, 2
  013D4B  3c 00                    cmp     al, 0
  013D4D  75 e8                    jnz     short loc_13D37
  013D4F  5f                       pop     edi
  013D50  8d b4 24 98 00 00 00     lea     esi, [esp+10Ch+var_74]
  013D57  89 e7                    mov     edi, esp
  013D59  57                       push    edi
  013D5A  2b c9                    sub     ecx, ecx
  013D5C  49                       dec     ecx
  013D5D  b0 00                    mov     al, 0
  013D5F  f2 ae                    repne scasb
  013D61  4f                       dec     edi
  013D62  8a 06                    mov     al, [esi]
  013D64  88 07                    mov     [edi], al
  013D66  3c 00                    cmp     al, 0
  013D68  74 10                    jz      short loc_13D7A
  013D6A  8a 46 01                 mov     al, [esi+1]
  013D6D  83 c6 02                 add     esi, 2
  013D70  88 47 01                 mov     [edi+1], al
  013D73  83 c7 02                 add     edi, 2
  013D76  3c 00                    cmp     al, 0
  013D78  75 e8                    jnz     short loc_13D62
  013D7A  5f                       pop     edi
  013D7B  89 e0                    mov     eax, esp
  013D7D  e8 ea 99 00 00           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  013D82  85 c0                    test    eax, eax
  013D84  74 0d                    jz      short loc_13D93
  013D86  42                       inc     edx
  013D87  81 fa e8 03 00 00        cmp     edx, 3E8h
  013D8D  0f 8c 59 ff ff ff        jl      loc_13CEC
  013D93  30 c9                    xor     cl, cl
  013D95  88 0d ce 40 0e 00        mov     byte_E40CE, cl
  013D9B  b8 80 38 01 00           mov     eax, offset loc_13880
  013DA0  b9 40 01 00 00           mov     ecx, 140h
  013DA5  e8 aa 81 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  013DAA  68 c8 00 00 00           push    0C8h
  013DAF  8b 1d 10 3d 0d 00        mov     ebx, _Palette; D:\SOURCE\PREY\preymain.c
  013DB5  89 c6                    mov     esi, eax
  013DB7  a1 ac 24 0d 00           mov     eax, _display_buffer; D:\SOURCE\PREY\engine.c
  013DBC  89 f2                    mov     edx, esi
  013DBE  e8 c1 b8 00 00           call    SaveLBM_; P:\LIBMACT\lbmlib.c
  013DC3  89 c3                    mov     ebx, eax
  013DC5  89 f2                    mov     edx, esi
  013DC7  89 e0                    mov     eax, esp
  013DC9  e8 ce 9a 00 00           call    SaveFile_; P:\LIBMACT\file_lib.c
  013DCE  89 f0                    mov     eax, esi
  013DD0  e8 c7 81 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  013DD5  68 98 01 04 00           push    offset aScreenSaved; "screen saved\n"
  013DDA  e8 90 91 00 00           call    printf_; printf
  013DDF  83 c4 04                 add     esp, 4
  013DE2  8d 9c 24 d4 00 00 00     lea     ebx, [esp+10Ch+var_38]
  013DE9  8d 94 24 e0 00 00 00     lea     edx, [esp+10Ch+var_2C]
  013DF0  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  013DF7  e8 08 60 00 00           call    UpdateCamera_; D:\SOURCE\PREY\actor.c
  013DFC  83 3d 14 26 04 00 00     cmp     _autolevel, 0; D:\SOURCE\PREY\input.c
  013E03  74 1a                    jz      short loc_13E1F
  013E05  f7 84 24 e0 00 00 00 ff ff ff 7f test    [esp+10Ch+var_2C], 7FFFFFFFh
  013E10  75 0d                    jnz     short loc_13E1F
  013E12  f7 84 24 e8 00 00 00 ff ff ff 7f test    [esp+10Ch+var_24], 7FFFFFFFh
  013E1D  74 09                    jz      short loc_13E28
  013E1F  f6 05 4c 43 0e 00 01     test    byte ptr _CONTROL_ButtonState1, 1; P:\LIBMACT\control.c
  013E26  74 0c                    jz      short loc_13E34
  013E28  8b 84 24 08 01 00 00     mov     eax, [esp+10Ch+var_4]
  013E2F  e8 dc f8 ff ff           call    CorrectCamera_; D:\SOURCE\PREY\input.c
  013E34  89 ec                    mov     esp, ebp
  013E36  5d                       pop     ebp
  013E37  5f                       pop     edi
  013E38  5e                       pop     esi
  013E39  59                       pop     ecx
  013E3A  5b                       pop     ebx
  013E3B  c3                       retn
  013E3C  00 00 00 00              align 10h
