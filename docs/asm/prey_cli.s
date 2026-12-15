
CLI_Setup_:  ; 17860
  017860  53                       push    ebx
  017861  52                       push    edx
  017862  bb 7c 26 04 00           mov     ebx, offset _float_precision; D:\SOURCE\PREY\cli.c
  017867  ba 4c 05 04 00           mov     edx, offset aPrecision; "precision"
  01786C  b8 02 00 00 00           mov     eax, 2
  017871  e8 22 07 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  017876  bb 50 25 04 00           mov     ebx, offset __cellvis; D:\SOURCE\PREY\engine.c
  01787B  ba 58 05 04 00           mov     edx, (offset aCellvis+2); "cellvis"
  017880  b8 02 00 00 00           mov     eax, 2
  017885  e8 0e 07 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  01788A  bb 54 25 04 00           mov     ebx, offset __volume_render; D:\SOURCE\PREY\engine.c
  01788F  ba 60 05 04 00           mov     edx, offset aVolumerender; "volumerender"
  017894  b8 02 00 00 00           mov     eax, 2
  017899  e8 fa 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  01789E  bb 58 25 04 00           mov     ebx, offset __mipmap; D:\SOURCE\PREY\engine.c
  0178A3  ba 70 05 04 00           mov     edx, (offset aPtMipmap+3); "mipmap"
  0178A8  b8 02 00 00 00           mov     eax, 2
  0178AD  e8 e6 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  0178B2  bb 64 25 04 00           mov     ebx, offset __ftob; D:\SOURCE\PREY\engine.c
  0178B7  ba 78 05 04 00           mov     edx, (offset aSpan+1); "span"
  0178BC  b8 02 00 00 00           mov     eax, 2
  0178C1  e8 d2 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  0178C6  bb 68 25 04 00           mov     ebx, offset __shading; D:\SOURCE\PREY\engine.c
  0178CB  ba 80 05 04 00           mov     edx, (offset aShading+3); "shading"
  0178D0  b8 02 00 00 00           mov     eax, 2
  0178D5  e8 be 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  0178DA  bb 88 26 04 00           mov     ebx, offset _blockshading; D:\SOURCE\PREY\cli.c
  0178DF  ba 88 05 04 00           mov     edx, offset aBlockshading; "blockshading"
  0178E4  b8 02 00 00 00           mov     eax, 2
  0178E9  e8 aa 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  0178EE  bb 80 26 04 00           mov     ebx, offset _videosize; D:\SOURCE\PREY\cli.c
  0178F3  ba 98 05 04 00           mov     edx, (offset aTPvideosize+3); "videosize"
  0178F8  31 c0                    xor     eax, eax
  0178FA  e8 99 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  0178FF  bb 84 26 04 00           mov     ebx, offset _videotype; D:\SOURCE\PREY\cli.c
  017904  ba a4 05 04 00           mov     edx, (offset a32videotype+2); "videotype"
  017909  31 c0                    xor     eax, eax
  01790B  e8 88 06 00 00           call    CLI_AddVariable_; D:\SOURCE\PREY\cli_util.c
  017910  e8 03 00 00 00           call    CLI_ReadSetup_; D:\SOURCE\PREY\cli.c
  017915  5a                       pop     edx
  017916  5b                       pop     ebx
  017917  c3                       retn

CLI_ReadSetup_:  ; 17918
  017918  52                       push    edx
  017919  b8 b0 05 04 00           mov     eax, (offset aDlpreyCfg+2); "prey.cfg"
  01791E  e8 49 5e 00 00           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  017923  85 c0                    test    eax, eax
  017925  74 1a                    jz      short loc_17941
  017927  b8 b0 05 04 00           mov     eax, (offset aDlpreyCfg+2); "prey.cfg"
  01792C  e8 57 9a 00 00           call    SCRIPT_Load_; P:\LIBMACT\scriplib.c
  017931  8b 15 50 40 0d 00        mov     edx, _preyframe; D:\SOURCE\PREY\cli.c
  017937  a3 54 40 0d 00           mov     _cliscripthandle, eax; D:\SOURCE\PREY\cli.c
  01793C  e8 53 04 00 00           call    CLIUTIL_ReadVariables_; D:\SOURCE\PREY\cli_util.c
  017941  5a                       pop     edx
  017942  c3                       retn
  017943  90                       nop

CLI_WriteSetup_:  ; 17944
  017944  52                       push    edx
  017945  a1 54 40 0d 00           mov     eax, _cliscripthandle; D:\SOURCE\PREY\cli.c
  01794A  ba b0 05 04 00           mov     edx, (offset aDlpreyCfg+2); "prey.cfg"
  01794F  e8 5c 05 00 00           call    CLIUTIL_WriteVariables_; D:\SOURCE\PREY\cli_util.c
  017954  a1 54 40 0d 00           mov     eax, _cliscripthandle; D:\SOURCE\PREY\cli.c
  017959  e8 8a 9a 00 00           call    SCRIPT_Save_; P:\LIBMACT\scriplib.c
  01795E  a1 54 40 0d 00           mov     eax, _cliscripthandle; D:\SOURCE\PREY\cli.c
  017963  e8 dc 98 00 00           call    SCRIPT_Free_; P:\LIBMACT\scriplib.c
  017968  5a                       pop     edx
  017969  c3                       retn
  01796A  8b c0                    mov     eax, eax

CLI_printf_:  ; 1796C
  01796C  53                       push    ebx
  01796D  51                       push    ecx
  01796E  52                       push    edx
  01796F  81 ec 04 02 00 00        sub     esp, 204h
  017975  83 3d 78 26 04 00 00     cmp     _clistarted, 0; D:\SOURCE\PREY\cli.c
  01797C  75 36                    jnz     short loc_179B4
  01797E  8d 84 24 18 02 00 00     lea     eax, [esp+210h+arg_4]
  017985  8d 94 24 00 02 00 00     lea     edx, [esp+210h+var_10]
  01798C  89 84 24 00 02 00 00     mov     [esp+210h+var_10], eax
  017993  8b 84 24 14 02 00 00     mov     eax, [esp+210h+arg_0]
  01799A  31 c9                    xor     ecx, ecx
  01799C  e8 e8 a5 00 00           call    vprintf_; vprintf
  0179A1  b8 92 27 04 00           mov     eax, offset unk_42792
  0179A6  89 8c 24 00 02 00 00     mov     [esp+210h+var_10], ecx
  0179AD  e8 06 56 00 00           call    fflush_; fflush
  0179B2  eb 54                    jmp     short loc_17A08
  0179B4  8d 84 24 18 02 00 00     lea     eax, [esp+210h+arg_4]
  0179BB  8d 9c 24 00 02 00 00     lea     ebx, [esp+210h+var_10]
  0179C2  8b 94 24 14 02 00 00     mov     edx, [esp+210h+arg_0]
  0179C9  89 84 24 00 02 00 00     mov     [esp+210h+var_10], eax
  0179D0  89 e0                    mov     eax, esp
  0179D2  e8 dc a5 00 00           call    vsprintf_; vsprintf
  0179D7  89 e0                    mov     eax, esp
  0179D9  31 db                    xor     ebx, ebx
  0179DB  31 d2                    xor     edx, edx
  0179DD  89 9c 24 00 02 00 00     mov     [esp+210h+var_10], ebx
  0179E4  e8 df a5 00 00           call    strlen_; strlen
  0179E9  8a 54 04 ff              mov     dl, [esp+eax+210h+var_211]
  0179ED  83 fa 0a                 cmp     edx, 0Ah
  0179F0  74 0a                    jz      short loc_179FC
  0179F2  c6 04 04 0a              mov     [esp+eax+210h+var_210], 0Ah
  0179F6  30 f6                    xor     dh, dh
  0179F8  88 74 04 01              mov     [esp+eax+210h+var_20F], dh
  0179FC  89 e2                    mov     edx, esp
  0179FE  a1 50 40 0d 00           mov     eax, _preyframe; D:\SOURCE\PREY\cli.c
  017A03  e8 84 1c 00 00           call    CLI_MessageString_; D:\SOURCE\PREY\cli_util.c
  017A08  81 c4 04 02 00 00        add     esp, 204h
  017A0E  5a                       pop     edx
  017A0F  59                       pop     ecx
  017A10  5b                       pop     ebx
  017A11  c3                       retn
  017A12  8b c0                    mov     eax, eax

CLI_Update_:  ; 17A14
  017A14  53                       push    ebx
  017A15  51                       push    ecx
  017A16  89 c1                    mov     ecx, eax
  017A18  a1 50 40 0d 00           mov     eax, _preyframe; D:\SOURCE\PREY\cli.c
  017A1D  e8 22 19 00 00           call    CLI_UpdateFrame_; D:\SOURCE\PREY\cli_util.c
  017A22  e8 39 05 00 00           call    CLI_Active_; D:\SOURCE\PREY\cli_util.c
  017A27  85 c0                    test    eax, eax
  017A29  74 1b                    jz      short loc_17A46
  017A2B  8b 15 50 40 0d 00        mov     edx, _preyframe; D:\SOURCE\PREY\cli.c
  017A31  8b 42 0c                 mov     eax, [edx+0Ch]
  017A34  8b 5a 10                 mov     ebx, [edx+10h]
  017A37  0f af d8                 imul    ebx, eax
  017A3A  8b 12                    mov     edx, [edx]
  017A3C  89 c8                    mov     eax, ecx
  017A3E  e8 9e a5 00 00           call    memcpy_; memcpy
  017A43  59                       pop     ecx
  017A44  5b                       pop     ebx
  017A45  c3                       retn
  017A46  a1 50 40 0d 00           mov     eax, _preyframe; D:\SOURCE\PREY\cli.c
  017A4B  89 ca                    mov     edx, ecx
  017A4D  e8 0a 1d 00 00           call    CLI_DisplayMessages_; D:\SOURCE\PREY\cli_util.c
  017A52  59                       pop     ecx
  017A53  5b                       pop     ebx
  017A54  c3                       retn
  017A55  8d 40 00                 lea     eax, [eax+0]

CLI_Startup_:  ; 17A58
  017A58  51                       push    ecx
  017A59  8b 0d 78 26 04 00        mov     ecx, _clistarted; D:\SOURCE\PREY\cli.c
  017A5F  85 c9                    test    ecx, ecx
  017A61  75 45                    jnz     short loc_17AA8
  017A63  c7 05 78 26 04 00 01 00 00 00 mov     _clistarted, 1; D:\SOURCE\PREY\cli.c
  017A6D  e8 42 0c 00 00           call    CLIUTIL_Startup_; D:\SOURCE\PREY\cli_util.c
  017A72  53                       push    ebx
  017A73  68 3f 01 00 00           push    13Fh
  017A78  51                       push    ecx
  017A79  ba 79 00 00 00           mov     edx, 79h ; 'y'
  017A7E  6a 78                    push    78h ; 'x'
  017A80  b8 40 01 00 00           mov     eax, 140h
  017A85  31 db                    xor     ebx, ebx
  017A87  51                       push    ecx
  017A88  8a 1d c0 44 0d 00        mov     bl, _egacolor; P:\LIBMACT\clrmap.c
  017A8E  8a 0d c7 44 0d 00        mov     cl, byte_D44C7
  017A94  e8 5b 19 00 00           call    CLI_CreateFrame_; D:\SOURCE\PREY\cli_util.c
  017A99  a3 50 40 0d 00           mov     _preyframe, eax; D:\SOURCE\PREY\cli.c
  017A9E  e8 b1 04 00 00           call    CLI_Disable_; D:\SOURCE\PREY\cli_util.c
  017AA3  e8 b8 fd ff ff           call    CLI_Setup_; D:\SOURCE\PREY\cli.c
  017AA8  59                       pop     ecx
  017AA9  c3                       retn
  017AAA  8b c0                    mov     eax, eax

CLI_Shutdown_:  ; 17AAC
  017AAC  53                       push    ebx
  017AAD  83 3d 78 26 04 00 00     cmp     _clistarted, 0; D:\SOURCE\PREY\cli.c
  017AB4  74 1c                    jz      short loc_17AD2
  017AB6  31 db                    xor     ebx, ebx
  017AB8  89 1d 78 26 04 00        mov     _clistarted, ebx; D:\SOURCE\PREY\cli.c
  017ABE  e8 81 fe ff ff           call    CLI_WriteSetup_; D:\SOURCE\PREY\cli.c
  017AC3  a1 50 40 0d 00           mov     eax, _preyframe; D:\SOURCE\PREY\cli.c
  017AC8  e8 47 1a 00 00           call    CLI_DeleteFrame_; D:\SOURCE\PREY\cli_util.c
  017ACD  e8 9a 0c 00 00           call    CLIUTIL_ShutDown_; D:\SOURCE\PREY\cli_util.c
  017AD2  5b                       pop     ebx
  017AD3  c3                       retn
  017AD4  00 00 00 00 00 00 00 00 00 00 00 00 align 10h
