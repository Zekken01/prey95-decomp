
CLI_RecordCommand_:  ; 17AE0
  017AE0  53                       push    ebx
  017AE1  51                       push    ecx
  017AE2  52                       push    edx
  017AE3  56                       push    esi
  017AE4  57                       push    edi
  017AE5  55                       push    ebp
  017AE6  8b 0d 90 26 04 00        mov     ecx, _linecounter; D:\SOURCE\PREY\cli_util.c
  017AEC  8b 50 14                 mov     edx, [eax+14h]
  017AEF  8b 98 a0 00 00 00        mov     ebx, [eax+0A0h]
  017AF5  89 50 04                 mov     [eax+4], edx
  017AF8  31 d2                    xor     edx, edx
  017AFA  8b 70 08                 mov     esi, [eax+8]
  017AFD  8a 13                    mov     dl, [ebx]
  017AFF  8b 78 20                 mov     edi, [eax+20h]
  017B02  8d 1c 55 00 00 00 00     lea     ebx, ds:0[edx*2]
  017B09  41                       inc     ecx
  017B0A  01 f3                    add     ebx, esi
  017B0C  89 0d 90 26 04 00        mov     _linecounter, ecx; D:\SOURCE\PREY\cli_util.c
  017B12  39 fb                    cmp     ebx, edi
  017B14  7e 07                    jle     short loc_17B1D
  017B16  e8 2d 0e 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  017B1B  eb 06                    jmp     short loc_17B23
  017B1D  8d 2c 16                 lea     ebp, [esi+edx]
  017B20  89 68 08                 mov     [eax+8], ebp
  017B23  83 3d 38 26 04 00 00     cmp     _demorecording, 0; D:\SOURCE\PREY\preymain.c
  017B2A  75 09                    jnz     short loc_17B35
  017B2C  83 3d 3c 26 04 00 00     cmp     _demoplayback, 0; D:\SOURCE\PREY\preymain.c
  017B33  74 0a                    jz      short loc_17B3F
  017B35  a1 60 40 0d 00           mov     eax, _demobuffer; D:\SOURCE\PREY\cli_util.c
  017B3A  e8 5d 44 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017B3F  bb 01 00 00 00           mov     ebx, 1
  017B44  b8 e0 93 04 00           mov     eax, offset unk_493E0
  017B49  31 c9                    xor     ecx, ecx
  017B4B  89 1d 38 26 04 00        mov     _demorecording, ebx; D:\SOURCE\PREY\preymain.c
  017B51  89 0d 3c 26 04 00        mov     _demoplayback, ecx; D:\SOURCE\PREY\preymain.c
  017B57  e8 f8 43 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  017B5C  a3 60 40 0d 00           mov     _demobuffer, eax; D:\SOURCE\PREY\cli_util.c
  017B61  a3 14 3d 0d 00           mov     _demoptr, eax; D:\SOURCE\PREY\preymain.c
  017B66  05 df 93 04 00           add     eax, offset unk_493DF
  017B6B  a3 1c 3d 0d 00           mov     _demoend, eax; D:\SOURCE\PREY\preymain.c
  017B70  5d                       pop     ebp
  017B71  5f                       pop     edi
  017B72  5e                       pop     esi
  017B73  5a                       pop     edx
  017B74  59                       pop     ecx
  017B75  5b                       pop     ebx
  017B76  c3                       retn
  017B77  90                       nop

CLI_SaveCommand_:  ; 17B78
  017B78  53                       push    ebx
  017B79  51                       push    ecx
  017B7A  52                       push    edx
  017B7B  56                       push    esi
  017B7C  57                       push    edi
  017B7D  55                       push    ebp
  017B7E  89 c5                    mov     ebp, eax
  017B80  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  017B86  8b 40 14                 mov     eax, [eax+14h]
  017B89  89 45 04                 mov     [ebp+4], eax
  017B8C  8a 12                    mov     dl, [edx]
  017B8E  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  017B94  81 e2 ff 00 00 00        and     edx, 0FFh
  017B9A  8b 4d 08                 mov     ecx, [ebp+8]
  017B9D  8b 75 20                 mov     esi, [ebp+20h]
  017BA0  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  017BA7  43                       inc     ebx
  017BA8  01 c8                    add     eax, ecx
  017BAA  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  017BB0  39 f0                    cmp     eax, esi
  017BB2  7e 09                    jle     short loc_17BBD
  017BB4  89 e8                    mov     eax, ebp
  017BB6  e8 8d 0d 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  017BBB  eb 06                    jmp     short loc_17BC3
  017BBD  8d 3c 11                 lea     edi, [ecx+edx]
  017BC0  89 7d 08                 mov     [ebp+8], edi
  017BC3  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  017BC8  31 d2                    xor     edx, edx
  017BCA  e8 8d 7e 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  017BCF  85 c0                    test    eax, eax
  017BD1  0f 84 77 00 00 00        jz      loc_17C4E
  017BD7  be f0 05 04 00           mov     esi, (offset aMarDmo+3); ".dmo"
  017BDC  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  017BE1  31 d2                    xor     edx, edx
  017BE3  bf 30 48 0e 00           mov     edi, offset _token; P:\LIBMACT\tokenlib.c
  017BE8  e8 f3 7f 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  017BED  57                       push    edi
  017BEE  2b c9                    sub     ecx, ecx
  017BF0  49                       dec     ecx
  017BF1  b0 00                    mov     al, 0
  017BF3  f2 ae                    repne scasb
  017BF5  4f                       dec     edi
  017BF6  8a 06                    mov     al, [esi]
  017BF8  88 07                    mov     [edi], al
  017BFA  3c 00                    cmp     al, 0
  017BFC  74 10                    jz      short loc_17C0E
  017BFE  8a 46 01                 mov     al, [esi+1]
  017C01  83 c6 02                 add     esi, 2
  017C04  88 47 01                 mov     [edi+1], al
  017C07  83 c7 02                 add     edi, 2
  017C0A  3c 00                    cmp     al, 0
  017C0C  75 e8                    jnz     short loc_17BF6
  017C0E  5f                       pop     edi
  017C0F  83 3d 38 26 04 00 00     cmp     _demorecording, 0; D:\SOURCE\PREY\preymain.c
  017C16  74 2f                    jz      short loc_17C47
  017C18  31 d2                    xor     edx, edx
  017C1A  8b 1d 60 40 0d 00        mov     ebx, _demobuffer; D:\SOURCE\PREY\cli_util.c
  017C20  89 15 38 26 04 00        mov     _demorecording, edx; D:\SOURCE\PREY\preymain.c
  017C26  8b 15 14 3d 0d 00        mov     edx, _demoptr; D:\SOURCE\PREY\preymain.c
  017C2C  29 da                    sub     edx, ebx
  017C2E  89 d8                    mov     eax, ebx
  017C30  89 d3                    mov     ebx, edx
  017C32  89 c2                    mov     edx, eax
  017C34  89 f8                    mov     eax, edi
  017C36  e8 61 5c 00 00           call    SaveFile_; P:\LIBMACT\file_lib.c
  017C3B  a1 60 40 0d 00           mov     eax, _demobuffer; D:\SOURCE\PREY\cli_util.c
  017C40  e8 57 43 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017C45  eb 1b                    jmp     short loc_17C62
  017C47  bb f8 05 04 00           mov     ebx, (offset a4saveNoDemoRec+3); "\\4SAVE: No demo recorded\n"
  017C4C  eb 05                    jmp     short loc_17C53
  017C4E  bb 14 06 04 00           mov     ebx, (offset a324saveNoFilen+2); "\\4SAVE: No filename specified\n"
  017C53  89 ea                    mov     edx, ebp
  017C55  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  017C5B  31 c9                    xor     ecx, ecx
  017C5D  e8 aa 0d 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  017C62  5d                       pop     ebp
  017C63  5f                       pop     edi
  017C64  5e                       pop     esi
  017C65  5a                       pop     edx
  017C66  59                       pop     ecx
  017C67  5b                       pop     ebx
  017C68  c3                       retn
  017C69  8d 40 00                 lea     eax, [eax+0]

CLI_PlayCommand_:  ; 17C6C
  017C6C  53                       push    ebx
  017C6D  51                       push    ecx
  017C6E  52                       push    edx
  017C6F  56                       push    esi
  017C70  57                       push    edi
  017C71  55                       push    ebp
  017C72  89 c5                    mov     ebp, eax
  017C74  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  017C7A  8b 40 14                 mov     eax, [eax+14h]
  017C7D  89 45 04                 mov     [ebp+4], eax
  017C80  8a 12                    mov     dl, [edx]
  017C82  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  017C88  81 e2 ff 00 00 00        and     edx, 0FFh
  017C8E  8b 4d 08                 mov     ecx, [ebp+8]
  017C91  8b 75 20                 mov     esi, [ebp+20h]
  017C94  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  017C9B  43                       inc     ebx
  017C9C  01 c8                    add     eax, ecx
  017C9E  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  017CA4  39 f0                    cmp     eax, esi
  017CA6  7e 09                    jle     short loc_17CB1
  017CA8  89 e8                    mov     eax, ebp
  017CAA  e8 99 0c 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  017CAF  eb 06                    jmp     short loc_17CB7
  017CB1  8d 3c 11                 lea     edi, [ecx+edx]
  017CB4  89 7d 08                 mov     [ebp+8], edi
  017CB7  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  017CBC  31 d2                    xor     edx, edx
  017CBE  e8 99 7d 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  017CC3  85 c0                    test    eax, eax
  017CC5  0f 84 9e 00 00 00        jz      loc_17D69
  017CCB  be f0 05 04 00           mov     esi, (offset aMarDmo+3); ".dmo"
  017CD0  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  017CD5  31 d2                    xor     edx, edx
  017CD7  bf 30 48 0e 00           mov     edi, offset _token; P:\LIBMACT\tokenlib.c
  017CDC  e8 ff 7e 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  017CE1  57                       push    edi
  017CE2  2b c9                    sub     ecx, ecx
  017CE4  49                       dec     ecx
  017CE5  b0 00                    mov     al, 0
  017CE7  f2 ae                    repne scasb
  017CE9  4f                       dec     edi
  017CEA  8a 06                    mov     al, [esi]
  017CEC  88 07                    mov     [edi], al
  017CEE  3c 00                    cmp     al, 0
  017CF0  74 10                    jz      short loc_17D02
  017CF2  8a 46 01                 mov     al, [esi+1]
  017CF5  83 c6 02                 add     esi, 2
  017CF8  88 47 01                 mov     [edi+1], al
  017CFB  83 c7 02                 add     edi, 2
  017CFE  3c 00                    cmp     al, 0
  017D00  75 e8                    jnz     short loc_17CEA
  017D02  5f                       pop     edi
  017D03  89 f8                    mov     eax, edi
  017D05  e8 62 5a 00 00           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  017D0A  85 c0                    test    eax, eax
  017D0C  74 54                    jz      short loc_17D62
  017D0E  83 3d 38 26 04 00 00     cmp     _demorecording, 0; D:\SOURCE\PREY\preymain.c
  017D15  75 09                    jnz     short loc_17D20
  017D17  83 3d 3c 26 04 00 00     cmp     _demoplayback, 0; D:\SOURCE\PREY\preymain.c
  017D1E  74 0a                    jz      short loc_17D2A
  017D20  a1 60 40 0d 00           mov     eax, _demobuffer; D:\SOURCE\PREY\cli_util.c
  017D25  e8 72 42 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017D2A  bb 01 00 00 00           mov     ebx, 1
  017D2F  31 d2                    xor     edx, edx
  017D31  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  017D36  89 15 38 26 04 00        mov     _demorecording, edx; D:\SOURCE\PREY\preymain.c
  017D3C  ba 60 40 0d 00           mov     edx, offset _demobuffer; D:\SOURCE\PREY\cli_util.c
  017D41  89 1d 3c 26 04 00        mov     _demoplayback, ebx; D:\SOURCE\PREY\preymain.c
  017D47  e8 1c 5b 00 00           call    LoadFile_; P:\LIBMACT\file_lib.c
  017D4C  8b 15 60 40 0d 00        mov     edx, _demobuffer; D:\SOURCE\PREY\cli_util.c
  017D52  89 15 14 3d 0d 00        mov     _demoptr, edx; D:\SOURCE\PREY\preymain.c
  017D58  01 c2                    add     edx, eax
  017D5A  89 15 1c 3d 0d 00        mov     _demoend, edx; D:\SOURCE\PREY\preymain.c
  017D60  eb 1b                    jmp     short loc_17D7D
  017D62  bb 34 06 04 00           mov     ebx, (offset aI4playNoDemoFo+1); "\\4PLAY: No demo found\n"
  017D67  eb 05                    jmp     short loc_17D6E
  017D69  bb 4c 06 04 00           mov     ebx, (offset a4playNoFilenam+1); "\\4PLAY: No filename specified\n"
  017D6E  89 ea                    mov     edx, ebp
  017D70  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  017D76  31 c9                    xor     ecx, ecx
  017D78  e8 8f 0c 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  017D7D  5d                       pop     ebp
  017D7E  5f                       pop     edi
  017D7F  5e                       pop     esi
  017D80  5a                       pop     edx
  017D81  59                       pop     ecx
  017D82  5b                       pop     ebx
  017D83  c3                       retn
  017D84  13 7e 01 00 31 7e 01 00 13 7e 01 00 45 7e 01 00 dd offset loc_17E13; jump table for switch statement

CLIUTIL_ReadVariables_:  ; 17D94
  017D94  53                       push    ebx
  017D95  51                       push    ecx
  017D96  56                       push    esi
  017D97  57                       push    edi
  017D98  55                       push    ebp
  017D99  89 e5                    mov     ebp, esp
  017D9B  83 ec 10                 sub     esp, 10h
  017D9E  83 e4 f8                 and     esp, 0FFFFFFF8h
  017DA1  89 c7                    mov     edi, eax
  017DA3  89 14 24                 mov     [esp+10h+var_10], edx
  017DA6  8b 04 24                 mov     eax, [esp+10h+var_10]
  017DA9  8b 1c 24                 mov     ebx, [esp+10h+var_10]
  017DAC  8b 40 14                 mov     eax, [eax+14h]
  017DAF  8b 92 a0 00 00 00        mov     edx, [edx+0A0h]
  017DB5  89 43 04                 mov     [ebx+4], eax
  017DB8  8a 12                    mov     dl, [edx]
  017DBA  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  017DC0  43                       inc     ebx
  017DC1  81 e2 ff 00 00 00        and     edx, 0FFh
  017DC7  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  017DCD  8b 1c 24                 mov     ebx, [esp+10h+var_10]
  017DD0  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  017DD7  8b 4b 08                 mov     ecx, [ebx+8]
  017DDA  8b 73 20                 mov     esi, [ebx+20h]
  017DDD  01 c8                    add     eax, ecx
  017DDF  39 f0                    cmp     eax, esi
  017DE1  7e 09                    jle     short loc_17DEC
  017DE3  89 d8                    mov     eax, ebx
  017DE5  e8 5e 0b 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  017DEA  eb 08                    jmp     short loc_17DF4
  017DEC  89 d8                    mov     eax, ebx
  017DEE  8d 1c 11                 lea     ebx, [ecx+edx]
  017DF1  89 58 08                 mov     [eax+8], ebx
  017DF4  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  017DF9  8b 70 0c                 mov     esi, [eax+0Ch]
  017DFC  39 c6                    cmp     esi, eax
  017DFE  0f 84 91 00 00 00        jz      loc_17E95
  017E04  8b 06                    mov     eax, [esi]
  017E06  83 f8 03                 cmp     eax, 3; switch 4 cases
  017E09  77 5f                    ja      short def_17E0B; jumptable 00017E0B default case
  017E0B  2e ff 24 85 84 7d 01 00  jmp     cs:jpt_17E0B[eax*4]; switch jump
  017E13  8d 4c 24 04              lea     ecx, [esp+10h+var_C]; jumptable 00017E0B cases 0,2
  017E17  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); "CLISETUP"
  017E1C  89 f8                    mov     eax, edi
  017E1E  8b 5e 04                 mov     ebx, [esi+4]
  017E21  e8 da 9e 00 00           call    SCRIPT_GetNumber_; P:\LIBMACT\scriplib.c
  017E26  8b 5e 08                 mov     ebx, [esi+8]
  017E29  8b 44 24 04              mov     eax, [esp+10h+var_C]
  017E2D  89 03                    mov     [ebx], eax
  017E2F  eb 49                    jmp     short loc_17E7A
  017E31  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); jumptable 00017E0B case 1
  017E36  89 f8                    mov     eax, edi
  017E38  8b 4e 08                 mov     ecx, [esi+8]
  017E3B  8b 5e 04                 mov     ebx, [esi+4]
  017E3E  e8 35 9d 00 00           call    SCRIPT_GetString_; P:\LIBMACT\scriplib.c
  017E43  eb 35                    jmp     short loc_17E7A
  017E45  8d 4c 24 08              lea     ecx, [esp+10h+var_8]; jumptable 00017E0B case 3
  017E49  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); "CLISETUP"
  017E4E  89 f8                    mov     eax, edi
  017E50  8b 5e 04                 mov     ebx, [esi+4]
  017E53  e8 f0 9e 00 00           call    SCRIPT_GetDouble_; P:\LIBMACT\scriplib.c
  017E58  8b 5e 08                 mov     ebx, [esi+8]
  017E5B  8b 44 24 08              mov     eax, [esp+10h+var_8]
  017E5F  89 03                    mov     [ebx], eax
  017E61  8b 44 24 0c              mov     eax, [esp+10h+var_4]
  017E65  89 43 04                 mov     [ebx+4], eax
  017E68  eb 10                    jmp     short loc_17E7A
  017E6A  8b 06                    mov     eax, [esi]; jumptable 00017E0B default case
  017E6C  50                       push    eax
  017E6D  68 78 06 04 00           push    (offset aHelcliutilRead+3); "CLIUTIL_ReadVariables: Unknown variable"...
  017E72  e8 bd 3d 00 00           call    Error_; P:\LIBMACT\util_lib.c
  017E77  83 c4 08                 add     esp, 8
  017E7A  8b 04 24                 mov     eax, [esp+10h+var_10]
  017E7D  89 f2                    mov     edx, esi
  017E7F  e8 c4 01 00 00           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  017E84  8b 0d 64 40 0d 00        mov     ecx, _vars; D:\SOURCE\PREY\cli_util.c
  017E8A  8b 76 0c                 mov     esi, [esi+0Ch]
  017E8D  39 ce                    cmp     esi, ecx
  017E8F  0f 85 6f ff ff ff        jnz     loc_17E04
  017E95  89 ec                    mov     esp, ebp
  017E97  5d                       pop     ebp
  017E98  5f                       pop     edi
  017E99  5e                       pop     esi
  017E9A  59                       pop     ecx
  017E9B  5b                       pop     ebx
  017E9C  c3                       retn
  017E9D  8d 40 00                 lea     eax, [eax+0]
  017EA0  d8 7e 01 00 f2 7e 01 00 d8 7e 01 00 06 7f 01 00 dd offset loc_17ED8; jump table for switch statement

CLIUTIL_WriteVariables_:  ; 17EB0
  017EB0  53                       push    ebx
  017EB1  51                       push    ecx
  017EB2  52                       push    edx
  017EB3  56                       push    esi
  017EB4  57                       push    edi
  017EB5  55                       push    ebp
  017EB6  89 c7                    mov     edi, eax
  017EB8  8b 1d 64 40 0d 00        mov     ebx, _vars; D:\SOURCE\PREY\cli_util.c
  017EBE  8b 73 0c                 mov     esi, [ebx+0Ch]
  017EC1  39 de                    cmp     esi, ebx
  017EC3  0f 84 77 00 00 00        jz      loc_17F40
  017EC9  8b 1e                    mov     ebx, [esi]
  017ECB  83 fb 03                 cmp     ebx, 3; switch 4 cases
  017ECE  77 53                    ja      short def_17ED0; jumptable 00017ED0 default case
  017ED0  2e ff 24 9d a0 7e 01 00  jmp     cs:jpt_17ED0[ebx*4]; switch jump
  017ED8  6a 00                    push    0; jumptable 00017ED0 cases 0,2
  017EDA  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); "CLISETUP"
  017EDF  89 f8                    mov     eax, edi
  017EE1  8b 4e 08                 mov     ecx, [esi+8]
  017EE4  6a 00                    push    0
  017EE6  8b 5e 04                 mov     ebx, [esi+4]
  017EE9  8b 09                    mov     ecx, [ecx]
  017EEB  e8 e8 9f 00 00           call    SCRIPT_PutNumber_; P:\LIBMACT\scriplib.c
  017EF0  eb 41                    jmp     short loc_17F33
  017EF2  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); jumptable 00017ED0 case 1
  017EF7  89 f8                    mov     eax, edi
  017EF9  8b 4e 08                 mov     ecx, [esi+8]
  017EFC  8b 5e 04                 mov     ebx, [esi+4]
  017EFF  e8 70 9f 00 00           call    SCRIPT_PutString_; P:\LIBMACT\scriplib.c
  017F04  eb 2d                    jmp     short loc_17F33
  017F06  8b 5e 08                 mov     ebx, [esi+8]; jumptable 00017ED0 case 3
  017F09  6a 00                    push    0
  017F0B  8b 4b 04                 mov     ecx, [ebx+4]
  017F0E  51                       push    ecx
  017F0F  8b 2b                    mov     ebp, [ebx]
  017F11  ba 6c 06 04 00           mov     edx, (offset aTclisetup+1); "CLISETUP"
  017F16  55                       push    ebp
  017F17  89 f8                    mov     eax, edi
  017F19  8b 5e 04                 mov     ebx, [esi+4]
  017F1C  e8 13 a0 00 00           call    SCRIPT_PutDouble_; P:\LIBMACT\scriplib.c
  017F21  eb 10                    jmp     short loc_17F33
  017F23  8b 1e                    mov     ebx, [esi]; jumptable 00017ED0 default case
  017F25  53                       push    ebx
  017F26  68 ac 06 04 00           push    (offset aECliutilWritev+2); "CLIUTIL_WriteVariable: Unknown variable"...
  017F2B  e8 04 3d 00 00           call    Error_; P:\LIBMACT\util_lib.c
  017F30  83 c4 08                 add     esp, 8
  017F33  8b 15 64 40 0d 00        mov     edx, _vars; D:\SOURCE\PREY\cli_util.c
  017F39  8b 76 0c                 mov     esi, [esi+0Ch]
  017F3C  39 d6                    cmp     esi, edx
  017F3E  75 89                    jnz     short loc_17EC9
  017F40  5d                       pop     ebp
  017F41  5f                       pop     edi
  017F42  5e                       pop     esi
  017F43  5a                       pop     edx
  017F44  59                       pop     ecx
  017F45  5b                       pop     ebx
  017F46  c3                       retn
  017F47  90                       nop

CLI_Enable_:  ; 17F48
  017F48  c7 05 94 26 04 00 01 00 00 00 mov     _cliactive, 1; D:\SOURCE\PREY\cli_util.c
  017F52  c3                       retn
  017F53  90                       nop

CLI_Disable_:  ; 17F54
  017F54  52                       push    edx
  017F55  31 d2                    xor     edx, edx
  017F57  89 15 94 26 04 00        mov     _cliactive, edx; D:\SOURCE\PREY\cli_util.c
  017F5D  5a                       pop     edx
  017F5E  c3                       retn
  017F5F  90                       nop

CLI_Active_:  ; 17F60
  017F60  a1 94 26 04 00           mov     eax, _cliactive; D:\SOURCE\PREY\cli_util.c
  017F65  c3                       retn
  017F66  8b c0                    mov     eax, eax

CLI_DeleteVariable_:  ; 17F68
  017F68  53                       push    ebx
  017F69  52                       push    edx
  017F6A  89 c2                    mov     edx, eax
  017F6C  8b 58 10                 mov     ebx, [eax+10h]
  017F6F  8b 40 0c                 mov     eax, [eax+0Ch]
  017F72  89 43 0c                 mov     [ebx+0Ch], eax
  017F75  8b 5a 0c                 mov     ebx, [edx+0Ch]
  017F78  8b 42 10                 mov     eax, [edx+10h]
  017F7B  89 43 10                 mov     [ebx+10h], eax
  017F7E  89 52 0c                 mov     [edx+0Ch], edx
  017F81  8b 42 04                 mov     eax, [edx+4]
  017F84  89 52 10                 mov     [edx+10h], edx
  017F87  e8 10 40 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017F8C  89 d0                    mov     eax, edx
  017F8E  e8 09 40 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  017F93  5a                       pop     edx
  017F94  5b                       pop     ebx
  017F95  c3                       retn
  017F96  8b c0                    mov     eax, eax

CLI_AddVariable_:  ; 17F98
  017F98  51                       push    ecx
  017F99  56                       push    esi
  017F9A  57                       push    edi
  017F9B  89 c7                    mov     edi, eax
  017F9D  89 d6                    mov     esi, edx
  017F9F  b8 14 00 00 00           mov     eax, 14h
  017FA4  e8 ab 3f 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  017FA9  89 38                    mov     [eax], edi
  017FAB  89 f7                    mov     edi, esi
  017FAD  89 c2                    mov     edx, eax
  017FAF  29 c9                    sub     ecx, ecx
  017FB1  49                       dec     ecx
  017FB2  31 c0                    xor     eax, eax
  017FB4  f2 ae                    repne scasb
  017FB6  f7 d1                    not     ecx
  017FB8  49                       dec     ecx
  017FB9  8d 41 01                 lea     eax, [ecx+1]
  017FBC  e8 93 3f 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  017FC1  89 c7                    mov     edi, eax
  017FC3  89 42 04                 mov     [edx+4], eax
  017FC6  57                       push    edi
  017FC7  8a 06                    mov     al, [esi]
  017FC9  88 07                    mov     [edi], al
  017FCB  3c 00                    cmp     al, 0
  017FCD  74 10                    jz      short loc_17FDF
  017FCF  8a 46 01                 mov     al, [esi+1]
  017FD2  83 c6 02                 add     esi, 2
  017FD5  88 47 01                 mov     [edi+1], al
  017FD8  83 c7 02                 add     edi, 2
  017FDB  3c 00                    cmp     al, 0
  017FDD  75 e8                    jnz     short loc_17FC7
  017FDF  5f                       pop     edi
  017FE0  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  017FE5  89 5a 08                 mov     [edx+8], ebx
  017FE8  89 42 0c                 mov     [edx+0Ch], eax
  017FEB  89 c6                    mov     esi, eax
  017FED  8b 40 10                 mov     eax, [eax+10h]
  017FF0  89 42 10                 mov     [edx+10h], eax
  017FF3  8b 46 10                 mov     eax, [esi+10h]
  017FF6  89 50 0c                 mov     [eax+0Ch], edx
  017FF9  89 56 10                 mov     [esi+10h], edx
  017FFC  5f                       pop     edi
  017FFD  5e                       pop     esi
  017FFE  59                       pop     ecx
  017FFF  c3                       retn

CLI_GetVariable_:  ; 18000
  018000  53                       push    ebx
  018001  51                       push    ecx; s2
  018002  52                       push    edx; s1
  018003  89 c1                    mov     ecx, eax
  018005  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  01800A  8b 58 0c                 mov     ebx, [eax+0Ch]
  01800D  39 c3                    cmp     ebx, eax
  01800F  74 21                    jz      short loc_18032
  018011  89 c8                    mov     eax, ecx
  018013  8b 53 04                 mov     edx, [ebx+4]
  018016  e8 eb 9f 00 00           call    strcmpi_; stricmp
  01801B  85 c0                    test    eax, eax
  01801D  75 06                    jnz     short loc_18025
  01801F  89 d8                    mov     eax, ebx
  018021  5a                       pop     edx
  018022  59                       pop     ecx
  018023  5b                       pop     ebx
  018024  c3                       retn
  018025  8b 15 64 40 0d 00        mov     edx, _vars; D:\SOURCE\PREY\cli_util.c
  01802B  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  01802E  39 d3                    cmp     ebx, edx
  018030  75 df                    jnz     short loc_18011
  018032  31 c0                    xor     eax, eax
  018034  5a                       pop     edx
  018035  59                       pop     ecx
  018036  5b                       pop     ebx
  018037  c3                       retn
  018038  64 80 01 00 83 80 01 00 9f 80 01 00 d8 80 01 00 dd offset loc_18064; jump table for switch statement

CLI_PrintVariable_:  ; 18048
  018048  53                       push    ebx
  018049  51                       push    ecx
  01804A  56                       push    esi
  01804B  57                       push    edi
  01804C  55                       push    ebp
  01804D  89 c3                    mov     ebx, eax
  01804F  89 d0                    mov     eax, edx
  018051  8b 12                    mov     edx, [edx]
  018053  83 fa 03                 cmp     edx, 3; switch 4 cases
  018056  0f 87 9e 00 00 00        ja      def_1805C; jumptable 0001805C default case
  01805C  2e ff 24 95 38 80 01 00  jmp     cs:jpt_1805C[edx*4]; switch jump
  018064  8b 50 08                 mov     edx, [eax+8]; jumptable 0001805C case 0
  018067  8b 3a                    mov     edi, [edx]
  018069  57                       push    edi
  01806A  57                       push    edi
  01806B  8b 50 04                 mov     edx, [eax+4]
  01806E  52                       push    edx
  01806F  68 e0 06 04 00           push    offset a3SLd0xLx; "\\3%s = %ld (0x%lx)\n"
  018074  53                       push    ebx
  018075  e8 7a 16 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  01807A  83 c4 14                 add     esp, 14h
  01807D  5d                       pop     ebp
  01807E  5f                       pop     edi
  01807F  5e                       pop     esi
  018080  59                       pop     ecx
  018081  5b                       pop     ebx
  018082  c3                       retn
  018083  8b 48 08                 mov     ecx, [eax+8]; jumptable 0001805C case 1
  018086  51                       push    ecx
  018087  8b 70 04                 mov     esi, [eax+4]
  01808A  56                       push    esi
  01808B  68 f4 06 04 00           push    offset a3SS; "\\3%s = \"%s\"\n"
  018090  53                       push    ebx
  018091  e8 5e 16 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  018096  83 c4 10                 add     esp, 10h
  018099  5d                       pop     ebp
  01809A  5f                       pop     edi
  01809B  5e                       pop     esi
  01809C  59                       pop     ecx
  01809D  5b                       pop     ebx
  01809E  c3                       retn
  01809F  8b 50 08                 mov     edx, [eax+8]; jumptable 0001805C case 2
  0180A2  8b 12                    mov     edx, [edx]
  0180A4  85 d2                    test    edx, edx
  0180A6  74 18                    jz      short loc_180C0
  0180A8  8b 50 04                 mov     edx, [eax+4]
  0180AB  52                       push    edx
  0180AC  68 04 07 04 00           push    (offset aNo3STrue+3); "\\3%s = true\n"
  0180B1  53                       push    ebx
  0180B2  e8 3d 16 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  0180B7  83 c4 0c                 add     esp, 0Ch
  0180BA  5d                       pop     ebp
  0180BB  5f                       pop     edi
  0180BC  5e                       pop     esi
  0180BD  59                       pop     ecx
  0180BE  5b                       pop     ebx
  0180BF  c3                       retn
  0180C0  8b 68 04                 mov     ebp, [eax+4]
  0180C3  55                       push    ebp
  0180C4  68 14 07 04 00           push    (offset aIfi3SFalse+3); "\\3%s = false\n"
  0180C9  53                       push    ebx
  0180CA  e8 25 16 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  0180CF  83 c4 0c                 add     esp, 0Ch
  0180D2  5d                       pop     ebp
  0180D3  5f                       pop     edi
  0180D4  5e                       pop     esi
  0180D5  59                       pop     ecx
  0180D6  5b                       pop     ebx
  0180D7  c3                       retn
  0180D8  8b 50 08                 mov     edx, [eax+8]; jumptable 0001805C case 3
  0180DB  8b 4a 04                 mov     ecx, [edx+4]
  0180DE  51                       push    ecx
  0180DF  8b 32                    mov     esi, [edx]
  0180E1  56                       push    esi
  0180E2  8b 78 04                 mov     edi, [eax+4]
  0180E5  57                       push    edi
  0180E6  68 24 07 04 00           push    offset a3SF; "\\3%s = %f\n"
  0180EB  53                       push    ebx
  0180EC  e8 03 16 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  0180F1  83 c4 14                 add     esp, 14h
  0180F4  5d                       pop     ebp
  0180F5  5f                       pop     edi
  0180F6  5e                       pop     esi
  0180F7  59                       pop     ecx
  0180F8  5b                       pop     ebx
  0180F9  c3                       retn
  0180FA  8b 10                    mov     edx, [eax]; jumptable 0001805C default case
  0180FC  52                       push    edx
  0180FD  68 30 07 04 00           push    offset aCliPrintvariab; "CLI_PrintVariable: Unknown variable typ"...
  018102  e8 2d 3b 00 00           call    Error_; P:\LIBMACT\util_lib.c
  018107  83 c4 08                 add     esp, 8
  01810A  5d                       pop     ebp
  01810B  5f                       pop     edi
  01810C  5e                       pop     esi
  01810D  59                       pop     ecx
  01810E  5b                       pop     ebx
  01810F  c3                       retn
  018110  3d 81 01 00 85 81 01 00 b2 81 01 00 eb 81 01 00 dd offset loc_1813D; jump table for switch statement

CLI_SetVariable_:  ; 18120
  018120  51                       push    ecx
  018121  56                       push    esi
  018122  57                       push    edi; s2
  018123  55                       push    ebp; s1
  018124  89 c5                    mov     ebp, eax
  018126  89 d1                    mov     ecx, edx
  018128  89 d8                    mov     eax, ebx
  01812A  8b 12                    mov     edx, [edx]
  01812C  83 fa 03                 cmp     edx, 3; switch 4 cases
  01812F  0f 87 d0 00 00 00        ja      def_18135; jumptable 00018135 default case
  018135  2e ff 24 95 10 81 01 00  jmp     cs:jpt_18135[edx*4]; switch jump
  01813D  0f b6 3b                 movzx   edi, byte ptr [ebx]; jumptable 00018135 case 0
  018140  8b 51 08                 mov     edx, [ecx+8]
  018143  83 ff 30                 cmp     edi, 30h ; '0'
  018146  75 20                    jnz     short loc_18168
  018148  0f b6 7b 01              movzx   edi, byte ptr [ebx+1]
  01814C  83 ff 78                 cmp     edi, 78h ; 'x'
  01814F  75 17                    jnz     short loc_18168
  018151  52                       push    edx
  018152  68 60 07 04 00           push    (offset aELx+2); "%lx"
  018157  8d 43 02                 lea     eax, [ebx+2]
  01815A  50                       push    eax
  01815B  e8 33 9f 00 00           call    sscanf_; sscanf
  018160  83 c4 0c                 add     esp, 0Ch
  018163  e9 ad 00 00 00           jmp     loc_18215
  018168  52                       push    edx
  018169  68 64 07 04 00           push    offset aLd_0; "%ld"
  01816E  50                       push    eax
  01816F  e8 1f 9f 00 00           call    sscanf_; sscanf
  018174  83 c4 0c                 add     esp, 0Ch
  018177  89 ca                    mov     edx, ecx
  018179  89 e8                    mov     eax, ebp
  01817B  e8 c8 fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  018180  5d                       pop     ebp
  018181  5f                       pop     edi
  018182  5e                       pop     esi
  018183  59                       pop     ecx
  018184  c3                       retn
  018185  89 de                    mov     esi, ebx; jumptable 00018135 case 1
  018187  8b 79 08                 mov     edi, [ecx+8]
  01818A  57                       push    edi
  01818B  8a 06                    mov     al, [esi]
  01818D  88 07                    mov     [edi], al
  01818F  3c 00                    cmp     al, 0
  018191  74 10                    jz      short loc_181A3
  018193  8a 46 01                 mov     al, [esi+1]
  018196  83 c6 02                 add     esi, 2
  018199  88 47 01                 mov     [edi+1], al
  01819C  83 c7 02                 add     edi, 2
  01819F  3c 00                    cmp     al, 0
  0181A1  75 e8                    jnz     short loc_1818B
  0181A3  5f                       pop     edi
  0181A4  89 ca                    mov     edx, ecx
  0181A6  89 e8                    mov     eax, ebp
  0181A8  e8 9b fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  0181AD  5d                       pop     ebp
  0181AE  5f                       pop     edi
  0181AF  5e                       pop     esi
  0181B0  59                       pop     ecx
  0181B1  c3                       retn
  0181B2  ba 68 07 04 00           mov     edx, offset aTrue; jumptable 00018135 case 2
  0181B7  8b 79 08                 mov     edi, [ecx+8]
  0181BA  e8 47 9e 00 00           call    strcmpi_; stricmp
  0181BF  85 c0                    test    eax, eax
  0181C1  75 14                    jnz     short loc_181D7
  0181C3  c7 07 01 00 00 00        mov     dword ptr [edi], 1
  0181C9  89 ca                    mov     edx, ecx
  0181CB  89 e8                    mov     eax, ebp
  0181CD  e8 76 fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  0181D2  5d                       pop     ebp
  0181D3  5f                       pop     edi
  0181D4  5e                       pop     esi
  0181D5  59                       pop     ecx
  0181D6  c3                       retn
  0181D7  c7 07 00 00 00 00        mov     dword ptr [edi], 0
  0181DD  89 ca                    mov     edx, ecx
  0181DF  89 e8                    mov     eax, ebp
  0181E1  e8 62 fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  0181E6  5d                       pop     ebp
  0181E7  5f                       pop     edi
  0181E8  5e                       pop     esi
  0181E9  59                       pop     ecx
  0181EA  c3                       retn
  0181EB  31 d2                    xor     edx, edx; jumptable 00018135 case 3
  0181ED  8b 79 08                 mov     edi, [ecx+8]
  0181F0  e8 c5 7e 00 00           call    strtod_; strtod
  0181F5  dd 1f                    fstp    qword ptr [edi]
  0181F7  89 ca                    mov     edx, ecx
  0181F9  89 e8                    mov     eax, ebp
  0181FB  e8 48 fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  018200  5d                       pop     ebp
  018201  5f                       pop     edi
  018202  5e                       pop     esi
  018203  59                       pop     ecx
  018204  c3                       retn
  018205  8b 11                    mov     edx, [ecx]; jumptable 00018135 default case
  018207  52                       push    edx
  018208  68 70 07 04 00           push    (offset aLWcliSetvariab+3); "CLI_SetVariable: Unknown variable type "...
  01820D  e8 22 3a 00 00           call    Error_; P:\LIBMACT\util_lib.c
  018212  83 c4 08                 add     esp, 8
  018215  89 ca                    mov     edx, ecx
  018217  89 e8                    mov     eax, ebp
  018219  e8 2a fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  01821E  5d                       pop     ebp
  01821F  5f                       pop     edi
  018220  5e                       pop     esi
  018221  59                       pop     ecx
  018222  c3                       retn
  018223  90                       nop

CLI_PrintAll_:  ; 18224
  018224  53                       push    ebx
  018225  51                       push    ecx
  018226  52                       push    edx
  018227  89 c1                    mov     ecx, eax
  018229  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  01822E  8b 58 0c                 mov     ebx, [eax+0Ch]
  018231  39 c3                    cmp     ebx, eax
  018233  74 16                    jz      short loc_1824B
  018235  89 da                    mov     edx, ebx
  018237  89 c8                    mov     eax, ecx
  018239  e8 0a fe ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  01823E  8b 15 64 40 0d 00        mov     edx, _vars; D:\SOURCE\PREY\cli_util.c
  018244  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  018247  39 d3                    cmp     ebx, edx
  018249  75 ea                    jnz     short loc_18235
  01824B  5a                       pop     edx
  01824C  59                       pop     ecx
  01824D  5b                       pop     ebx
  01824E  c3                       retn
  01824F  90                       nop

CLI_CheckCommand_:  ; 18250
  018250  53                       push    ebx
  018251  51                       push    ecx
  018252  52                       push    edx; s2
  018253  56                       push    esi; s1
  018254  89 c1                    mov     ecx, eax
  018256  8b 15 98 26 04 00        mov     edx, _commands; D:\SOURCE\PREY\cli_util.c
  01825C  31 db                    xor     ebx, ebx
  01825E  85 d2                    test    edx, edx
  018260  74 29                    jz      short loc_1828B
  018262  89 c8                    mov     eax, ecx
  018264  8b 93 98 26 04 00        mov     edx, _commands[ebx]; D:\SOURCE\PREY\cli_util.c
  01826A  e8 97 9d 00 00           call    strcmpi_; stricmp
  01826F  85 c0                    test    eax, eax
  018271  75 0b                    jnz     short loc_1827E
  018273  8b 83 9c 26 04 00        mov     eax, off_4269C[ebx]
  018279  5e                       pop     esi
  01827A  5a                       pop     edx
  01827B  59                       pop     ecx
  01827C  5b                       pop     ebx
  01827D  c3                       retn
  01827E  8b b3 a0 26 04 00        mov     esi, off_426A0[ebx]; "print"
  018284  83 c3 08                 add     ebx, 8
  018287  85 f6                    test    esi, esi
  018289  75 d7                    jnz     short loc_18262
  01828B  31 c0                    xor     eax, eax
  01828D  5e                       pop     esi
  01828E  5a                       pop     edx
  01828F  59                       pop     ecx
  018290  5b                       pop     ebx
  018291  c3                       retn
  018292  8b c0                    mov     eax, eax

CLI_SetCommand_:  ; 18294
  018294  53                       push    ebx
  018295  51                       push    ecx
  018296  52                       push    edx
  018297  56                       push    esi
  018298  57                       push    edi; s2
  018299  55                       push    ebp; s1
  01829A  89 c6                    mov     esi, eax
  01829C  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  0182A2  8b 40 14                 mov     eax, [eax+14h]
  0182A5  89 46 04                 mov     [esi+4], eax
  0182A8  8a 12                    mov     dl, [edx]
  0182AA  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  0182B0  81 e2 ff 00 00 00        and     edx, 0FFh
  0182B6  8b 4e 08                 mov     ecx, [esi+8]
  0182B9  8b 7e 20                 mov     edi, [esi+20h]
  0182BC  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  0182C3  43                       inc     ebx
  0182C4  01 c8                    add     eax, ecx
  0182C6  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  0182CC  39 f8                    cmp     eax, edi
  0182CE  7e 09                    jle     short loc_182D9
  0182D0  89 f0                    mov     eax, esi
  0182D2  e8 71 06 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  0182D7  eb 06                    jmp     short loc_182DF
  0182D9  8d 2c 11                 lea     ebp, [ecx+edx]
  0182DC  89 6e 08                 mov     [esi+8], ebp
  0182DF  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  0182E4  31 d2                    xor     edx, edx
  0182E6  e8 71 77 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  0182EB  85 c0                    test    eax, eax
  0182ED  0f 84 97 00 00 00        jz      loc_1838A
  0182F3  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  0182F8  31 d2                    xor     edx, edx
  0182FA  e8 e1 78 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  0182FF  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  018304  8b 58 0c                 mov     ebx, [eax+0Ch]
  018307  39 c3                    cmp     ebx, eax
  018309  74 1d                    jz      short loc_18328
  01830B  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  018310  8b 53 04                 mov     edx, [ebx+4]
  018313  e8 ee 9c 00 00           call    strcmpi_; stricmp
  018318  85 c0                    test    eax, eax
  01831A  74 0e                    jz      short loc_1832A
  01831C  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  018321  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  018324  39 c3                    cmp     ebx, eax
  018326  75 e3                    jnz     short loc_1830B
  018328  31 db                    xor     ebx, ebx
  01832A  89 d9                    mov     ecx, ebx
  01832C  85 db                    test    ebx, ebx
  01832E  74 40                    jz      short loc_18370
  018330  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018335  31 d2                    xor     edx, edx
  018337  e8 20 77 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  01833C  85 c0                    test    eax, eax
  01833E  74 1f                    jz      short loc_1835F
  018340  83 3b 01                 cmp     dword ptr [ebx], 1
  018343  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018348  31 d2                    xor     edx, edx
  01834A  e8 91 78 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01834F  bb 30 48 0e 00           mov     ebx, offset _token; P:\LIBMACT\tokenlib.c
  018354  89 ca                    mov     edx, ecx
  018356  89 f0                    mov     eax, esi
  018358  e8 c3 fd ff ff           call    CLI_SetVariable_; D:\SOURCE\PREY\cli_util.c
  01835D  eb 3f                    jmp     short loc_1839E
  01835F  89 f2                    mov     edx, esi
  018361  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  018367  31 d9                    xor     ecx, ebx
  018369  bb 9c 07 04 00           mov     ebx, offset a4setNoValueSpe; "\\4SET: No value specified\n"
  01836E  eb 29                    jmp     short loc_18399
  018370  68 30 48 0e 00           push    offset _token; P:\LIBMACT\tokenlib.c
  018375  68 b8 07 04 00           push    (offset a4setVariableSN+1); "\\4SET: variable %s not found\n"
  01837A  56                       push    esi
  01837B  e8 74 13 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  018380  83 c4 0c                 add     esp, 0Ch
  018383  5d                       pop     ebp
  018384  5f                       pop     edi
  018385  5e                       pop     esi
  018386  5a                       pop     edx
  018387  59                       pop     ecx
  018388  5b                       pop     ebx
  018389  c3                       retn
  01838A  bb d8 07 04 00           mov     ebx, (offset a34setNoVariabl+2); "\\4SET: No variable specified\n"
  01838F  89 f2                    mov     edx, esi
  018391  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  018397  31 c9                    xor     ecx, ecx
  018399  e8 6e 06 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  01839E  5d                       pop     ebp
  01839F  5f                       pop     edi
  0183A0  5e                       pop     esi
  0183A1  5a                       pop     edx
  0183A2  59                       pop     ecx
  0183A3  5b                       pop     ebx
  0183A4  c3                       retn
  0183A5  8d 40 00                 lea     eax, [eax+0]

CLI_PrintCommand_:  ; 183A8
  0183A8  53                       push    ebx
  0183A9  51                       push    ecx
  0183AA  52                       push    edx
  0183AB  56                       push    esi
  0183AC  57                       push    edi; s2
  0183AD  55                       push    ebp; s1
  0183AE  89 c6                    mov     esi, eax
  0183B0  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  0183B6  8b 40 14                 mov     eax, [eax+14h]
  0183B9  89 46 04                 mov     [esi+4], eax
  0183BC  8a 12                    mov     dl, [edx]
  0183BE  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  0183C4  81 e2 ff 00 00 00        and     edx, 0FFh
  0183CA  8b 4e 08                 mov     ecx, [esi+8]
  0183CD  8b 7e 20                 mov     edi, [esi+20h]
  0183D0  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  0183D7  43                       inc     ebx
  0183D8  01 c8                    add     eax, ecx
  0183DA  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  0183E0  39 f8                    cmp     eax, edi
  0183E2  7e 09                    jle     short loc_183ED
  0183E4  89 f0                    mov     eax, esi
  0183E6  e8 5d 05 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  0183EB  eb 06                    jmp     short loc_183F3
  0183ED  8d 2c 11                 lea     ebp, [ecx+edx]
  0183F0  89 6e 08                 mov     [esi+8], ebp
  0183F3  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  0183F8  31 d2                    xor     edx, edx
  0183FA  e8 5d 76 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  0183FF  85 c0                    test    eax, eax
  018401  0f 84 a9 00 00 00        jz      loc_184B0
  018407  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  01840C  31 d2                    xor     edx, edx
  01840E  e8 cd 77 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  018413  ba f8 07 04 00           mov     edx, (offset aKnall+2); "ALL"
  018418  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01841D  e8 e4 9b 00 00           call    strcmpi_; stricmp
  018422  85 c0                    test    eax, eax
  018424  75 2d                    jnz     short loc_18453
  018426  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  01842B  8b 58 0c                 mov     ebx, [eax+0Ch]
  01842E  89 f1                    mov     ecx, esi
  018430  39 c3                    cmp     ebx, eax
  018432  0f 84 8c 00 00 00        jz      loc_184C4
  018438  89 da                    mov     edx, ebx
  01843A  89 c8                    mov     eax, ecx
  01843C  e8 07 fc ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  018441  8b 15 64 40 0d 00        mov     edx, _vars; D:\SOURCE\PREY\cli_util.c
  018447  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  01844A  39 d3                    cmp     ebx, edx
  01844C  75 ea                    jnz     short loc_18438
  01844E  e9 71 00 00 00           jmp     loc_184C4
  018453  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  018458  8b 58 0c                 mov     ebx, [eax+0Ch]
  01845B  39 c3                    cmp     ebx, eax
  01845D  74 21                    jz      short loc_18480
  01845F  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  018464  8b 53 04                 mov     edx, [ebx+4]
  018467  e8 9a 9b 00 00           call    strcmpi_; stricmp
  01846C  85 c0                    test    eax, eax
  01846E  75 04                    jnz     short loc_18474
  018470  89 d8                    mov     eax, ebx
  018472  eb 0e                    jmp     short loc_18482
  018474  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  018479  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  01847C  39 c3                    cmp     ebx, eax
  01847E  75 df                    jnz     short loc_1845F
  018480  31 c0                    xor     eax, eax
  018482  85 c0                    test    eax, eax
  018484  74 10                    jz      short loc_18496
  018486  89 c2                    mov     edx, eax
  018488  89 f0                    mov     eax, esi
  01848A  e8 b9 fb ff ff           call    CLI_PrintVariable_; D:\SOURCE\PREY\cli_util.c
  01848F  5d                       pop     ebp
  018490  5f                       pop     edi
  018491  5e                       pop     esi
  018492  5a                       pop     edx
  018493  59                       pop     ecx
  018494  5b                       pop     ebx
  018495  c3                       retn
  018496  68 30 48 0e 00           push    offset _token; P:\LIBMACT\tokenlib.c
  01849B  68 fc 07 04 00           push    offset a4printVariable; "\\4PRINT: variable %s not found\n"
  0184A0  56                       push    esi
  0184A1  e8 4e 12 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  0184A6  83 c4 0c                 add     esp, 0Ch
  0184A9  5d                       pop     ebp
  0184AA  5f                       pop     edi
  0184AB  5e                       pop     esi
  0184AC  5a                       pop     edx
  0184AD  59                       pop     ecx
  0184AE  5b                       pop     ebx
  0184AF  c3                       retn
  0184B0  bb 1c 08 04 00           mov     ebx, offset a4printNoVariab; "\\4PRINT: No variable specified\n"
  0184B5  89 f2                    mov     edx, esi
  0184B7  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  0184BD  31 c9                    xor     ecx, ecx
  0184BF  e8 48 05 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  0184C4  5d                       pop     ebp
  0184C5  5f                       pop     edi
  0184C6  5e                       pop     esi
  0184C7  5a                       pop     edx
  0184C8  59                       pop     ecx
  0184C9  5b                       pop     ebx
  0184CA  c3                       retn
  0184CB  90                       nop

CLI_LoadCommand_:  ; 184CC
  0184CC  53                       push    ebx
  0184CD  51                       push    ecx
  0184CE  52                       push    edx
  0184CF  56                       push    esi
  0184D0  57                       push    edi
  0184D1  55                       push    ebp
  0184D2  89 c6                    mov     esi, eax
  0184D4  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  0184DA  8b 40 14                 mov     eax, [eax+14h]
  0184DD  89 46 04                 mov     [esi+4], eax
  0184E0  8a 12                    mov     dl, [edx]
  0184E2  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  0184E8  81 e2 ff 00 00 00        and     edx, 0FFh
  0184EE  8b 4e 08                 mov     ecx, [esi+8]
  0184F1  8b 7e 20                 mov     edi, [esi+20h]
  0184F4  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  0184FB  43                       inc     ebx
  0184FC  01 c8                    add     eax, ecx
  0184FE  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018504  39 f8                    cmp     eax, edi
  018506  7e 09                    jle     short loc_18511
  018508  89 f0                    mov     eax, esi
  01850A  e8 39 04 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  01850F  eb 06                    jmp     short loc_18517
  018511  8d 2c 11                 lea     ebp, [ecx+edx]
  018514  89 6e 08                 mov     [esi+8], ebp
  018517  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  01851C  31 d2                    xor     edx, edx
  01851E  e8 39 75 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  018523  85 c0                    test    eax, eax
  018525  74 18                    jz      short loc_1853F
  018527  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  01852C  31 d2                    xor     edx, edx
  01852E  e8 ad 76 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  018533  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  018538  e8 ff e9 ff ff           call    LoadPreyMap_; D:\SOURCE\PREY\preymain.c
  01853D  eb 14                    jmp     short loc_18553
  01853F  bb 3c 08 04 00           mov     ebx, offset a4loadNoMapSpec; "\\4LOAD: No map specified\n"
  018544  89 f2                    mov     edx, esi
  018546  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  01854C  31 c9                    xor     ecx, ecx
  01854E  e8 b9 04 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018553  5d                       pop     ebp
  018554  5f                       pop     edi
  018555  5e                       pop     esi
  018556  5a                       pop     edx
  018557  59                       pop     ecx
  018558  5b                       pop     ebx
  018559  c3                       retn
  01855A  8b c0                    mov     eax, eax

CLI_PrintDirectory_:  ; 1855C
  01855C  53                       push    ebx
  01855D  51                       push    ecx
  01855E  52                       push    edx
  01855F  56                       push    esi
  018560  57                       push    edi
  018561  55                       push    ebp
  018562  89 c6                    mov     esi, eax
  018564  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  01856A  8b 40 14                 mov     eax, [eax+14h]
  01856D  89 46 04                 mov     [esi+4], eax
  018570  8a 12                    mov     dl, [edx]
  018572  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018578  81 e2 ff 00 00 00        and     edx, 0FFh
  01857E  8b 4e 08                 mov     ecx, [esi+8]
  018581  8b 7e 20                 mov     edi, [esi+20h]
  018584  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  01858B  43                       inc     ebx
  01858C  01 c8                    add     eax, ecx
  01858E  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018594  39 f8                    cmp     eax, edi
  018596  7e 09                    jle     short loc_185A1
  018598  89 f0                    mov     eax, esi
  01859A  e8 a9 03 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  01859F  eb 06                    jmp     short loc_185A7
  0185A1  8d 2c 11                 lea     ebp, [ecx+edx]
  0185A4  89 6e 08                 mov     [esi+8], ebp
  0185A7  bb 58 08 04 00           mov     ebx, (offset aVprintdirector+2); "PrintDirectory\n"
  0185AC  89 f2                    mov     edx, esi
  0185AE  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  0185B4  31 c9                    xor     ecx, ecx
  0185B6  e8 51 04 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  0185BB  5d                       pop     ebp
  0185BC  5f                       pop     edi
  0185BD  5e                       pop     esi
  0185BE  5a                       pop     edx
  0185BF  59                       pop     ecx
  0185C0  5b                       pop     ebx
  0185C1  c3                       retn
  0185C2  8b c0                    mov     eax, eax

CLI_HelpCommand_:  ; 185C4
  0185C4  53                       push    ebx
  0185C5  51                       push    ecx
  0185C6  52                       push    edx
  0185C7  56                       push    esi
  0185C8  57                       push    edi
  0185C9  55                       push    ebp
  0185CA  89 c6                    mov     esi, eax
  0185CC  8b 90 a0 00 00 00        mov     edx, [eax+0A0h]
  0185D2  8b 40 14                 mov     eax, [eax+14h]
  0185D5  89 46 04                 mov     [esi+4], eax
  0185D8  8a 12                    mov     dl, [edx]
  0185DA  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  0185E0  81 e2 ff 00 00 00        and     edx, 0FFh
  0185E6  8b 4e 08                 mov     ecx, [esi+8]
  0185E9  8b 7e 20                 mov     edi, [esi+20h]
  0185EC  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  0185F3  43                       inc     ebx
  0185F4  01 c8                    add     eax, ecx
  0185F6  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  0185FC  39 f8                    cmp     eax, edi
  0185FE  7e 09                    jle     short loc_18609
  018600  89 f0                    mov     eax, esi
  018602  e8 41 03 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018607  eb 06                    jmp     short loc_1860F
  018609  8d 2c 11                 lea     ebp, [ecx+edx]
  01860C  89 6e 08                 mov     [esi+8], ebp
  01860F  bb 68 08 04 00           mov     ebx, offset aHelpAvailableC; "HELP: Available commands\n"
  018614  89 f2                    mov     edx, esi
  018616  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  01861C  31 c9                    xor     ecx, ecx
  01861E  e8 e9 03 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018623  a1 98 26 04 00           mov     eax, _commands; D:\SOURCE\PREY\cli_util.c
  018628  31 ff                    xor     edi, edi
  01862A  85 c0                    test    eax, eax
  01862C  0f 84 79 00 00 00        jz      loc_186AB
  018632  bb 84 08 04 00           mov     ebx, offset asc_40884; "     "
  018637  89 f2                    mov     edx, esi
  018639  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  01863F  31 c9                    xor     ecx, ecx
  018641  e8 c6 03 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018646  89 f2                    mov     edx, esi
  018648  8b 9f 98 26 04 00        mov     ebx, _commands[edi]; D:\SOURCE\PREY\cli_util.c
  01864E  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  018654  31 c9                    xor     ecx, ecx
  018656  e8 b1 03 00 00           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  01865B  8b 46 14                 mov     eax, [esi+14h]
  01865E  8b 96 a0 00 00 00        mov     edx, [esi+0A0h]
  018664  89 46 04                 mov     [esi+4], eax
  018667  8a 12                    mov     dl, [edx]
  018669  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  01866F  81 e2 ff 00 00 00        and     edx, 0FFh
  018675  8b 4e 08                 mov     ecx, [esi+8]
  018678  8b 6e 20                 mov     ebp, [esi+20h]
  01867B  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018682  43                       inc     ebx
  018683  01 c8                    add     eax, ecx
  018685  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  01868B  39 e8                    cmp     eax, ebp
  01868D  7e 09                    jle     short loc_18698
  01868F  89 f0                    mov     eax, esi
  018691  e8 b2 02 00 00           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018696  eb 06                    jmp     short loc_1869E
  018698  8d 04 11                 lea     eax, [ecx+edx]
  01869B  89 46 08                 mov     [esi+8], eax
  01869E  8b 97 a0 26 04 00        mov     edx, off_426A0[edi]; "print"
  0186A4  83 c7 08                 add     edi, 8
  0186A7  85 d2                    test    edx, edx
  0186A9  75 87                    jnz     short loc_18632
  0186AB  5d                       pop     ebp
  0186AC  5f                       pop     edi
  0186AD  5e                       pop     esi
  0186AE  5a                       pop     edx
  0186AF  59                       pop     ecx
  0186B0  5b                       pop     ebx
  0186B1  c3                       retn
  0186B2  8b c0                    mov     eax, eax

CLIUTIL_Startup_:  ; 186B4
  0186B4  53                       push    ebx
  0186B5  51                       push    ecx
  0186B6  56                       push    esi
  0186B7  57                       push    edi
  0186B8  55                       push    ebp
  0186B9  89 e5                    mov     ebp, esp
  0186BB  83 ec 18                 sub     esp, 18h
  0186BE  83 e4 f8                 and     esp, 0FFFFFFF8h
  0186C1  89 c6                    mov     esi, eax
  0186C3  89 d3                    mov     ebx, edx
  0186C5  83 3d 8c 26 04 00 00     cmp     _clisystemstarted, 0; D:\SOURCE\PREY\cli_util.c
  0186CC  0f 85 90 00 00 00        jnz     loc_18762
  0186D2  b8 e8 03 00 00           mov     eax, 3E8h
  0186D7  89 c2                    mov     edx, eax
  0186D9  c1 fa 1f                 sar     edx, 1Fh
  0186DC  f7 fb                    idiv    ebx
  0186DE  b9 01 00 00 00           mov     ecx, 1
  0186E3  68 8c 08 04 00           push    (offset aEtcliBuildingI+2); "CLI: Building intensity colormap\n"
  0186E8  89 0d 8c 26 04 00        mov     _clisystemstarted, ecx; D:\SOURCE\PREY\cli_util.c
  0186EE  a3 68 40 0d 00           mov     _ticmultiplier, eax; D:\SOURCE\PREY\cli_util.c
  0186F3  e8 77 48 00 00           call    printf_; printf
  0186F8  83 c4 04                 add     esp, 4
  0186FB  b8 00 10 00 00           mov     eax, 1000h
  018700  e8 4f 38 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  018705  51                       push    ecx
  018706  31 ff                    xor     edi, edi
  018708  68 ff 00 00 00           push    0FFh
  01870D  bb 10 00 00 00           mov     ebx, 10h
  018712  89 f2                    mov     edx, esi
  018714  57                       push    edi
  018715  a3 70 40 0d 00           mov     _colormap_0, eax; D:\SOURCE\PREY\cli_util.c
  01871A  89 7c 24 0c              mov     [esp+24h+var_18], edi
  01871E  68 ff 00 00 00           push    0FFh
  018723  89 7c 24 14              mov     [esp+28h+var_14], edi
  018727  89 7c 24 18              mov     [esp+28h+var_10], edi
  01872B  57                       push    edi
  01872C  89 7c 24 20              mov     [esp+2Ch+var_C], edi
  018730  89 7c 24 24              mov     [esp+2Ch+var_8], edi
  018734  68 ff 00 00 00           push    0FFh
  018739  8d 4c 24 18              lea     ecx, [esp+30h+var_18]
  01873D  89 7c 24 2c              mov     [esp+30h+var_4], edi
  018741  e8 66 2b 00 00           call    CMAP_CalculateColorMap_; P:\LIBMACT\clrmap.c
  018746  89 f0                    mov     eax, esi
  018748  e8 c7 30 00 00           call    CMAP_FindEGAColors_; P:\LIBMACT\clrmap.c
  01874D  b8 14 00 00 00           mov     eax, 14h
  018752  e8 fd 37 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  018757  89 40 10                 mov     [eax+10h], eax
  01875A  a3 64 40 0d 00           mov     _vars, eax; D:\SOURCE\PREY\cli_util.c
  01875F  89 40 0c                 mov     [eax+0Ch], eax
  018762  89 ec                    mov     esp, ebp
  018764  5d                       pop     ebp
  018765  5f                       pop     edi
  018766  5e                       pop     esi
  018767  59                       pop     ecx
  018768  5b                       pop     ebx
  018769  c3                       retn
  01876A  8b c0                    mov     eax, eax

CLIUTIL_ShutDown_:  ; 1876C
  01876C  53                       push    ebx
  01876D  51                       push    ecx
  01876E  52                       push    edx
  01876F  83 3d 8c 26 04 00 00     cmp     _clisystemstarted, 0; D:\SOURCE\PREY\cli_util.c
  018776  74 5b                    jz      short loc_187D3
  018778  31 db                    xor     ebx, ebx
  01877A  a1 70 40 0d 00           mov     eax, _colormap_0; D:\SOURCE\PREY\cli_util.c
  01877F  89 1d 8c 26 04 00        mov     _clisystemstarted, ebx; D:\SOURCE\PREY\cli_util.c
  018785  e8 12 38 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01878A  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  01878F  8b 58 0c                 mov     ebx, [eax+0Ch]
  018792  39 c3                    cmp     ebx, eax
  018794  74 33                    jz      short loc_187C9
  018796  89 da                    mov     edx, ebx
  018798  8b 42 10                 mov     eax, [edx+10h]
  01879B  8b 4a 0c                 mov     ecx, [edx+0Ch]
  01879E  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  0187A1  89 48 0c                 mov     [eax+0Ch], ecx
  0187A4  89 c8                    mov     eax, ecx
  0187A6  8b 4a 10                 mov     ecx, [edx+10h]
  0187A9  89 48 10                 mov     [eax+10h], ecx
  0187AC  89 52 0c                 mov     [edx+0Ch], edx
  0187AF  8b 42 04                 mov     eax, [edx+4]
  0187B2  89 52 10                 mov     [edx+10h], edx
  0187B5  e8 e2 37 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0187BA  89 d0                    mov     eax, edx
  0187BC  e8 db 37 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0187C1  3b 1d 64 40 0d 00        cmp     ebx, _vars; D:\SOURCE\PREY\cli_util.c
  0187C7  75 cd                    jnz     short loc_18796
  0187C9  a1 64 40 0d 00           mov     eax, _vars; D:\SOURCE\PREY\cli_util.c
  0187CE  e8 c9 37 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  0187D3  5a                       pop     edx
  0187D4  59                       pop     ecx
  0187D5  5b                       pop     ebx
  0187D6  c3                       retn
  0187D7  90                       nop

CLI_DrawFrameCharacter_:  ; 187D8
  0187D8  56                       push    esi
  0187D9  57                       push    edi
  0187DA  55                       push    ebp
  0187DB  83 ec 10                 sub     esp, 10h
  0187DE  89 04 24                 mov     [esp+1Ch+var_1C], eax
  0187E1  88 5c 24 0c              mov     [esp+1Ch+var_10], bl
  0187E5  8b 59 0c                 mov     ebx, [ecx+0Ch]
  0187E8  0f af 59 08              imul    ebx, [ecx+8]
  0187EC  8b 01                    mov     eax, [ecx]
  0187EE  01 d8                    add     eax, ebx
  0187F0  8b 59 04                 mov     ebx, [ecx+4]
  0187F3  01 c3                    add     ebx, eax
  0187F5  31 c0                    xor     eax, eax
  0187F7  88 d0                    mov     al, dl
  0187F9  8b 14 24                 mov     edx, [esp+1Ch+var_1C]
  0187FC  89 5c 24 04              mov     [esp+1Ch+var_18], ebx
  018800  8a 54 02 01              mov     dl, [edx+eax+1]
  018804  81 e2 ff 00 00 00        and     edx, 0FFh
  01880A  01 51 04                 add     [ecx+4], edx
  01880D  8b 34 24                 mov     esi, [esp+1Ch+var_1C]
  018810  8b b4 46 00 01 00 00     mov     esi, [esi+eax*2+100h]
  018817  8b 3c 24                 mov     edi, [esp+1Ch+var_1C]
  01881A  c1 fe 10                 sar     esi, 10h
  01881D  89 54 24 08              mov     [esp+1Ch+var_14], edx
  018821  01 fe                    add     esi, edi
  018823  8b 6c 24 08              mov     ebp, [esp+1Ch+var_14]
  018827  4d                       dec     ebp
  018828  89 6c 24 08              mov     [esp+1Ch+var_14], ebp
  01882C  83 fd ff                 cmp     ebp, 0FFFFFFFFh
  01882F  0f 84 86 00 00 00        jz      loc_188BB
  018835  8b 14 24                 mov     edx, [esp+1Ch+var_1C]
  018838  8b 6c 24 20              mov     ebp, [esp+1Ch+arg_0]
  01883C  31 db                    xor     ebx, ebx
  01883E  8b 44 24 04              mov     eax, [esp+1Ch+var_18]
  018842  8a 1a                    mov     bl, [edx]
  018844  4b                       dec     ebx
  018845  83 fb ff                 cmp     ebx, 0FFFFFFFFh
  018848  0f 84 64 00 00 00        jz      loc_188B2
  01884E  8a 16                    mov     dl, [esi]
  018850  0f b6 fa                 movzx   edi, dl
  018853  81 ff fe 00 00 00        cmp     edi, 0FEh
  018859  74 24                    jz      short loc_1887F
  01885B  85 ed                    test    ebp, ebp
  01885D  75 20                    jnz     short loc_1887F
  01885F  83 ff 10                 cmp     edi, 10h
  018862  7e 02                    jle     short loc_18866
  018864  b2 10                    mov     dl, 10h
  018866  0f b6 fa                 movzx   edi, dl
  018869  8b 15 70 40 0d 00        mov     edx, _colormap_0; D:\SOURCE\PREY\cli_util.c
  01886F  c1 e7 08                 shl     edi, 8
  018872  01 d7                    add     edi, edx
  018874  31 d2                    xor     edx, edx
  018876  8a 54 24 0c              mov     dl, [esp+1Ch+var_10]
  01887A  8a 14 3a                 mov     dl, [edx+edi]
  01887D  eb 29                    jmp     short loc_188A8
  01887F  8b 54 24 20              mov     edx, [esp+1Ch+arg_0]
  018883  85 d2                    test    edx, edx
  018885  75 1e                    jnz     short loc_188A5
  018887  83 7c 24 24 00           cmp     [esp+1Ch+arg_4], 0
  01888C  74 1c                    jz      short loc_188AA
  01888E  85 d2                    test    edx, edx
  018890  75 18                    jnz     short loc_188AA
  018892  83 79 28 00              cmp     dword ptr [ecx+28h], 0
  018896  74 0d                    jz      short loc_188A5
  018898  8a 51 2d                 mov     dl, [ecx+2Dh]
  01889B  88 10                    mov     [eax], dl
  01889D  8b 79 0c                 mov     edi, [ecx+0Ch]
  0188A0  46                       inc     esi
  0188A1  01 f8                    add     eax, edi
  0188A3  eb 9f                    jmp     short loc_18844
  0188A5  8a 51 2c                 mov     dl, [ecx+2Ch]
  0188A8  88 10                    mov     [eax], dl
  0188AA  8b 79 0c                 mov     edi, [ecx+0Ch]
  0188AD  46                       inc     esi
  0188AE  01 f8                    add     eax, edi
  0188B0  eb 92                    jmp     short loc_18844
  0188B2  ff 44 24 04              inc     [esp+1Ch+var_18]
  0188B6  e9 68 ff ff ff           jmp     loc_18823
  0188BB  83 c4 10                 add     esp, 10h
  0188BE  5d                       pop     ebp
  0188BF  5f                       pop     edi
  0188C0  5e                       pop     esi
  0188C1  c2 08 00                 retn    8

CLI_StringWidth_:  ; 188C4
  0188C4  53                       push    ebx
  0188C5  51                       push    ecx
  0188C6  56                       push    esi
  0188C7  57                       push    edi
  0188C8  55                       push    ebp
  0188C9  83 ec 04                 sub     esp, 4
  0188CC  89 04 24                 mov     [esp+18h+var_18], eax
  0188CF  89 d5                    mov     ebp, edx
  0188D1  31 db                    xor     ebx, ebx
  0188D3  31 f6                    xor     esi, esi
  0188D5  eb 1b                    jmp     short loc_188F2
  0188D7  31 c9                    xor     ecx, ecx
  0188D9  8a 0a                    mov     cl, [edx]
  0188DB  83 e9 1f                 sub     ecx, 1Fh
  0188DE  85 c9                    test    ecx, ecx
  0188E0  7c 0e                    jl      short loc_188F0
  0188E2  03 0c 24                 add     ecx, [esp+18h+var_18]
  0188E5  8a 49 01                 mov     cl, [ecx+1]
  0188E8  81 e1 ff 00 00 00        and     ecx, 0FFh
  0188EE  01 ce                    add     esi, ecx
  0188F0  43                       inc     ebx
  0188F1  42                       inc     edx
  0188F2  89 ef                    mov     edi, ebp
  0188F4  29 c9                    sub     ecx, ecx
  0188F6  49                       dec     ecx
  0188F7  31 c0                    xor     eax, eax
  0188F9  f2 ae                    repne scasb
  0188FB  f7 d1                    not     ecx
  0188FD  49                       dec     ecx
  0188FE  39 cb                    cmp     ebx, ecx
  018900  76 d5                    jbe     short loc_188D7
  018902  89 f0                    mov     eax, esi
  018904  83 c4 04                 add     esp, 4
  018907  5d                       pop     ebp
  018908  5f                       pop     edi
  018909  5e                       pop     esi
  01890A  59                       pop     ecx
  01890B  5b                       pop     ebx
  01890C  c3                       retn
  01890D  8d 40 00                 lea     eax, [eax+0]

CLI_NextWordInString_:  ; 18910
  018910  53                       push    ebx
  018911  51                       push    ecx
  018912  89 d3                    mov     ebx, edx
  018914  89 c1                    mov     ecx, eax
  018916  31 d2                    xor     edx, edx
  018918  8a 10                    mov     dl, [eax]
  01891A  83 fa 20                 cmp     edx, 20h ; ' '
  01891D  7f 13                    jg      short loc_18932
  01891F  84 d2                    test    dl, dl
  018921  75 0c                    jnz     short loc_1892F
  018923  39 c8                    cmp     eax, ecx
  018925  75 0b                    jnz     short loc_18932
  018927  b8 01 00 00 00           mov     eax, 1
  01892C  59                       pop     ecx
  01892D  5b                       pop     ebx
  01892E  c3                       retn
  01892F  40                       inc     eax
  018930  eb e4                    jmp     short loc_18916
  018932  31 d2                    xor     edx, edx
  018934  8a 10                    mov     dl, [eax]
  018936  83 fa 20                 cmp     edx, 20h ; ' '
  018939  7e 03                    jle     short loc_1893E
  01893B  40                       inc     eax
  01893C  eb f4                    jmp     short loc_18932
  01893E  89 03                    mov     [ebx], eax
  018940  31 c0                    xor     eax, eax
  018942  59                       pop     ecx
  018943  5b                       pop     ebx
  018944  c3                       retn
  018945  8d 40 00                 lea     eax, [eax+0]

CLI_ScrollFrame_:  ; 18948
  018948  53                       push    ebx
  018949  51                       push    ecx
  01894A  56                       push    esi
  01894B  57                       push    edi
  01894C  55                       push    ebp
  01894D  83 ec 04                 sub     esp, 4
  018950  89 c3                    mov     ebx, eax
  018952  89 14 24                 mov     [esp+18h+var_18], edx
  018955  8b 48 1c                 mov     ecx, [eax+1Ch]
  018958  8b 70 20                 mov     esi, [eax+20h]
  01895B  01 ca                    add     edx, ecx
  01895D  39 f2                    cmp     edx, esi
  01895F  7d 33                    jge     short loc_18994
  018961  8b 2c 24                 mov     ebp, [esp+18h+var_18]
  018964  f7 dd                    neg     ebp
  018966  01 d5                    add     ebp, edx
  018968  89 d6                    mov     esi, edx
  01896A  8b 4b 0c                 mov     ecx, [ebx+0Ch]
  01896D  0f af f1                 imul    esi, ecx
  018970  89 e8                    mov     eax, ebp
  018972  0f af c1                 imul    eax, ecx
  018975  8b 3b                    mov     edi, [ebx]
  018977  42                       inc     edx
  018978  01 fe                    add     esi, edi
  01897A  01 c7                    add     edi, eax
  01897C  57                       push    edi
  01897D  89 c8                    mov     eax, ecx
  01897F  c1 e9 02                 shr     ecx, 2
  018982  f2 a5                    repne movsd
  018984  8a c8                    mov     cl, al
  018986  80 e1 03                 and     cl, 3
  018989  f2 a4                    repne movsb
  01898B  5f                       pop     edi
  01898C  8b 4b 20                 mov     ecx, [ebx+20h]
  01898F  45                       inc     ebp
  018990  39 ca                    cmp     edx, ecx
  018992  7c d4                    jl      short loc_18968
  018994  8b 34 24                 mov     esi, [esp+18h+var_18]
  018997  8b 4b 0c                 mov     ecx, [ebx+0Ch]
  01899A  0f af ce                 imul    ecx, esi
  01899D  8b 43 20                 mov     eax, [ebx+20h]
  0189A0  8b 6b 0c                 mov     ebp, [ebx+0Ch]
  0189A3  29 f0                    sub     eax, esi
  0189A5  0f af c5                 imul    eax, ebp
  0189A8  31 d2                    xor     edx, edx
  0189AA  8a 53 2c                 mov     dl, [ebx+2Ch]
  0189AD  8b 1b                    mov     ebx, [ebx]
  0189AF  01 d8                    add     eax, ebx
  0189B1  89 cb                    mov     ebx, ecx
  0189B3  e8 58 32 00 00           call    memset_; set386
  0189B8  83 c4 04                 add     esp, 4
  0189BB  5d                       pop     ebp
  0189BC  5f                       pop     edi
  0189BD  5e                       pop     esi
  0189BE  59                       pop     ecx
  0189BF  5b                       pop     ebx
  0189C0  c3                       retn
  0189C1  8d 40 00                 lea     eax, [eax+0]

CLI_NextLine_:  ; 189C4
  0189C4  53                       push    ebx
  0189C5  51                       push    ecx
  0189C6  56                       push    esi
  0189C7  57                       push    edi
  0189C8  55                       push    ebp
  0189C9  8b 58 14                 mov     ebx, [eax+14h]
  0189CC  89 58 04                 mov     [eax+4], ebx
  0189CF  8a 12                    mov     dl, [edx]
  0189D1  8b 0d 90 26 04 00        mov     ecx, _linecounter; D:\SOURCE\PREY\cli_util.c
  0189D7  81 e2 ff 00 00 00        and     edx, 0FFh
  0189DD  8b 70 08                 mov     esi, [eax+8]
  0189E0  8b 78 20                 mov     edi, [eax+20h]
  0189E3  8d 1c 55 00 00 00 00     lea     ebx, ds:0[edx*2]
  0189EA  41                       inc     ecx
  0189EB  01 f3                    add     ebx, esi
  0189ED  89 0d 90 26 04 00        mov     _linecounter, ecx; D:\SOURCE\PREY\cli_util.c
  0189F3  39 fb                    cmp     ebx, edi
  0189F5  7e 07                    jle     short loc_189FE
  0189F7  e8 4c ff ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  0189FC  eb 06                    jmp     short loc_18A04
  0189FE  8d 2c 16                 lea     ebp, [esi+edx]
  018A01  89 68 08                 mov     [eax+8], ebp
  018A04  5d                       pop     ebp
  018A05  5f                       pop     edi
  018A06  5e                       pop     esi
  018A07  59                       pop     ecx
  018A08  5b                       pop     ebx
  018A09  c3                       retn
  018A0A  8b c0                    mov     eax, eax

CLI_DrawString_:  ; 18A0C
  018A0C  56                       push    esi
  018A0D  57                       push    edi
  018A0E  55                       push    ebp
  018A0F  83 ec 74                 sub     esp, 74h
  018A12  89 44 24 6c              mov     [esp+80h+var_14], eax
  018A16  89 d5                    mov     ebp, edx
  018A18  89 5c 24 68              mov     [esp+80h+var_18], ebx
  018A1C  89 4c 24 60              mov     [esp+80h+var_20], ecx
  018A20  31 c0                    xor     eax, eax
  018A22  31 d2                    xor     edx, edx
  018A24  a0 c2 44 0d 00           mov     al, byte_D44C2
  018A29  89 54 24 54              mov     [esp+80h+var_2C], edx
  018A2D  89 44 24 50              mov     [esp+80h+var_30], eax
  018A31  8d 54 24 58              lea     edx, [esp+80h+var_28]
  018A35  8b 44 24 68              mov     eax, [esp+80h+var_18]
  018A39  e8 d2 fe ff ff           call    CLI_NextWordInString_; D:\SOURCE\PREY\cli_util.c
  018A3E  89 44 24 64              mov     [esp+80h+var_1C], eax
  018A42  85 c0                    test    eax, eax
  018A44  0f 85 ea 01 00 00        jnz     loc_18C34
  018A4A  8b 5c 24 58              mov     ebx, [esp+80h+var_28]
  018A4E  8b 4c 24 68              mov     ecx, [esp+80h+var_18]
  018A52  8b 74 24 68              mov     esi, [esp+80h+var_18]
  018A56  29 cb                    sub     ebx, ecx
  018A58  89 e7                    mov     edi, esp
  018A5A  89 d9                    mov     ecx, ebx
  018A5C  57                       push    edi
  018A5D  89 c8                    mov     eax, ecx
  018A5F  c1 e9 02                 shr     ecx, 2
  018A62  f2 a5                    repne movsd
  018A64  8a c8                    mov     cl, al
  018A66  80 e1 03                 and     cl, 3
  018A69  f2 a4                    repne movsb
  018A6B  5f                       pop     edi
  018A6C  30 e4                    xor     ah, ah
  018A6E  89 e2                    mov     edx, esp
  018A70  88 24 1c                 mov     [esp+ebx+80h+var_80], ah
  018A73  8b 44 24 6c              mov     eax, [esp+80h+var_14]
  018A77  e8 48 fe ff ff           call    CLI_StringWidth_; D:\SOURCE\PREY\cli_util.c
  018A7C  8b 75 04                 mov     esi, [ebp+4]
  018A7F  8b 7d 18                 mov     edi, [ebp+18h]
  018A82  01 f0                    add     eax, esi
  018A84  39 f8                    cmp     eax, edi
  018A86  0f 8e 75 00 00 00        jle     loc_18B01
  018A8C  31 c0                    xor     eax, eax
  018A8E  31 d2                    xor     edx, edx
  018A90  8a 14 04                 mov     dl, [esp+eax+80h+var_80]
  018A93  83 fa 20                 cmp     edx, 20h ; ' '
  018A96  75 03                    jnz     short loc_18A9B
  018A98  40                       inc     eax
  018A99  eb f3                    jmp     short loc_18A8E
  018A9B  85 c0                    test    eax, eax
  018A9D  7e 21                    jle     short loc_18AC0
  018A9F  8b 74 24 68              mov     esi, [esp+80h+var_18]
  018AA3  29 c3                    sub     ebx, eax
  018AA5  89 e7                    mov     edi, esp
  018AA7  89 d9                    mov     ecx, ebx
  018AA9  01 c6                    add     esi, eax
  018AAB  30 d2                    xor     dl, dl
  018AAD  57                       push    edi
  018AAE  89 c8                    mov     eax, ecx
  018AB0  c1 e9 02                 shr     ecx, 2
  018AB3  f2 a5                    repne movsd
  018AB5  8a c8                    mov     cl, al
  018AB7  80 e1 03                 and     cl, 3
  018ABA  f2 a4                    repne movsb
  018ABC  5f                       pop     edi
  018ABD  88 14 1c                 mov     [esp+ebx+80h+var_80], dl
  018AC0  8b 45 14                 mov     eax, [ebp+14h]
  018AC3  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018AC9  89 45 04                 mov     [ebp+4], eax
  018ACC  8b 44 24 6c              mov     eax, [esp+80h+var_14]
  018AD0  31 d2                    xor     edx, edx
  018AD2  8b 4d 08                 mov     ecx, [ebp+8]
  018AD5  8a 10                    mov     dl, [eax]
  018AD7  8b 75 20                 mov     esi, [ebp+20h]
  018ADA  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018AE1  43                       inc     ebx
  018AE2  01 c8                    add     eax, ecx
  018AE4  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018AEA  39 f0                    cmp     eax, esi
  018AEC  7e 09                    jle     short loc_18AF7
  018AEE  89 e8                    mov     eax, ebp
  018AF0  e8 53 fe ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018AF5  eb 06                    jmp     short loc_18AFD
  018AF7  8d 3c 11                 lea     edi, [ecx+edx]
  018AFA  89 7d 08                 mov     [ebp+8], edi
  018AFD  ff 44 24 54              inc     [esp+80h+var_2C]
  018B01  8a 34 24                 mov     dh, [esp+80h+var_80]
  018B04  31 f6                    xor     esi, esi
  018B06  84 f6                    test    dh, dh
  018B08  0f 84 26 01 00 00        jz      loc_18C34
  018B0E  31 c0                    xor     eax, eax
  018B10  8a 04 34                 mov     al, [esp+esi+80h+var_80]
  018B13  83 f8 5c                 cmp     eax, 5Ch ; '\'
  018B16  75 52                    jnz     short loc_18B6A
  018B18  8a 44 34 01              mov     al, [esp+esi+80h+var_7F]
  018B1C  46                       inc     esi
  018B1D  3c 30                    cmp     al, 30h ; '0'
  018B1F  72 45                    jb      short loc_18B66
  018B21  3c 39                    cmp     al, 39h ; '9'
  018B23  76 08                    jbe     short loc_18B2D
  018B25  3c 61                    cmp     al, 61h ; 'a'
  018B27  72 3d                    jb      short loc_18B66
  018B29  3c 66                    cmp     al, 66h ; 'f'
  018B2B  77 39                    ja      short loc_18B66
  018B2D  8a 04 34                 mov     al, [esp+esi+80h+var_80]
  018B30  88 44 24 70              mov     [esp+80h+var_10], al
  018B34  8d 44 24 5c              lea     eax, [esp+80h+var_24]
  018B38  50                       push    eax
  018B39  68 60 07 04 00           push    (offset aELx+2); "%lx"
  018B3E  8d 44 24 78              lea     eax, [esp+88h+var_10]
  018B42  30 db                    xor     bl, bl
  018B44  50                       push    eax
  018B45  88 5c 24 7d              mov     [esp+8Ch+var_F], bl
  018B49  e8 45 95 00 00           call    sscanf_; sscanf
  018B4E  83 c4 0c                 add     esp, 0Ch
  018B51  8b 44 24 5c              mov     eax, [esp+80h+var_24]
  018B55  8a 80 c0 44 0d 00        mov     al, _egacolor[eax]; P:\LIBMACT\clrmap.c
  018B5B  25 ff 00 00 00           and     eax, 0FFh
  018B60  89 44 24 50              mov     [esp+80h+var_30], eax
  018B64  eb 03                    jmp     short loc_18B69
  018B66  83 ee 02                 sub     esi, 2
  018B69  46                       inc     esi
  018B6A  31 d2                    xor     edx, edx
  018B6C  8a 14 34                 mov     dl, [esp+esi+80h+var_80]
  018B6F  83 fa 0a                 cmp     edx, 0Ah
  018B72  75 46                    jnz     short loc_18BBA
  018B74  8b 45 14                 mov     eax, [ebp+14h]
  018B77  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018B7D  89 45 04                 mov     [ebp+4], eax
  018B80  8b 44 24 6c              mov     eax, [esp+80h+var_14]
  018B84  31 d2                    xor     edx, edx
  018B86  8b 4d 08                 mov     ecx, [ebp+8]
  018B89  8a 10                    mov     dl, [eax]
  018B8B  8b 7d 20                 mov     edi, [ebp+20h]
  018B8E  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018B95  43                       inc     ebx
  018B96  01 c8                    add     eax, ecx
  018B98  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018B9E  39 f8                    cmp     eax, edi
  018BA0  7e 09                    jle     short loc_18BAB
  018BA2  89 e8                    mov     eax, ebp
  018BA4  e8 9f fd ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018BA9  eb 06                    jmp     short loc_18BB1
  018BAB  8d 04 11                 lea     eax, [ecx+edx]
  018BAE  89 45 08                 mov     [ebp+8], eax
  018BB1  ff 44 24 54              inc     [esp+80h+var_2C]
  018BB5  e9 6d 00 00 00           jmp     loc_18C27
  018BBA  83 fa 0d                 cmp     edx, 0Dh
  018BBD  75 43                    jnz     short loc_18C02
  018BBF  8b 45 14                 mov     eax, [ebp+14h]
  018BC2  8b 0d 90 26 04 00        mov     ecx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018BC8  89 45 04                 mov     [ebp+4], eax
  018BCB  8b 44 24 6c              mov     eax, [esp+80h+var_14]
  018BCF  31 d2                    xor     edx, edx
  018BD1  8b 7d 08                 mov     edi, [ebp+8]
  018BD4  8a 10                    mov     dl, [eax]
  018BD6  8b 5d 20                 mov     ebx, [ebp+20h]
  018BD9  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018BE0  41                       inc     ecx
  018BE1  01 f8                    add     eax, edi
  018BE3  89 0d 90 26 04 00        mov     _linecounter, ecx; D:\SOURCE\PREY\cli_util.c
  018BE9  39 d8                    cmp     eax, ebx
  018BEB  7e 09                    jle     short loc_18BF6
  018BED  89 e8                    mov     eax, ebp
  018BEF  e8 54 fd ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018BF4  eb 06                    jmp     short loc_18BFC
  018BF6  8d 0c 17                 lea     ecx, [edi+edx]
  018BF9  89 4d 08                 mov     [ebp+8], ecx
  018BFC  ff 44 24 54              inc     [esp+80h+var_2C]
  018C00  eb 25                    jmp     short loc_18C27
  018C02  83 ea 1f                 sub     edx, 1Fh
  018C05  85 d2                    test    edx, edx
  018C07  7c 1e                    jl      short loc_18C27
  018C09  6a 00                    push    0
  018C0B  8b 5c 24 64              mov     ebx, [esp+84h+var_20]
  018C0F  53                       push    ebx
  018C10  31 db                    xor     ebx, ebx
  018C12  8a 5c 24 58              mov     bl, byte ptr [esp+88h+var_30]
  018C16  8b 44 24 74              mov     eax, [esp+88h+var_14]
  018C1A  81 e2 ff 00 00 00        and     edx, 0FFh
  018C20  89 e9                    mov     ecx, ebp
  018C22  e8 b1 fb ff ff           call    CLI_DrawFrameCharacter_; D:\SOURCE\PREY\cli_util.c
  018C27  8a 7c 34 01              mov     bh, [esp+esi+80h+var_7F]
  018C2B  46                       inc     esi
  018C2C  84 ff                    test    bh, bh
  018C2E  0f 85 da fe ff ff        jnz     loc_18B0E
  018C34  8b 44 24 58              mov     eax, [esp+80h+var_28]
  018C38  8b 5c 24 64              mov     ebx, [esp+80h+var_1C]
  018C3C  89 44 24 68              mov     [esp+80h+var_18], eax
  018C40  85 db                    test    ebx, ebx
  018C42  0f 84 e9 fd ff ff        jz      loc_18A31
  018C48  8b 44 24 54              mov     eax, [esp+80h+var_2C]
  018C4C  83 c4 74                 add     esp, 74h
  018C4F  5d                       pop     ebp
  018C50  5f                       pop     edi
  018C51  5e                       pop     esi
  018C52  c3                       retn
  018C53  90                       nop

CLI_DrawCursor_:  ; 18C54
  018C54  53                       push    ebx
  018C55  51                       push    ecx
  018C56  56                       push    esi
  018C57  57                       push    edi
  018C58  55                       push    ebp
  018C59  89 c6                    mov     esi, eax
  018C5B  6a 01                    push    1
  018C5D  89 f1                    mov     ecx, esi
  018C5F  8b 78 04                 mov     edi, [eax+4]
  018C62  8b 68 08                 mov     ebp, [eax+8]
  018C65  31 db                    xor     ebx, ebx
  018C67  52                       push    edx
  018C68  8b 80 a0 00 00 00        mov     eax, [eax+0A0h]
  018C6E  ba 01 00 00 00           mov     edx, 1
  018C73  e8 60 fb ff ff           call    CLI_DrawFrameCharacter_; D:\SOURCE\PREY\cli_util.c
  018C78  89 7e 04                 mov     [esi+4], edi
  018C7B  89 6e 08                 mov     [esi+8], ebp
  018C7E  5d                       pop     ebp
  018C7F  5f                       pop     edi
  018C80  5e                       pop     esi
  018C81  59                       pop     ecx
  018C82  5b                       pop     ebx
  018C83  c3                       retn

CLI_DrawPrompt_:  ; 18C84
  018C84  53                       push    ebx
  018C85  51                       push    ecx
  018C86  56                       push    esi
  018C87  bb b0 08 04 00           mov     ebx, (offset aRiprey+2); "Prey> "
  018C8C  89 d1                    mov     ecx, edx
  018C8E  8b b0 a0 00 00 00        mov     esi, [eax+0A0h]
  018C94  89 c2                    mov     edx, eax
  018C96  89 f0                    mov     eax, esi
  018C98  e8 6f fd ff ff           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018C9D  5e                       pop     esi
  018C9E  59                       pop     ecx
  018C9F  5b                       pop     ebx
  018CA0  c3                       retn
  018CA1  8d 40 00                 lea     eax, [eax+0]

CLI_AddInputNode_:  ; 18CA4
  018CA4  53                       push    ebx
  018CA5  51                       push    ecx
  018CA6  52                       push    edx
  018CA7  89 c3                    mov     ebx, eax
  018CA9  b8 0c 00 00 00           mov     eax, 0Ch
  018CAE  e8 a1 32 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  018CB3  c7 00 00 00 00 00        mov     dword ptr [eax], 0
  018CB9  8b 93 98 00 00 00        mov     edx, [ebx+98h]
  018CBF  89 50 04                 mov     [eax+4], edx
  018CC2  8b 52 08                 mov     edx, [edx+8]
  018CC5  89 50 08                 mov     [eax+8], edx
  018CC8  8b 93 98 00 00 00        mov     edx, [ebx+98h]
  018CCE  8b 52 08                 mov     edx, [edx+8]
  018CD1  89 42 04                 mov     [edx+4], eax
  018CD4  8b 93 98 00 00 00        mov     edx, [ebx+98h]
  018CDA  89 42 08                 mov     [edx+8], eax
  018CDD  8b 8b 98 00 00 00        mov     ecx, [ebx+98h]
  018CE3  8b 41 04                 mov     eax, [ecx+4]
  018CE6  31 d2                    xor     edx, edx
  018CE8  39 c8                    cmp     eax, ecx
  018CEA  74 0e                    jz      short loc_18CFA
  018CEC  8b 8b 98 00 00 00        mov     ecx, [ebx+98h]
  018CF2  8b 40 04                 mov     eax, [eax+4]
  018CF5  42                       inc     edx
  018CF6  39 c8                    cmp     eax, ecx
  018CF8  75 f2                    jnz     short loc_18CEC
  018CFA  83 fa 20                 cmp     edx, 20h ; ' '
  018CFD  75 2e                    jnz     short loc_18D2D
  018CFF  8b 93 98 00 00 00        mov     edx, [ebx+98h]
  018D05  8b 52 04                 mov     edx, [edx+4]
  018D08  8b 4a 08                 mov     ecx, [edx+8]
  018D0B  8b 42 04                 mov     eax, [edx+4]
  018D0E  89 41 04                 mov     [ecx+4], eax
  018D11  89 c1                    mov     ecx, eax
  018D13  8b 42 08                 mov     eax, [edx+8]
  018D16  89 41 08                 mov     [ecx+8], eax
  018D19  89 52 04                 mov     [edx+4], edx
  018D1C  8b 02                    mov     eax, [edx]
  018D1E  89 52 08                 mov     [edx+8], edx
  018D21  e8 76 32 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  018D26  89 d0                    mov     eax, edx
  018D28  e8 6f 32 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  018D2D  8b 83 98 00 00 00        mov     eax, [ebx+98h]
  018D33  8b 40 08                 mov     eax, [eax+8]
  018D36  89 83 9c 00 00 00        mov     [ebx+9Ch], eax
  018D3C  5a                       pop     edx
  018D3D  59                       pop     ecx
  018D3E  5b                       pop     ebx
  018D3F  c3                       retn

CLI_AddInput_:  ; 18D40
  018D40  53                       push    ebx
  018D41  51                       push    ecx
  018D42  52                       push    edx
  018D43  56                       push    esi
  018D44  57                       push    edi
  018D45  89 c2                    mov     edx, eax
  018D47  8d 70 2f                 lea     esi, [eax+2Fh]
  018D4A  8b 98 98 00 00 00        mov     ebx, [eax+98h]
  018D50  89 f7                    mov     edi, esi
  018D52  8b 5b 08                 mov     ebx, [ebx+8]
  018D55  29 c9                    sub     ecx, ecx
  018D57  49                       dec     ecx
  018D58  31 c0                    xor     eax, eax
  018D5A  f2 ae                    repne scasb
  018D5C  f7 d1                    not     ecx
  018D5E  49                       dec     ecx
  018D5F  8d 41 01                 lea     eax, [ecx+1]
  018D62  e8 ed 31 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  018D67  89 c7                    mov     edi, eax
  018D69  89 03                    mov     [ebx], eax
  018D6B  57                       push    edi
  018D6C  8a 06                    mov     al, [esi]
  018D6E  88 07                    mov     [edi], al
  018D70  3c 00                    cmp     al, 0
  018D72  74 10                    jz      short loc_18D84
  018D74  8a 46 01                 mov     al, [esi+1]
  018D77  83 c6 02                 add     esi, 2
  018D7A  88 47 01                 mov     [edi+1], al
  018D7D  83 c7 02                 add     edi, 2
  018D80  3c 00                    cmp     al, 0
  018D82  75 e8                    jnz     short loc_18D6C
  018D84  5f                       pop     edi
  018D85  89 d0                    mov     eax, edx
  018D87  e8 18 ff ff ff           call    CLI_AddInputNode_; D:\SOURCE\PREY\cli_util.c
  018D8C  5f                       pop     edi
  018D8D  5e                       pop     esi
  018D8E  5a                       pop     edx
  018D8F  59                       pop     ecx
  018D90  5b                       pop     ebx
  018D91  c3                       retn
  018D92  8b c0                    mov     eax, eax

CLI_ProcessInput_:  ; 18D94
  018D94  53                       push    ebx
  018D95  51                       push    ecx
  018D96  52                       push    edx
  018D97  56                       push    esi
  018D98  57                       push    edi
  018D99  55                       push    ebp
  018D9A  83 ec 04                 sub     esp, 4
  018D9D  89 c5                    mov     ebp, eax
  018D9F  8d 70 2f                 lea     esi, [eax+2Fh]
  018DA2  8b 90 98 00 00 00        mov     edx, [eax+98h]
  018DA8  89 f7                    mov     edi, esi
  018DAA  8b 52 08                 mov     edx, [edx+8]
  018DAD  29 c9                    sub     ecx, ecx
  018DAF  49                       dec     ecx
  018DB0  31 c0                    xor     eax, eax
  018DB2  f2 ae                    repne scasb
  018DB4  f7 d1                    not     ecx
  018DB6  49                       dec     ecx
  018DB7  8d 41 01                 lea     eax, [ecx+1]
  018DBA  e8 95 31 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  018DBF  89 c7                    mov     edi, eax
  018DC1  89 02                    mov     [edx], eax
  018DC3  57                       push    edi
  018DC4  8a 06                    mov     al, [esi]
  018DC6  88 07                    mov     [edi], al
  018DC8  3c 00                    cmp     al, 0
  018DCA  74 10                    jz      short loc_18DDC
  018DCC  8a 46 01                 mov     al, [esi+1]
  018DCF  83 c6 02                 add     esi, 2
  018DD2  88 47 01                 mov     [edi+1], al
  018DD5  83 c7 02                 add     edi, 2
  018DD8  3c 00                    cmp     al, 0
  018DDA  75 e8                    jnz     short loc_18DC4
  018DDC  5f                       pop     edi
  018DDD  89 e8                    mov     eax, ebp
  018DDF  e8 c0 fe ff ff           call    CLI_AddInputNode_; D:\SOURCE\PREY\cli_util.c
  018DE4  8b 85 98 00 00 00        mov     eax, [ebp+98h]
  018DEA  8b 40 08                 mov     eax, [eax+8]
  018DED  8b 70 08                 mov     esi, [eax+8]
  018DF0  8b 36                    mov     esi, [esi]
  018DF2  89 f7                    mov     edi, esi
  018DF4  bb b8 08 04 00           mov     ebx, (offset aIcliInput+1); "CLI_Input"
  018DF9  29 c9                    sub     ecx, ecx
  018DFB  49                       dec     ecx
  018DFC  31 c0                    xor     eax, eax
  018DFE  f2 ae                    repne scasb
  018E00  f7 d1                    not     ecx
  018E02  49                       dec     ecx
  018E03  8d 51 01                 lea     edx, [ecx+1]
  018E06  89 f0                    mov     eax, esi
  018E08  e8 f3 71 00 00           call    TOKEN_Parse_; P:\LIBMACT\tokenlib.c
  018E0D  31 d2                    xor     edx, edx
  018E0F  a3 6c 40 0d 00           mov     _tokenhandle, eax; D:\SOURCE\PREY\cli_util.c
  018E14  e8 43 6c 00 00           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  018E19  85 c0                    test    eax, eax
  018E1B  0f 84 91 00 00 00        jz      loc_18EB2
  018E21  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018E26  31 d2                    xor     edx, edx
  018E28  e8 b3 6d 00 00           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  018E2D  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  018E32  e8 19 f4 ff ff           call    CLI_CheckCommand_; D:\SOURCE\PREY\cli_util.c
  018E37  89 04 24                 mov     [esp+1Ch+var_1C], eax
  018E3A  85 c0                    test    eax, eax
  018E3C  74 0a                    jz      short loc_18E48
  018E3E  89 e8                    mov     eax, ebp
  018E40  ff 14 24                 call    [esp+1Ch+var_1C]
  018E43  e9 bf 00 00 00           jmp     loc_18F07
  018E48  8b 45 14                 mov     eax, [ebp+14h]
  018E4B  8b 95 a0 00 00 00        mov     edx, [ebp+0A0h]
  018E51  89 45 04                 mov     [ebp+4], eax
  018E54  8a 12                    mov     dl, [edx]
  018E56  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018E5C  81 e2 ff 00 00 00        and     edx, 0FFh
  018E62  8b 4d 08                 mov     ecx, [ebp+8]
  018E65  8b 75 20                 mov     esi, [ebp+20h]
  018E68  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018E6F  43                       inc     ebx
  018E70  01 c8                    add     eax, ecx
  018E72  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018E78  39 f0                    cmp     eax, esi
  018E7A  7e 09                    jle     short loc_18E85
  018E7C  89 e8                    mov     eax, ebp
  018E7E  e8 c5 fa ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018E83  eb 06                    jmp     short loc_18E8B
  018E85  8d 3c 11                 lea     edi, [ecx+edx]
  018E88  89 7d 08                 mov     [ebp+8], edi
  018E8B  68 30 48 0e 00           push    offset _token; P:\LIBMACT\tokenlib.c
  018E90  68 c4 08 04 00           push    (offset aTUnknownComman+2); "Unknown command: %s\n"
  018E95  55                       push    ebp
  018E96  e8 59 08 00 00           call    CLIUTIL_printf_; D:\SOURCE\PREY\cli_util.c
  018E9B  83 c4 0c                 add     esp, 0Ch
  018E9E  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018EA3  e8 18 71 00 00           call    TOKEN_Free_; P:\LIBMACT\tokenlib.c
  018EA8  83 c4 04                 add     esp, 4
  018EAB  5d                       pop     ebp
  018EAC  5f                       pop     edi
  018EAD  5e                       pop     esi
  018EAE  5a                       pop     edx
  018EAF  59                       pop     ecx
  018EB0  5b                       pop     ebx
  018EB1  c3                       retn
  018EB2  8b 45 14                 mov     eax, [ebp+14h]
  018EB5  8b 95 a0 00 00 00        mov     edx, [ebp+0A0h]
  018EBB  89 45 04                 mov     [ebp+4], eax
  018EBE  8a 12                    mov     dl, [edx]
  018EC0  8b 1d 90 26 04 00        mov     ebx, _linecounter; D:\SOURCE\PREY\cli_util.c
  018EC6  81 e2 ff 00 00 00        and     edx, 0FFh
  018ECC  8b 4d 08                 mov     ecx, [ebp+8]
  018ECF  8b 75 20                 mov     esi, [ebp+20h]
  018ED2  8d 04 55 00 00 00 00     lea     eax, ds:0[edx*2]
  018ED9  43                       inc     ebx
  018EDA  01 c8                    add     eax, ecx
  018EDC  89 1d 90 26 04 00        mov     _linecounter, ebx; D:\SOURCE\PREY\cli_util.c
  018EE2  39 f0                    cmp     eax, esi
  018EE4  7e 1b                    jle     short loc_18F01
  018EE6  89 e8                    mov     eax, ebp
  018EE8  e8 5b fa ff ff           call    CLI_ScrollFrame_; D:\SOURCE\PREY\cli_util.c
  018EED  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018EF2  e8 c9 70 00 00           call    TOKEN_Free_; P:\LIBMACT\tokenlib.c
  018EF7  83 c4 04                 add     esp, 4
  018EFA  5d                       pop     ebp
  018EFB  5f                       pop     edi
  018EFC  5e                       pop     esi
  018EFD  5a                       pop     edx
  018EFE  59                       pop     ecx
  018EFF  5b                       pop     ebx
  018F00  c3                       retn
  018F01  8d 3c 11                 lea     edi, [ecx+edx]
  018F04  89 7d 08                 mov     [ebp+8], edi
  018F07  a1 6c 40 0d 00           mov     eax, _tokenhandle; D:\SOURCE\PREY\cli_util.c
  018F0C  e8 af 70 00 00           call    TOKEN_Free_; P:\LIBMACT\tokenlib.c
  018F11  83 c4 04                 add     esp, 4
  018F14  5d                       pop     ebp
  018F15  5f                       pop     edi
  018F16  5e                       pop     esi
  018F17  5a                       pop     edx
  018F18  59                       pop     ecx
  018F19  5b                       pop     ebx
  018F1A  c3                       retn
  018F1B  90                       nop

CLI_DrawInput_:  ; 18F1C
  018F1C  51                       push    ecx
  018F1D  56                       push    esi
  018F1E  57                       push    edi
  018F1F  55                       push    ebp
  018F20  83 ec 5c                 sub     esp, 5Ch
  018F23  89 c5                    mov     ebp, eax
  018F25  89 54 24 58              mov     [esp+6Ch+var_14], edx
  018F29  89 5c 24 54              mov     [esp+6Ch+var_18], ebx
  018F2D  8b 80 80 00 00 00        mov     eax, [eax+80h]
  018F33  89 45 04                 mov     [ebp+4], eax
  018F36  8b 85 84 00 00 00        mov     eax, [ebp+84h]
  018F3C  89 45 08                 mov     [ebp+8], eax
  018F3F  a1 90 26 04 00           mov     eax, _linecounter; D:\SOURCE\PREY\cli_util.c
  018F44  89 44 24 50              mov     [esp+6Ch+var_1C], eax
  018F48  8a 65 2e                 mov     ah, [ebp+2Eh]
  018F4B  84 e4                    test    ah, ah
  018F4D  76 36                    jbe     short loc_18F85
  018F4F  89 e7                    mov     edi, esp
  018F51  31 c9                    xor     ecx, ecx
  018F53  8d 75 2f                 lea     esi, [ebp+2Fh]
  018F56  88 e1                    mov     cl, ah
  018F58  57                       push    edi
  018F59  89 c8                    mov     eax, ecx
  018F5B  c1 e9 02                 shr     ecx, 2
  018F5E  f2 a5                    repne movsd
  018F60  8a c8                    mov     cl, al
  018F62  80 e1 03                 and     cl, 3
  018F65  f2 a4                    repne movsb
  018F67  5f                       pop     edi
  018F68  31 c0                    xor     eax, eax
  018F6A  89 e3                    mov     ebx, esp
  018F6C  8a 45 2e                 mov     al, [ebp+2Eh]
  018F6F  30 d2                    xor     dl, dl
  018F71  8b 4c 24 58              mov     ecx, [esp+6Ch+var_14]
  018F75  88 14 04                 mov     [esp+eax+6Ch+var_6C], dl
  018F78  89 ea                    mov     edx, ebp
  018F7A  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  018F80  e8 87 fa ff ff           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018F85  83 7c 24 54 00           cmp     [esp+6Ch+var_18], 0
  018F8A  74 27                    jz      short loc_18FB3
  018F8C  6a 01                    push    1
  018F8E  8b 5c 24 5c              mov     ebx, [esp+70h+var_14]
  018F92  ba 01 00 00 00           mov     edx, 1
  018F97  89 e9                    mov     ecx, ebp
  018F99  8b 75 04                 mov     esi, [ebp+4]
  018F9C  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  018FA2  53                       push    ebx
  018FA3  31 db                    xor     ebx, ebx
  018FA5  8b 7d 08                 mov     edi, [ebp+8]
  018FA8  e8 2b f8 ff ff           call    CLI_DrawFrameCharacter_; D:\SOURCE\PREY\cli_util.c
  018FAD  89 75 04                 mov     [ebp+4], esi
  018FB0  89 7d 08                 mov     [ebp+8], edi
  018FB3  8d 55 2f                 lea     edx, [ebp+2Fh]
  018FB6  31 db                    xor     ebx, ebx
  018FB8  89 d7                    mov     edi, edx
  018FBA  8a 5d 2e                 mov     bl, [ebp+2Eh]
  018FBD  29 c9                    sub     ecx, ecx
  018FBF  49                       dec     ecx
  018FC0  31 c0                    xor     eax, eax
  018FC2  f2 ae                    repne scasb
  018FC4  f7 d1                    not     ecx
  018FC6  49                       dec     ecx
  018FC7  39 cb                    cmp     ebx, ecx
  018FC9  73 18                    jnb     short loc_18FE3
  018FCB  31 db                    xor     ebx, ebx
  018FCD  8b 4c 24 58              mov     ecx, [esp+6Ch+var_14]
  018FD1  8a 5d 2e                 mov     bl, [ebp+2Eh]
  018FD4  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  018FDA  01 d3                    add     ebx, edx
  018FDC  89 ea                    mov     edx, ebp
  018FDE  e8 29 fa ff ff           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  018FE3  8b 85 a0 00 00 00        mov     eax, [ebp+0A0h]
  018FE9  31 d2                    xor     edx, edx
  018FEB  8b 4c 24 50              mov     ecx, [esp+6Ch+var_1C]
  018FEF  8a 10                    mov     dl, [eax]
  018FF1  a1 90 26 04 00           mov     eax, _linecounter; D:\SOURCE\PREY\cli_util.c
  018FF6  29 c8                    sub     eax, ecx
  018FF8  0f af d0                 imul    edx, eax
  018FFB  8b b5 84 00 00 00        mov     esi, [ebp+84h]
  019001  8b 45 08                 mov     eax, [ebp+8]
  019004  29 f0                    sub     eax, esi
  019006  89 f7                    mov     edi, esi
  019008  29 c2                    sub     edx, eax
  01900A  29 d7                    sub     edi, edx
  01900C  89 bd 84 00 00 00        mov     [ebp+84h], edi
  019012  83 c4 5c                 add     esp, 5Ch
  019015  5d                       pop     ebp
  019016  5f                       pop     edi
  019017  5e                       pop     esi
  019018  59                       pop     ecx
  019019  c3                       retn
  01901A  8b c0                    mov     eax, eax
  01901C  06 92 01 00 5b 92 01 00 93 92 01 00 aa 92 01 00 68 90 01 00 cd 92 01 00 68 90 01 00 fd 92 01 00 05 93 01 00 dd offset loc_19206; jump table for switch statement

CLI_CheckForInput_:  ; 19040
  019040  53                       push    ebx
  019041  51                       push    ecx
  019042  52                       push    edx
  019043  56                       push    esi
  019044  57                       push    edi
  019045  55                       push    ebp
  019046  83 ec 5c                 sub     esp, 5Ch
  019049  89 c5                    mov     ebp, eax
  01904B  8b 80 98 00 00 00        mov     eax, [eax+98h]
  019051  8b 50 08                 mov     edx, [eax+8]
  019054  8b 40 04                 mov     eax, [eax+4]
  019057  89 44 24 54              mov     [esp+74h+var_20], eax
  01905B  89 e8                    mov     eax, ebp
  01905D  83 c0 2f                 add     eax, 2Fh ; '/'
  019060  89 54 24 58              mov     [esp+74h+var_1C], edx
  019064  89 44 24 50              mov     [esp+74h+var_24], eax
  019068  e8 43 43 00 00           call    KB_KeyWaiting_; jumptable 000191FE default case, cases 94,96
  01906D  85 c0                    test    eax, eax
  01906F  0f 84 a6 02 00 00        jz      loc_1931B
  019075  e8 4a 43 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  01907A  88 c3                    mov     bl, al
  01907C  84 c0                    test    al, al
  01907E  0f 84 66 01 00 00        jz      loc_191EA
  019084  3c 08                    cmp     al, 8
  019086  0f 82 22 01 00 00        jb      loc_191AE
  01908C  0f 86 de 00 00 00        jbe     loc_19170
  019092  3c 0d                    cmp     al, 0Dh
  019094  0f 85 14 01 00 00        jnz     loc_191AE
  01909A  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  01909F  89 e0                    mov     eax, esp
  0190A1  31 d2                    xor     edx, edx
  0190A3  e8 68 2b 00 00           call    memset_; set386
  0190A8  31 d2                    xor     edx, edx
  0190AA  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  0190AE  8a 55 2e                 mov     dl, [ebp+2Eh]
  0190B1  29 c9                    sub     ecx, ecx
  0190B3  49                       dec     ecx
  0190B4  31 c0                    xor     eax, eax
  0190B6  f2 ae                    repne scasb
  0190B8  f7 d1                    not     ecx
  0190BA  49                       dec     ecx
  0190BB  39 ca                    cmp     edx, ecx
  0190BD  74 26                    jz      short loc_190E5
  0190BF  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  0190C3  0f b6 75 2e              movzx   esi, byte ptr [ebp+2Eh]
  0190C7  01 fe                    add     esi, edi
  0190C9  89 e7                    mov     edi, esp
  0190CB  57                       push    edi
  0190CC  8a 06                    mov     al, [esi]
  0190CE  88 07                    mov     [edi], al
  0190D0  3c 00                    cmp     al, 0
  0190D2  74 10                    jz      short loc_190E4
  0190D4  8a 46 01                 mov     al, [esi+1]
  0190D7  83 c6 02                 add     esi, 2
  0190DA  88 47 01                 mov     [edi+1], al
  0190DD  83 c7 02                 add     edi, 2
  0190E0  3c 00                    cmp     al, 0
  0190E2  75 e8                    jnz     short loc_190CC
  0190E4  5f                       pop     edi
  0190E5  31 c0                    xor     eax, eax
  0190E7  8a 45 2e                 mov     al, [ebp+2Eh]
  0190EA  31 db                    xor     ebx, ebx
  0190EC  31 d2                    xor     edx, edx
  0190EE  c6 44 28 2f 00           mov     byte ptr [eax+ebp+2Fh], 0
  0190F3  89 e8                    mov     eax, ebp
  0190F5  e8 22 fe ff ff           call    CLI_DrawInput_; D:\SOURCE\PREY\cli_util.c
  0190FA  89 e8                    mov     eax, ebp
  0190FC  e8 93 fc ff ff           call    CLI_ProcessInput_; D:\SOURCE\PREY\cli_util.c
  019101  8b 45 04                 mov     eax, [ebp+4]
  019104  3b 45 14                 cmp     eax, [ebp+14h]
  019107  75 09                    jnz     short loc_19112
  019109  89 e8                    mov     eax, ebp
  01910B  31 d2                    xor     edx, edx
  01910D  e8 72 fb ff ff           call    CLI_DrawPrompt_; D:\SOURCE\PREY\cli_util.c
  019112  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  019117  8b 44 24 50              mov     eax, [esp+74h+var_24]
  01911B  31 d2                    xor     edx, edx
  01911D  e8 ee 2a 00 00           call    memset_; set386
  019122  80 3c 24 00              cmp     [esp+74h+var_74], 0
  019126  74 20                    jz      short loc_19148
  019128  89 e6                    mov     esi, esp
  01912A  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  01912E  57                       push    edi
  01912F  8a 06                    mov     al, [esi]
  019131  88 07                    mov     [edi], al
  019133  3c 00                    cmp     al, 0
  019135  74 10                    jz      short loc_19147
  019137  8a 46 01                 mov     al, [esi+1]
  01913A  83 c6 02                 add     esi, 2
  01913D  88 47 01                 mov     [edi+1], al
  019140  83 c7 02                 add     edi, 2
  019143  3c 00                    cmp     al, 0
  019145  75 e8                    jnz     short loc_1912F
  019147  5f                       pop     edi
  019148  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  01914C  29 c9                    sub     ecx, ecx
  01914E  49                       dec     ecx
  01914F  31 c0                    xor     eax, eax
  019151  f2 ae                    repne scasb
  019153  f7 d1                    not     ecx
  019155  49                       dec     ecx
  019156  8b 45 04                 mov     eax, [ebp+4]
  019159  88 4d 2e                 mov     [ebp+2Eh], cl
  01915C  89 85 80 00 00 00        mov     [ebp+80h], eax
  019162  8b 45 08                 mov     eax, [ebp+8]
  019165  89 85 84 00 00 00        mov     [ebp+84h], eax
  01916B  e9 f8 fe ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  019170  8a 7d 2e                 mov     bh, [ebp+2Eh]
  019173  84 ff                    test    bh, bh
  019175  0f 86 ed fe ff ff        jbe     def_191FE; jumptable 000191FE default case, cases 94,96
  01917B  31 c0                    xor     eax, eax
  01917D  8b 74 24 50              mov     esi, [esp+74h+var_24]
  019181  88 f8                    mov     al, bh
  019183  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  019187  01 c6                    add     esi, eax
  019189  48                       dec     eax
  01918A  01 c7                    add     edi, eax
  01918C  57                       push    edi
  01918D  8a 06                    mov     al, [esi]
  01918F  88 07                    mov     [edi], al
  019191  3c 00                    cmp     al, 0
  019193  74 10                    jz      short loc_191A5
  019195  8a 46 01                 mov     al, [esi+1]
  019198  83 c6 02                 add     esi, 2
  01919B  88 47 01                 mov     [edi+1], al
  01919E  83 c7 02                 add     edi, 2
  0191A1  3c 00                    cmp     al, 0
  0191A3  75 e8                    jnz     short loc_1918D
  0191A5  5f                       pop     edi
  0191A6  fe 4d 2e                 dec     byte ptr [ebp+2Eh]
  0191A9  e9 ba fe ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  0191AE  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  0191B2  29 c9                    sub     ecx, ecx
  0191B4  49                       dec     ecx
  0191B5  31 c0                    xor     eax, eax
  0191B7  f2 ae                    repne scasb
  0191B9  f7 d1                    not     ecx
  0191BB  49                       dec     ecx
  0191BC  83 f9 4f                 cmp     ecx, 4Fh ; 'O'
  0191BF  0f 8d a3 fe ff ff        jge     def_191FE; jumptable 000191FE default case, cases 94,96
  0191C5  8d 51 01                 lea     edx, [ecx+1]
  0191C8  8d 04 2a                 lea     eax, [edx+ebp]
  0191CB  eb 08                    jmp     short loc_191D5
  0191CD  48                       dec     eax
  0191CE  8a 48 2f                 mov     cl, [eax+2Fh]
  0191D1  4a                       dec     edx
  0191D2  88 48 30                 mov     [eax+30h], cl
  0191D5  31 c9                    xor     ecx, ecx
  0191D7  8a 4d 2e                 mov     cl, [ebp+2Eh]
  0191DA  39 ca                    cmp     edx, ecx
  0191DC  7f ef                    jg      short loc_191CD
  0191DE  88 5c 29 2f              mov     [ecx+ebp+2Fh], bl
  0191E2  fe 45 2e                 inc     byte ptr [ebp+2Eh]
  0191E5  e9 7e fe ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  0191EA  e8 d5 41 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  0191EF  2c 5a                    sub     al, 5Ah ; 'Z'; switch 9 cases
  0191F1  3c 08                    cmp     al, 8
  0191F3  0f 87 6f fe ff ff        ja      def_191FE; jumptable 000191FE default case, cases 94,96
  0191F9  25 ff 00 00 00           and     eax, 0FFh
  0191FE  2e ff 24 85 1c 90 01 00  jmp     cs:jpt_191FE[eax*4]; switch jump
  019206  8b 74 24 54              mov     esi, [esp+74h+var_20]; jumptable 000191FE case 90
  01920A  8b 85 9c 00 00 00        mov     eax, [ebp+9Ch]
  019210  39 f0                    cmp     eax, esi
  019212  0f 84 50 fe ff ff        jz      def_191FE; jumptable 000191FE default case, cases 94,96
  019218  8b 40 08                 mov     eax, [eax+8]
  01921B  89 85 9c 00 00 00        mov     [ebp+9Ch], eax
  019221  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  019225  8b 30                    mov     esi, [eax]
  019227  57                       push    edi
  019228  8a 06                    mov     al, [esi]
  01922A  88 07                    mov     [edi], al
  01922C  3c 00                    cmp     al, 0
  01922E  74 10                    jz      short loc_19240
  019230  8a 46 01                 mov     al, [esi+1]
  019233  83 c6 02                 add     esi, 2
  019236  88 47 01                 mov     [edi+1], al
  019239  83 c7 02                 add     edi, 2
  01923C  3c 00                    cmp     al, 0
  01923E  75 e8                    jnz     short loc_19228
  019240  5f                       pop     edi
  019241  8b bd 9c 00 00 00        mov     edi, [ebp+9Ch]
  019247  8b 3f                    mov     edi, [edi]
  019249  29 c9                    sub     ecx, ecx
  01924B  49                       dec     ecx
  01924C  31 c0                    xor     eax, eax
  01924E  f2 ae                    repne scasb
  019250  f7 d1                    not     ecx
  019252  49                       dec     ecx
  019253  88 4d 2e                 mov     [ebp+2Eh], cl
  019256  e9 0d fe ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  01925B  8b 5c 24 58              mov     ebx, [esp+74h+var_1C]; jumptable 000191FE case 91
  01925F  8b 85 9c 00 00 00        mov     eax, [ebp+9Ch]
  019265  39 d8                    cmp     eax, ebx
  019267  0f 84 fb fd ff ff        jz      def_191FE; jumptable 000191FE default case, cases 94,96
  01926D  8b 40 04                 mov     eax, [eax+4]
  019270  89 85 9c 00 00 00        mov     [ebp+9Ch], eax
  019276  39 d8                    cmp     eax, ebx
  019278  75 a7                    jnz     short loc_19221
  01927A  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  01927F  8b 44 24 50              mov     eax, [esp+74h+var_24]
  019283  31 d2                    xor     edx, edx
  019285  e8 86 29 00 00           call    memset_; set386
  01928A  c6 45 2e 00              mov     byte ptr [ebp+2Eh], 0
  01928E  e9 d5 fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  019293  8a 55 2e                 mov     dl, [ebp+2Eh]; jumptable 000191FE case 92
  019296  84 d2                    test    dl, dl
  019298  0f 86 ca fd ff ff        jbe     def_191FE; jumptable 000191FE default case, cases 94,96
  01929E  88 d6                    mov     dh, dl
  0192A0  fe ce                    dec     dh
  0192A2  88 75 2e                 mov     [ebp+2Eh], dh
  0192A5  e9 be fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  0192AA  31 d2                    xor     edx, edx; jumptable 000191FE case 93
  0192AC  8b 7c 24 50              mov     edi, [esp+74h+var_24]
  0192B0  8a 55 2e                 mov     dl, [ebp+2Eh]
  0192B3  29 c9                    sub     ecx, ecx
  0192B5  49                       dec     ecx
  0192B6  31 c0                    xor     eax, eax
  0192B8  f2 ae                    repne scasb
  0192BA  f7 d1                    not     ecx
  0192BC  49                       dec     ecx
  0192BD  39 ca                    cmp     edx, ecx
  0192BF  0f 83 a3 fd ff ff        jnb     def_191FE; jumptable 000191FE default case, cases 94,96
  0192C5  fe 45 2e                 inc     byte ptr [ebp+2Eh]
  0192C8  e9 9b fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  0192CD  31 c0                    xor     eax, eax; jumptable 000191FE case 95
  0192CF  8a 45 2e                 mov     al, [ebp+2Eh]
  0192D2  8b 54 24 50              mov     edx, [esp+74h+var_24]
  0192D6  8d 70 01                 lea     esi, [eax+1]
  0192D9  01 d6                    add     esi, edx
  0192DB  8d 3c 02                 lea     edi, [edx+eax]
  0192DE  57                       push    edi
  0192DF  8a 06                    mov     al, [esi]
  0192E1  88 07                    mov     [edi], al
  0192E3  3c 00                    cmp     al, 0
  0192E5  74 10                    jz      short loc_192F7
  0192E7  8a 46 01                 mov     al, [esi+1]
  0192EA  83 c6 02                 add     esi, 2
  0192ED  88 47 01                 mov     [edi+1], al
  0192F0  83 c7 02                 add     edi, 2
  0192F3  3c 00                    cmp     al, 0
  0192F5  75 e8                    jnz     short loc_192DF
  0192F7  5f                       pop     edi
  0192F8  e9 6b fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  0192FD  88 5d 2e                 mov     [ebp+2Eh], bl; jumptable 000191FE case 97
  019300  e9 63 fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  019305  8b 7c 24 50              mov     edi, [esp+74h+var_24]; jumptable 000191FE case 98
  019309  29 c9                    sub     ecx, ecx
  01930B  49                       dec     ecx
  01930C  31 c0                    xor     eax, eax
  01930E  f2 ae                    repne scasb
  019310  f7 d1                    not     ecx
  019312  49                       dec     ecx
  019313  88 4d 2e                 mov     [ebp+2Eh], cl
  019316  e9 4d fd ff ff           jmp     def_191FE; jumptable 000191FE default case, cases 94,96
  01931B  83 c4 5c                 add     esp, 5Ch
  01931E  5d                       pop     ebp
  01931F  5f                       pop     edi
  019320  5e                       pop     esi
  019321  5a                       pop     edx
  019322  59                       pop     ecx
  019323  5b                       pop     ebx
  019324  c3                       retn
  019325  8d 40 00                 lea     eax, [eax+0]

CLI_EatInput_:  ; 19328
  019328  e8 83 40 00 00           call    KB_KeyWaiting_; P:\LIBMACT\keyboard.c
  01932D  85 c0                    test    eax, eax
  01932F  74 f3                    jz      short locret_19324
  019331  e8 8e 40 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  019336  84 c0                    test    al, al
  019338  75 ee                    jnz     short CLI_EatInput_; D:\SOURCE\PREY\cli_util.c
  01933A  e8 85 40 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  01933F  eb e7                    jmp     short CLI_EatInput_; D:\SOURCE\PREY\cli_util.c
  019341  8d 40 00                 lea     eax, [eax+0]

CLI_UpdateFrame_:  ; 19344
  019344  53                       push    ebx
  019345  51                       push    ecx
  019346  56                       push    esi
  019347  57                       push    edi
  019348  55                       push    ebp
  019349  89 c1                    mov     ecx, eax
  01934B  89 d3                    mov     ebx, edx
  01934D  8b b0 90 00 00 00        mov     esi, [eax+90h]
  019353  8b 3d 68 40 0d 00        mov     edi, _ticmultiplier; D:\SOURCE\PREY\cli_util.c
  019359  29 f3                    sub     ebx, esi
  01935B  0f af df                 imul    ebx, edi
  01935E  8b 68 24                 mov     ebp, [eax+24h]
  019361  89 90 90 00 00 00        mov     [eax+90h], edx
  019367  01 dd                    add     ebp, ebx
  019369  89 68 24                 mov     [eax+24h], ebp
  01936C  81 fd f4 01 00 00        cmp     ebp, 1F4h
  019372  7e 20                    jle     short loc_19394
  019374  8b 51 24                 mov     edx, [ecx+24h]
  019377  81 ea f4 01 00 00        sub     edx, 1F4h
  01937D  8a 61 28                 mov     ah, [ecx+28h]
  019380  89 51 24                 mov     [ecx+24h], edx
  019383  80 f4 01                 xor     ah, 1
  019386  8b 71 24                 mov     esi, [ecx+24h]
  019389  88 61 28                 mov     [ecx+28h], ah
  01938C  81 fe f4 01 00 00        cmp     esi, 1F4h
  019392  7f e0                    jg      short loc_19374
  019394  a1 94 26 04 00           mov     eax, _cliactive; D:\SOURCE\PREY\cli_util.c
  019399  85 c0                    test    eax, eax
  01939B  74 2c                    jz      short loc_193C9
  01939D  bb 01 00 00 00           mov     ebx, 1
  0193A2  89 c8                    mov     eax, ecx
  0193A4  89 da                    mov     edx, ebx
  0193A6  e8 71 fb ff ff           call    CLI_DrawInput_; D:\SOURCE\PREY\cli_util.c
  0193AB  89 c8                    mov     eax, ecx
  0193AD  bb 01 00 00 00           mov     ebx, 1
  0193B2  e8 89 fc ff ff           call    CLI_CheckForInput_; D:\SOURCE\PREY\cli_util.c
  0193B7  89 c8                    mov     eax, ecx
  0193B9  31 d2                    xor     edx, edx
  0193BB  e8 78 02 00 00           call    CLI_ClearDisplay_; D:\SOURCE\PREY\cli_util.c
  0193C0  89 c8                    mov     eax, ecx
  0193C2  e8 55 fb ff ff           call    CLI_DrawInput_; D:\SOURCE\PREY\cli_util.c
  0193C7  eb 22                    jmp     short loc_193EB
  0193C9  e8 e2 3f 00 00           call    KB_KeyWaiting_; P:\LIBMACT\keyboard.c
  0193CE  85 c0                    test    eax, eax
  0193D0  74 10                    jz      short loc_193E2
  0193D2  e8 ed 3f 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  0193D7  84 c0                    test    al, al
  0193D9  75 ee                    jnz     short loc_193C9
  0193DB  e8 e4 3f 00 00           call    KB_Getch_; P:\LIBMACT\keyboard.c
  0193E0  eb e7                    jmp     short loc_193C9
  0193E2  89 da                    mov     edx, ebx
  0193E4  89 c8                    mov     eax, ecx
  0193E6  e8 e1 01 00 00           call    CLI_UpdateDisplay_; D:\SOURCE\PREY\cli_util.c
  0193EB  5d                       pop     ebp
  0193EC  5f                       pop     edi
  0193ED  5e                       pop     esi
  0193EE  59                       pop     ecx
  0193EF  5b                       pop     ebx
  0193F0  c3                       retn
  0193F1  8d 40 00                 lea     eax, [eax+0]

CLI_CreateFrame_:  ; 193F4
  0193F4  56                       push    esi
  0193F5  57                       push    edi
  0193F6  55                       push    ebp
  0193F7  83 ec 04                 sub     esp, 4
  0193FA  8b 6c 24 24              mov     ebp, [esp+10h+arg_10]
  0193FE  89 c7                    mov     edi, eax
  019400  89 1c 24                 mov     [esp+10h+var_10], ebx
  019403  89 cb                    mov     ebx, ecx
  019405  89 fe                    mov     esi, edi
  019407  0f af f2                 imul    esi, edx
  01940A  b8 a4 00 00 00           mov     eax, 0A4h
  01940F  e8 40 2b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  019414  89 78 0c                 mov     [eax+0Ch], edi
  019417  89 c1                    mov     ecx, eax
  019419  89 50 10                 mov     [eax+10h], edx
  01941C  8b 44 24 14              mov     eax, [esp+10h+arg_0]
  019420  89 41 1c                 mov     [ecx+1Ch], eax
  019423  8b 44 24 18              mov     eax, [esp+10h+arg_4]
  019427  89 41 20                 mov     [ecx+20h], eax
  01942A  8b 44 24 1c              mov     eax, [esp+10h+arg_8]
  01942E  89 41 14                 mov     [ecx+14h], eax
  019431  8b 44 24 20              mov     eax, [esp+10h+arg_C]
  019435  89 41 18                 mov     [ecx+18h], eax
  019438  8a 04 24                 mov     al, byte ptr [esp+10h+var_10]
  01943B  88 41 2c                 mov     [ecx+2Ch], al
  01943E  89 f0                    mov     eax, esi
  019440  88 59 2d                 mov     [ecx+2Dh], bl
  019443  e8 0c 2b 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  019448  89 01                    mov     [ecx], eax
  01944A  8b 41 14                 mov     eax, [ecx+14h]
  01944D  89 41 04                 mov     [ecx+4], eax
  019450  31 c0                    xor     eax, eax
  019452  8a 45 00                 mov     al, [ebp+0]
  019455  c7 41 28 00 00 00 00     mov     dword ptr [ecx+28h], 0
  01945C  c7 41 24 00 00 00 00     mov     dword ptr [ecx+24h], 0
  019463  8b 51 20                 mov     edx, [ecx+20h]
  019466  c6 41 2e 00              mov     byte ptr [ecx+2Eh], 0
  01946A  29 c2                    sub     edx, eax
  01946C  8b 5c 24 14              mov     ebx, [esp+10h+arg_0]
  019470  89 51 08                 mov     [ecx+8], edx
  019473  8b 54 24 18              mov     edx, [esp+10h+arg_4]
  019477  c7 81 88 00 00 00 00 00 00 00 mov     dword ptr [ecx+88h], 0
  019481  29 da                    sub     edx, ebx
  019483  89 a9 a0 00 00 00        mov     [ecx+0A0h], ebp
  019489  89 d0                    mov     eax, edx
  01948B  31 db                    xor     ebx, ebx
  01948D  c1 fa 1f                 sar     edx, 1Fh
  019490  8a 5d 00                 mov     bl, [ebp+0]
  019493  f7 fb                    idiv    ebx
  019495  48                       dec     eax
  019496  89 81 8c 00 00 00        mov     [ecx+8Ch], eax
  01949C  b8 0c 00 00 00           mov     eax, 0Ch
  0194A1  e8 ae 2a 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0194A6  89 81 94 00 00 00        mov     [ecx+94h], eax
  0194AC  89 40 08                 mov     [eax+8], eax
  0194AF  89 40 04                 mov     [eax+4], eax
  0194B2  b8 0c 00 00 00           mov     eax, 0Ch
  0194B7  e8 98 2a 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0194BC  89 81 98 00 00 00        mov     [ecx+98h], eax
  0194C2  89 40 08                 mov     [eax+8], eax
  0194C5  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  0194CA  89 40 04                 mov     [eax+4], eax
  0194CD  89 c8                    mov     eax, ecx
  0194CF  31 d2                    xor     edx, edx
  0194D1  e8 ce f7 ff ff           call    CLI_AddInputNode_; D:\SOURCE\PREY\cli_util.c
  0194D6  8d 41 2f                 lea     eax, [ecx+2Fh]
  0194D9  e8 32 27 00 00           call    memset_; set386
  0194DE  89 f3                    mov     ebx, esi
  0194E0  31 d2                    xor     edx, edx
  0194E2  8b 01                    mov     eax, [ecx]
  0194E4  8a 51 2c                 mov     dl, [ecx+2Ch]
  0194E7  e8 24 27 00 00           call    memset_; set386
  0194EC  89 c8                    mov     eax, ecx
  0194EE  31 d2                    xor     edx, edx
  0194F0  e8 8f f7 ff ff           call    CLI_DrawPrompt_; D:\SOURCE\PREY\cli_util.c
  0194F5  8b 41 04                 mov     eax, [ecx+4]
  0194F8  89 81 80 00 00 00        mov     [ecx+80h], eax
  0194FE  8b 41 08                 mov     eax, [ecx+8]
  019501  89 81 84 00 00 00        mov     [ecx+84h], eax
  019507  89 c8                    mov     eax, ecx
  019509  83 c4 04                 add     esp, 4
  01950C  5d                       pop     ebp
  01950D  5f                       pop     edi
  01950E  5e                       pop     esi
  01950F  c2 14 00                 retn    14h
  019512  8b c0                    mov     eax, eax

CLI_DeleteFrame_:  ; 19514
  019514  53                       push    ebx
  019515  51                       push    ecx
  019516  52                       push    edx
  019517  56                       push    esi
  019518  89 c6                    mov     esi, eax
  01951A  8b 80 98 00 00 00        mov     eax, [eax+98h]
  019520  8b 58 04                 mov     ebx, [eax+4]
  019523  39 c3                    cmp     ebx, eax
  019525  74 36                    jz      short loc_1955D
  019527  89 da                    mov     edx, ebx
  019529  8b 42 08                 mov     eax, [edx+8]
  01952C  8b 4a 04                 mov     ecx, [edx+4]
  01952F  8b 5b 04                 mov     ebx, [ebx+4]
  019532  89 48 04                 mov     [eax+4], ecx
  019535  8b 42 08                 mov     eax, [edx+8]
  019538  89 41 08                 mov     [ecx+8], eax
  01953B  89 52 04                 mov     [edx+4], edx
  01953E  8b 0a                    mov     ecx, [edx]
  019540  89 52 08                 mov     [edx+8], edx
  019543  85 c9                    test    ecx, ecx
  019545  74 07                    jz      short loc_1954E
  019547  89 c8                    mov     eax, ecx
  019549  e8 4e 2a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01954E  89 d0                    mov     eax, edx
  019550  e8 47 2a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  019555  3b 9e 98 00 00 00        cmp     ebx, [esi+98h]
  01955B  75 ca                    jnz     short loc_19527
  01955D  8b 86 94 00 00 00        mov     eax, [esi+94h]
  019563  e8 34 2a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  019568  8b 06                    mov     eax, [esi]
  01956A  e8 2d 2a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  01956F  89 f0                    mov     eax, esi
  019571  e8 26 2a 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  019576  5e                       pop     esi
  019577  5a                       pop     edx
  019578  59                       pop     ecx
  019579  5b                       pop     ebx
  01957A  c3                       retn
  01957B  90                       nop

CLI_AddMessage_:  ; 1957C
  01957C  53                       push    ebx
  01957D  52                       push    edx
  01957E  89 c2                    mov     edx, eax
  019580  8b 9a 8c 00 00 00        mov     ebx, [edx+8Ch]
  019586  3b 98 88 00 00 00        cmp     ebx, [eax+88h]
  01958C  7e 3a                    jle     short loc_195C8
  01958E  b8 0c 00 00 00           mov     eax, 0Ch
  019593  e8 bc 29 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  019598  c7 00 f4 01 00 00        mov     dword ptr [eax], 1F4h
  01959E  8b 9a 94 00 00 00        mov     ebx, [edx+94h]
  0195A4  89 58 04                 mov     [eax+4], ebx
  0195A7  8b 5b 08                 mov     ebx, [ebx+8]
  0195AA  89 58 08                 mov     [eax+8], ebx
  0195AD  8b 9a 94 00 00 00        mov     ebx, [edx+94h]
  0195B3  8b 5b 08                 mov     ebx, [ebx+8]
  0195B6  89 43 04                 mov     [ebx+4], eax
  0195B9  8b 9a 94 00 00 00        mov     ebx, [edx+94h]
  0195BF  89 43 08                 mov     [ebx+8], eax
  0195C2  ff 82 88 00 00 00        inc     dword ptr [edx+88h]
  0195C8  5a                       pop     edx
  0195C9  5b                       pop     ebx
  0195CA  c3                       retn
  0195CB  90                       nop

CLI_UpdateDisplay_:  ; 195CC
  0195CC  53                       push    ebx
  0195CD  51                       push    ecx
  0195CE  56                       push    esi
  0195CF  57                       push    edi
  0195D0  55                       push    ebp
  0195D1  83 ec 04                 sub     esp, 4
  0195D4  89 c3                    mov     ebx, eax
  0195D6  89 d5                    mov     ebp, edx
  0195D8  83 b8 88 00 00 00 00     cmp     dword ptr [eax+88h], 0
  0195DF  74 4b                    jz      short loc_1962C
  0195E1  8b 93 88 00 00 00        mov     edx, [ebx+88h]
  0195E7  8b 80 94 00 00 00        mov     eax, [eax+94h]
  0195ED  89 14 24                 mov     [esp+18h+var_18], edx
  0195F0  8b 40 04                 mov     eax, [eax+4]
  0195F3  8b 0c 24                 mov     ecx, [esp+18h+var_18]
  0195F6  31 d2                    xor     edx, edx
  0195F8  85 c9                    test    ecx, ecx
  0195FA  7e 30                    jle     short loc_1962C
  0195FC  29 28                    sub     [eax], ebp
  0195FE  8b 08                    mov     ecx, [eax]
  019600  8b 78 04                 mov     edi, [eax+4]
  019603  85 c9                    test    ecx, ecx
  019605  7d 1b                    jge     short loc_19622
  019607  ff 8b 88 00 00 00        dec     dword ptr [ebx+88h]
  01960D  8b 48 08                 mov     ecx, [eax+8]
  019610  8b 70 04                 mov     esi, [eax+4]
  019613  89 71 04                 mov     [ecx+4], esi
  019616  8b 48 08                 mov     ecx, [eax+8]
  019619  89 4e 08                 mov     [esi+8], ecx
  01961C  89 40 04                 mov     [eax+4], eax
  01961F  89 40 08                 mov     [eax+8], eax
  019622  8b 34 24                 mov     esi, [esp+18h+var_18]
  019625  42                       inc     edx
  019626  89 f8                    mov     eax, edi
  019628  39 f2                    cmp     edx, esi
  01962A  7c d0                    jl      short loc_195FC
  01962C  83 c4 04                 add     esp, 4
  01962F  5d                       pop     ebp
  019630  5f                       pop     edi
  019631  5e                       pop     esi
  019632  59                       pop     ecx
  019633  5b                       pop     ebx
  019634  c3                       retn
  019635  8d 40 00                 lea     eax, [eax+0]

CLI_ClearDisplay_:  ; 19638
  019638  53                       push    ebx
  019639  51                       push    ecx
  01963A  52                       push    edx
  01963B  56                       push    esi
  01963C  57                       push    edi
  01963D  55                       push    ebp
  01963E  89 c5                    mov     ebp, eax
  019640  83 b8 88 00 00 00 00     cmp     dword ptr [eax+88h], 0
  019647  74 3b                    jz      short loc_19684
  019649  8b 80 94 00 00 00        mov     eax, [eax+94h]
  01964F  8b bd 88 00 00 00        mov     edi, [ebp+88h]
  019655  31 d2                    xor     edx, edx
  019657  8b 40 04                 mov     eax, [eax+4]
  01965A  85 ff                    test    edi, edi
  01965C  7e 1c                    jle     short loc_1967A
  01965E  8b 48 08                 mov     ecx, [eax+8]
  019661  8b 58 04                 mov     ebx, [eax+4]
  019664  89 59 04                 mov     [ecx+4], ebx
  019667  8b 70 08                 mov     esi, [eax+8]
  01966A  89 73 08                 mov     [ebx+8], esi
  01966D  89 40 04                 mov     [eax+4], eax
  019670  42                       inc     edx
  019671  89 40 08                 mov     [eax+8], eax
  019674  89 d8                    mov     eax, ebx
  019676  39 fa                    cmp     edx, edi
  019678  7c e4                    jl      short loc_1965E
  01967A  c7 85 88 00 00 00 00 00 00 00 mov     dword ptr [ebp+88h], 0
  019684  5d                       pop     ebp
  019685  5f                       pop     edi
  019686  5e                       pop     esi
  019687  5a                       pop     edx
  019688  59                       pop     ecx
  019689  5b                       pop     ebx
  01968A  c3                       retn
  01968B  90                       nop

CLI_MessageString_:  ; 1968C
  01968C  53                       push    ebx
  01968D  51                       push    ecx
  01968E  56                       push    esi
  01968F  57                       push    edi
  019690  89 c6                    mov     esi, eax
  019692  89 d7                    mov     edi, edx
  019694  8b 40 14                 mov     eax, [eax+14h]
  019697  ba 01 00 00 00           mov     edx, 1
  01969C  89 46 04                 mov     [esi+4], eax
  01969F  89 f0                    mov     eax, esi
  0196A1  bb 01 00 00 00           mov     ebx, 1
  0196A6  e8 d9 f5 ff ff           call    CLI_DrawPrompt_; D:\SOURCE\PREY\cli_util.c
  0196AB  89 da                    mov     edx, ebx
  0196AD  89 f0                    mov     eax, esi
  0196AF  31 c9                    xor     ecx, ecx
  0196B1  e8 66 f8 ff ff           call    CLI_DrawInput_; D:\SOURCE\PREY\cli_util.c
  0196B6  8b 46 14                 mov     eax, [esi+14h]
  0196B9  89 fb                    mov     ebx, edi
  0196BB  89 46 04                 mov     [esi+4], eax
  0196BE  89 f2                    mov     edx, esi
  0196C0  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  0196C6  e8 41 f3 ff ff           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  0196CB  89 c2                    mov     edx, eax
  0196CD  a1 94 26 04 00           mov     eax, _cliactive; D:\SOURCE\PREY\cli_util.c
  0196D2  85 c0                    test    eax, eax
  0196D4  75 0f                    jnz     short loc_196E5
  0196D6  4a                       dec     edx
  0196D7  83 fa ff                 cmp     edx, 0FFFFFFFFh
  0196DA  74 09                    jz      short loc_196E5
  0196DC  89 f0                    mov     eax, esi
  0196DE  e8 99 fe ff ff           call    CLI_AddMessage_; D:\SOURCE\PREY\cli_util.c
  0196E3  eb f1                    jmp     short loc_196D6
  0196E5  89 f0                    mov     eax, esi
  0196E7  31 d2                    xor     edx, edx
  0196E9  e8 96 f5 ff ff           call    CLI_DrawPrompt_; D:\SOURCE\PREY\cli_util.c
  0196EE  5f                       pop     edi
  0196EF  5e                       pop     esi
  0196F0  59                       pop     ecx
  0196F1  5b                       pop     ebx
  0196F2  c3                       retn
  0196F3  90                       nop

CLIUTIL_printf_:  ; 196F4
  0196F4  53                       push    ebx
  0196F5  51                       push    ecx
  0196F6  52                       push    edx
  0196F7  56                       push    esi
  0196F8  57                       push    edi
  0196F9  81 ec 04 02 00 00        sub     esp, 204h
  0196FF  8b b4 24 1c 02 00 00     mov     esi, [esp+218h+arg_0]
  019706  8d 84 24 24 02 00 00     lea     eax, [esp+218h+arg_8]
  01970D  8d 9c 24 00 02 00 00     lea     ebx, [esp+218h+var_18]
  019714  8b 94 24 20 02 00 00     mov     edx, [esp+218h+arg_4]
  01971B  89 84 24 00 02 00 00     mov     [esp+218h+var_18], eax
  019722  89 e0                    mov     eax, esp
  019724  89 e7                    mov     edi, esp
  019726  e8 88 88 00 00           call    vsprintf_; vsprintf
  01972B  31 d2                    xor     edx, edx
  01972D  89 e3                    mov     ebx, esp
  01972F  89 94 24 00 02 00 00     mov     [esp+218h+var_18], edx
  019736  29 c9                    sub     ecx, ecx
  019738  49                       dec     ecx
  019739  31 c0                    xor     eax, eax
  01973B  f2 ae                    repne scasb
  01973D  f7 d1                    not     ecx
  01973F  49                       dec     ecx
  019740  89 f2                    mov     edx, esi
  019742  8b 86 a0 00 00 00        mov     eax, [esi+0A0h]
  019748  31 c9                    xor     ecx, ecx
  01974A  e8 bd f2 ff ff           call    CLI_DrawString_; D:\SOURCE\PREY\cli_util.c
  01974F  81 c4 04 02 00 00        add     esp, 204h
  019755  5f                       pop     edi
  019756  5e                       pop     esi
  019757  5a                       pop     edx
  019758  59                       pop     ecx
  019759  5b                       pop     ebx
  01975A  c3                       retn
  01975B  90                       nop

CLI_DisplayMessages_:  ; 1975C
  01975C  53                       push    ebx
  01975D  51                       push    ecx
  01975E  56                       push    esi
  01975F  57                       push    edi
  019760  55                       push    ebp
  019761  83 ec 08                 sub     esp, 8
  019764  89 04 24                 mov     [esp+1Ch+var_1C], eax
  019767  83 b8 88 00 00 00 00     cmp     dword ptr [eax+88h], 0
  01976E  74 6e                    jz      short loc_197DE
  019770  8b 98 a0 00 00 00        mov     ebx, [eax+0A0h]
  019776  8a 1b                    mov     bl, [ebx]
  019778  81 e3 ff 00 00 00        and     ebx, 0FFh
  01977E  8b 40 20                 mov     eax, [eax+20h]
  019781  8d 2c 5d 00 00 00 00     lea     ebp, ds:0[ebx*2]
  019788  29 e8                    sub     eax, ebp
  01978A  89 c5                    mov     ebp, eax
  01978C  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  01978F  0f af 68 0c              imul    ebp, [eax+0Ch]
  019793  8b 00                    mov     eax, [eax]
  019795  01 c5                    add     ebp, eax
  019797  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  01979A  0f af 58 0c              imul    ebx, [eax+0Ch]
  01979E  31 ff                    xor     edi, edi
  0197A0  8b 88 88 00 00 00        mov     ecx, [eax+88h]
  0197A6  89 7c 24 04              mov     [esp+1Ch+var_18], edi
  0197AA  85 c9                    test    ecx, ecx
  0197AC  7e 30                    jle     short loc_197DE
  0197AE  89 d9                    mov     ecx, ebx
  0197B0  89 ee                    mov     esi, ebp
  0197B2  89 d7                    mov     edi, edx
  0197B4  57                       push    edi
  0197B5  89 c8                    mov     eax, ecx
  0197B7  c1 e9 02                 shr     ecx, 2
  0197BA  f2 a5                    repne movsd
  0197BC  8a c8                    mov     cl, al
  0197BE  80 e1 03                 and     cl, 3
  0197C1  f2 a4                    repne movsb
  0197C3  5f                       pop     edi
  0197C4  8b 74 24 04              mov     esi, [esp+1Ch+var_18]
  0197C8  8b 0c 24                 mov     ecx, [esp+1Ch+var_1C]
  0197CB  01 da                    add     edx, ebx
  0197CD  29 dd                    sub     ebp, ebx
  0197CF  46                       inc     esi
  0197D0  8b b9 88 00 00 00        mov     edi, [ecx+88h]
  0197D6  89 74 24 04              mov     [esp+1Ch+var_18], esi
  0197DA  39 fe                    cmp     esi, edi
  0197DC  7c d0                    jl      short loc_197AE
  0197DE  83 c4 08                 add     esp, 8
  0197E1  5d                       pop     ebp
  0197E2  5f                       pop     edi
  0197E3  5e                       pop     esi
  0197E4  59                       pop     ecx
  0197E5  5b                       pop     ebx
  0197E6  c3                       retn
  0197E7  00 00 00 00 00 00 00 00 00 align 10h
