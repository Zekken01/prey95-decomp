
UpdateDemo_:  ; 16ED0
  016ED0  51                       push    ecx
  016ED1  56                       push    esi
  016ED2  57                       push    edi
  016ED3  55                       push    ebp
  016ED4  83 3d 38 26 04 00 00     cmp     _demorecording, 0; D:\SOURCE\PREY\preymain.c
  016EDB  74 1f                    jz      short loc_16EFC
  016EDD  8b 3d 14 3d 0d 00        mov     edi, _demoptr; D:\SOURCE\PREY\preymain.c
  016EE3  8b 2d 1c 3d 0d 00        mov     ebp, _demoend; D:\SOURCE\PREY\preymain.c
  016EE9  8d b7 98 00 00 00        lea     esi, [edi+98h]
  016EEF  39 ee                    cmp     esi, ebp
  016EF1  73 43                    jnb     short loc_16F36
  016EF3  b9 98 00 00 00           mov     ecx, 98h
  016EF8  89 c6                    mov     esi, eax
  016EFA  eb 20                    jmp     short loc_16F1C
  016EFC  83 3d 3c 26 04 00 00     cmp     _demoplayback, 0; D:\SOURCE\PREY\preymain.c
  016F03  74 31                    jz      short loc_16F36
  016F05  8b 0d 1c 3d 0d 00        mov     ecx, _demoend; D:\SOURCE\PREY\preymain.c
  016F0B  8b 35 14 3d 0d 00        mov     esi, _demoptr; D:\SOURCE\PREY\preymain.c
  016F11  39 ce                    cmp     esi, ecx
  016F13  73 21                    jnb     short loc_16F36
  016F15  b9 98 00 00 00           mov     ecx, 98h
  016F1A  89 c7                    mov     edi, eax
  016F1C  57                       push    edi
  016F1D  89 c8                    mov     eax, ecx
  016F1F  c1 e9 02                 shr     ecx, 2
  016F22  f2 a5                    repne movsd
  016F24  8a c8                    mov     cl, al
  016F26  80 e1 03                 and     cl, 3
  016F29  f2 a4                    repne movsb
  016F2B  5f                       pop     edi
  016F2C  81 05 14 3d 0d 00 98 00 00 00 add     _demoptr, 98h; D:\SOURCE\PREY\preymain.c
  016F36  5d                       pop     ebp
  016F37  5f                       pop     edi
  016F38  5e                       pop     esi
  016F39  59                       pop     ecx
  016F3A  c3                       retn
  016F3B  90                       nop

LoadPreyMap_:  ; 16F3C
  016F3C  53                       push    ebx
  016F3D  51                       push    ecx
  016F3E  52                       push    edx
  016F3F  56                       push    esi
  016F40  57                       push    edi
  016F41  81 ec dc 00 00 00        sub     esp, 0DCh
  016F47  89 e3                    mov     ebx, esp
  016F49  8d 94 24 98 00 00 00     lea     edx, [esp+0F0h+var_58]
  016F50  e8 f3 db ff ff           call    LoadMap_; D:\SOURCE\PREY\loader.c
  016F55  85 c0                    test    eax, eax
  016F57  74 57                    jz      short loc_16FB0
  016F59  83 3d 40 26 04 00 00     cmp     _maploaded, 0; D:\SOURCE\PREY\preymain.c
  016F60  74 0a                    jz      short loc_16F6C
  016F62  b8 b8 3c 0d 00           mov     eax, offset _world; D:\SOURCE\PREY\preymain.c
  016F67  e8 54 e0 ff ff           call    FreeWorld_; D:\SOURCE\PREY\loader.c
  016F6C  b9 11 00 00 00           mov     ecx, 11h
  016F71  8d b4 24 98 00 00 00     lea     esi, [esp+0F0h+var_58]
  016F78  bf b8 3c 0d 00           mov     edi, offset _world; D:\SOURCE\PREY\preymain.c
  016F7D  f3 a5                    rep movsd
  016F7F  bb 01 00 00 00           mov     ebx, 1
  016F84  b9 26 00 00 00           mov     ecx, 26h ; '&'
  016F89  89 e6                    mov     esi, esp
  016F8B  bf 20 37 0d 00           mov     edi, offset _Camera; D:\SOURCE\PREY\preymain.c
  016F90  89 1d 40 26 04 00        mov     _maploaded, ebx; D:\SOURCE\PREY\preymain.c
  016F96  f3 a5                    rep movsd
  016F98  a1 e4 3c 0d 00           mov     eax, dword_D3CE4
  016F9D  31 c9                    xor     ecx, ecx
  016F9F  a3 04 3d 0d 00           mov     __BSPTNode, eax; D:\SOURCE\PREY\preymain.c
  016FA4  89 0d 0c 3d 0d 00        mov     _frames, ecx; D:\SOURCE\PREY\preymain.c
  016FAA  89 0d 00 3d 0d 00        mov     _Timer, ecx; D:\SOURCE\PREY\preymain.c
  016FB0  81 c4 dc 00 00 00        add     esp, 0DCh
  016FB6  5f                       pop     edi
  016FB7  5e                       pop     esi
  016FB8  5a                       pop     edx
  016FB9  59                       pop     ecx
  016FBA  5b                       pop     ebx
  016FBB  c3                       retn

main_:  ; 16FBC
  016FBC  53                       push    ebx
  016FBD  51                       push    ecx
  016FBE  56                       push    esi
  016FBF  57                       push    edi
  016FC0  55                       push    ebp
  016FC1  89 e5                    mov     ebp, esp
  016FC3  83 ec 08                 sub     esp, 8
  016FC6  83 e4 f8                 and     esp, 0FFFFFFF8h
  016FC9  89 c1                    mov     ecx, eax
  016FCB  e8 68 01 00 00           call    StartUp_; D:\SOURCE\PREY\preymain.c
  016FD0  31 ff                    xor     edi, edi
  016FD2  83 f9 01                 cmp     ecx, 1
  016FD5  7e 08                    jle     short loc_16FDF
  016FD7  8b 42 04                 mov     eax, [edx+4]
  016FDA  e8 5d ff ff ff           call    LoadPreyMap_; D:\SOURCE\PREY\preymain.c
  016FDF  31 d2                    xor     edx, edx
  016FE1  89 15 00 3d 0d 00        mov     _Timer, edx; D:\SOURCE\PREY\preymain.c
  016FE7  a1 00 3d 0d 00           mov     eax, _Timer; D:\SOURCE\PREY\preymain.c
  016FEC  89 44 24 04              mov     [esp+8+var_4], eax
  016FF0  89 15 0c 3d 0d 00        mov     _frames, edx; D:\SOURCE\PREY\preymain.c
  016FF6  80 3d c1 40 0e 00 00     cmp     byte_E40C1, 0
  016FFD  0f 85 f2 00 00 00        jnz     loc_170F5
  017003  e8 a0 51 00 00           call    ServiceEvents_; P:\LIBMACT\vidmsdos.c
  017008  8b 0d 00 3d 0d 00        mov     ecx, _Timer; D:\SOURCE\PREY\preymain.c
  01700E  2b 4c 24 04              sub     ecx, [esp+8+var_4]
  017012  a1 00 3d 0d 00           mov     eax, _Timer; D:\SOURCE\PREY\preymain.c
  017017  8b 15 40 26 04 00        mov     edx, _maploaded; D:\SOURCE\PREY\preymain.c
  01701D  89 44 24 04              mov     [esp+8+var_4], eax
  017021  85 d2                    test    edx, edx
  017023  74 14                    jz      short loc_17039
  017025  bb 20 37 0d 00           mov     ebx, offset _Camera; D:\SOURCE\PREY\preymain.c
  01702A  ba b8 3c 0d 00           mov     edx, offset _world; D:\SOURCE\PREY\preymain.c
  01702F  a1 f4 3e 0e 00           mov     eax, _vid; P:\LIBMACT\vidmsdos.c
  017034  e8 93 91 ff ff           call    ENGINE_DrawScene_; D:\SOURCE\PREY\engine.c
  017039  8b 15 00 3d 0d 00        mov     edx, _Timer; D:\SOURCE\PREY\preymain.c
  01703F  a1 f4 3e 0e 00           mov     eax, _vid; P:\LIBMACT\vidmsdos.c
  017044  e8 cb 09 00 00           call    CLI_Update_; D:\SOURCE\PREY\cli.c
  017049  85 c9                    test    ecx, ecx
  01704B  7e 31                    jle     short loc_1707E
  01704D  e8 56 51 00 00           call    ServiceEvents_; P:\LIBMACT\vidmsdos.c
  017052  ba 20 37 0d 00           mov     edx, offset _Camera; D:\SOURCE\PREY\preymain.c
  017057  b8 b8 3c 0d 00           mov     eax, offset _world; D:\SOURCE\PREY\preymain.c
  01705C  e8 8f c7 ff ff           call    KeyboardControl_; D:\SOURCE\PREY\input.c
  017061  a1 40 26 04 00           mov     eax, _maploaded; D:\SOURCE\PREY\preymain.c
  017066  49                       dec     ecx
  017067  85 c0                    test    eax, eax
  017069  74 0f                    jz      short loc_1707A
  01706B  ba 20 37 0d 00           mov     edx, offset _Camera; D:\SOURCE\PREY\preymain.c
  017070  a1 e4 3c 0d 00           mov     eax, dword_D3CE4
  017075  e8 3a 2b 00 00           call    PlayerTryMove_; D:\SOURCE\PREY\actor.c
  01707A  85 c9                    test    ecx, ecx
  01707C  7f cf                    jg      short loc_1704D
  01707E  b8 20 37 0d 00           mov     eax, offset _Camera; D:\SOURCE\PREY\preymain.c
  017083  e8 48 fe ff ff           call    UpdateDemo_; D:\SOURCE\PREY\preymain.c
  017088  e8 23 50 00 00           call    VID_UpdateScreen_; P:\LIBMACT\vidmsdos.c
  01708D  8b 1d 0c 3d 0d 00        mov     ebx, _frames; D:\SOURCE\PREY\preymain.c
  017093  43                       inc     ebx
  017094  8b 0d 10 26 04 00        mov     ecx, _timing; D:\SOURCE\PREY\input.c
  01709A  89 1d 0c 3d 0d 00        mov     _frames, ebx; D:\SOURCE\PREY\preymain.c
  0170A0  85 c9                    test    ecx, ecx
  0170A2  74 17                    jz      short loc_170BB
  0170A4  31 f6                    xor     esi, esi
  0170A6  bf 01 00 00 00           mov     edi, 1
  0170AB  89 35 10 26 04 00        mov     _timing, esi; D:\SOURCE\PREY\input.c
  0170B1  e8 42 9b 00 00           call    TIMELIB_StartTiming_; P:\LIBMACT\timelib.c
  0170B6  be 32 00 00 00           mov     esi, 32h ; '2'
  0170BB  85 ff                    test    edi, edi
  0170BD  74 29                    jz      short loc_170E8
  0170BF  4e                       dec     esi
  0170C0  75 26                    jnz     short loc_170E8
  0170C2  e8 9d 9b 00 00           call    TIMELIB_StopTiming_; P:\LIBMACT\timelib.c
  0170C7  89 04 24                 mov     [esp+8+var_8], eax
  0170CA  db 04 24                 fild    [esp+8+var_8]
  0170CD  dc 3d da 04 04 00        fdivr   dbl_404DA
  0170D3  83 ec 08                 sub     esp, 8
  0170D6  dd 1c 24                 fstp    [esp+10h+var_10]
  0170D9  68 d0 04 04 00           push    offset aTimeF; "time = %f"
  0170DE  31 ff                    xor     edi, edi
  0170E0  e8 87 08 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  0170E5  83 c4 0c                 add     esp, 0Ch
  0170E8  80 3d c1 40 0e 00 00     cmp     byte_E40C1, 0
  0170EF  0f 84 0e ff ff ff        jz      loc_17003
  0170F5  a1 08 3d 0d 00           mov     eax, _TimerID; D:\SOURCE\PREY\preymain.c
  0170FA  e8 75 9c 00 00           call    TIME_RemoveTimer_; P:\LIBMACT\time_dos.c
  0170FF  e8 3c 90 ff ff           call    ENGINE_Shutdown_; D:\SOURCE\PREY\engine.c
  017104  e8 5f 64 00 00           call    KB_Shutdown_; P:\LIBMACT\keyboard.c
  017109  e8 9e 09 00 00           call    CLI_Shutdown_; D:\SOURCE\PREY\cli.c
  01710E  e8 51 4f 00 00           call    VID_Shutdown_; P:\LIBMACT\vidmsdos.c
  017113  e8 c0 7f 00 00           call    CONTROL_Shutdown_; P:\LIBMACT\control.c
  017118  a1 18 3d 0d 00           mov     eax, _mainzone; D:\SOURCE\PREY\preymain.c
  01711D  e8 5a 95 00 00           call    Z_FreeZone_; P:\LIBMACT\zone.c
  017122  e8 09 94 00 00           call    Z_ShutDown_; P:\LIBMACT\zone.c
  017127  89 ec                    mov     esp, ebp
  017129  5d                       pop     ebp
  01712A  5f                       pop     edi
  01712B  5e                       pop     esi
  01712C  59                       pop     ecx
  01712D  5b                       pop     ebx
  01712E  c3                       retn
  01712F  90                       nop

GetTime_:  ; 17130
  017130  a1 00 3d 0d 00           mov     eax, _Timer; D:\SOURCE\PREY\preymain.c
  017135  c3                       retn
  017136  8b c0                    mov     eax, eax

StartUp_:  ; 17138
  017138  53                       push    ebx
  017139  51                       push    ecx
  01713A  52                       push    edx
  01713B  b8 20 a1 07 00           mov     eax, offset unk_7A120
  017140  e8 9f 93 00 00           call    Z_Init_; P:\LIBMACT\zone.c
  017145  a3 18 3d 0d 00           mov     _mainzone, eax; D:\SOURCE\PREY\preymain.c
  01714A  b8 e4 04 04 00           mov     eax, (offset aTemactWad+2); "mact.wad"
  01714F  bb 01 00 00 00           mov     ebx, 1
  017154  e8 e3 53 00 00           call    WAD_InitFile_; P:\LIBMACT\wad.c
  017159  b8 f0 04 04 00           mov     eax, (offset aPal+3); "PAL"
  01715E  8b 15 18 3d 0d 00        mov     edx, _mainzone; D:\SOURCE\PREY\preymain.c
  017164  e8 1f 57 00 00           call    WAD_CacheLumpName_; P:\LIBMACT\wad.c
  017169  a3 10 3d 0d 00           mov     _Palette, eax; D:\SOURCE\PREY\preymain.c
  01716E  e8 dd 50 00 00           call    MOUSE_Init_; P:\LIBMACT\vidmsdos.c
  017173  e8 68 63 00 00           call    KB_Startup_; P:\LIBMACT\keyboard.c
  017178  b8 b8 3c 0d 00           mov     eax, offset _world; D:\SOURCE\PREY\preymain.c
  01717D  bb 01 00 00 00           mov     ebx, 1
  017182  e8 89 8e ff ff           call    ENGINE_Init_; D:\SOURCE\PREY\engine.c
  017187  e8 0c 34 00 00           call    InitBlockerList_; D:\SOURCE\PREY\actor.c
  01718C  e8 1f 34 00 00           call    InitActorList_; D:\SOURCE\PREY\actor.c
  017191  b8 f4 04 04 00           mov     eax, offset aFont; "FONT"
  017196  8b 15 18 3d 0d 00        mov     edx, _mainzone; D:\SOURCE\PREY\preymain.c
  01719C  e8 e7 56 00 00           call    WAD_CacheLumpName_; P:\LIBMACT\wad.c
  0171A1  ba 64 00 00 00           mov     edx, 64h ; 'd'
  0171A6  8b 0d 10 3d 0d 00        mov     ecx, _Palette; D:\SOURCE\PREY\preymain.c
  0171AC  89 c3                    mov     ebx, eax
  0171AE  89 c8                    mov     eax, ecx
  0171B0  e8 a3 08 00 00           call    CLI_Startup_; D:\SOURCE\PREY\cli.c
  0171B5  ba 00 3d 0d 00           mov     edx, offset _Timer; D:\SOURCE\PREY\preymain.c
  0171BA  b8 64 00 00 00           mov     eax, 64h ; 'd'
  0171BF  e8 24 9b 00 00           call    TIME_AddTimer_; P:\LIBMACT\time_dos.c
  0171C4  8b 1d 80 26 04 00        mov     ebx, _videosize; D:\SOURCE\PREY\cli.c
  0171CA  31 d2                    xor     edx, edx
  0171CC  a3 08 3d 0d 00           mov     _TimerID, eax; D:\SOURCE\PREY\preymain.c
  0171D1  8a 15 84 26 04 00        mov     dl, _videotype; D:\SOURCE\PREY\cli.c
  0171D7  a1 10 3d 0d 00           mov     eax, _Palette; D:\SOURCE\PREY\preymain.c
  0171DC  e8 df 4d 00 00           call    VID_Init_; P:\LIBMACT\vidmsdos.c
  0171E1  bb 64 00 00 00           mov     ebx, 64h ; 'd'
  0171E6  ba 30 71 01 00           mov     edx, offset GetTime_; D:\SOURCE\PREY\preymain.c
  0171EB  b8 01 00 00 00           mov     eax, 1
  0171F0  e8 2f 7d 00 00           call    CONTROL_Startup_; P:\LIBMACT\control.c
  0171F5  31 d2                    xor     edx, edx
  0171F7  31 c0                    xor     eax, eax
  0171F9  e8 2a 75 00 00           call    CONTROL_DefineFlag_; P:\LIBMACT\control.c
  0171FE  b8 01 00 00 00           mov     eax, 1
  017203  31 d2                    xor     edx, edx
  017205  e8 1e 75 00 00           call    CONTROL_DefineFlag_; P:\LIBMACT\control.c
  01720A  b8 02 00 00 00           mov     eax, 2
  01720F  31 d2                    xor     edx, edx
  017211  31 db                    xor     ebx, ebx
  017213  e8 10 75 00 00           call    CONTROL_DefineFlag_; P:\LIBMACT\control.c
  017218  31 d2                    xor     edx, edx
  01721A  31 c0                    xor     eax, eax
  01721C  e8 6b 75 00 00           call    CONTROL_MapButton_; P:\LIBMACT\control.c
  017221  ba 01 00 00 00           mov     edx, 1
  017226  31 db                    xor     ebx, ebx
  017228  89 d0                    mov     eax, edx
  01722A  e8 5d 75 00 00           call    CONTROL_MapButton_; P:\LIBMACT\control.c
  01722F  ba 02 00 00 00           mov     edx, 2
  017234  31 db                    xor     ebx, ebx
  017236  89 d0                    mov     eax, edx
  017238  e8 4f 75 00 00           call    CONTROL_MapButton_; P:\LIBMACT\control.c
  01723D  5a                       pop     edx
  01723E  59                       pop     ecx
  01723F  5b                       pop     ebx
  017240  c3                       retn
  017241  8d 40 00                 lea     eax, [eax+0]

ShutDown_:  ; 17244
  017244  a1 08 3d 0d 00           mov     eax, _TimerID; D:\SOURCE\PREY\preymain.c
  017249  e8 26 9b 00 00           call    TIME_RemoveTimer_; P:\LIBMACT\time_dos.c
  01724E  e8 ed 8e ff ff           call    ENGINE_Shutdown_; D:\SOURCE\PREY\engine.c
  017253  e8 10 63 00 00           call    KB_Shutdown_; P:\LIBMACT\keyboard.c
  017258  e8 4f 08 00 00           call    CLI_Shutdown_; D:\SOURCE\PREY\cli.c
  01725D  e8 02 4e 00 00           call    VID_Shutdown_; P:\LIBMACT\vidmsdos.c
  017262  e8 71 7e 00 00           call    CONTROL_Shutdown_; P:\LIBMACT\control.c
  017267  a1 18 3d 0d 00           mov     eax, _mainzone; D:\SOURCE\PREY\preymain.c
  01726C  e8 0b 94 00 00           call    Z_FreeZone_; P:\LIBMACT\zone.c
  017271  e9 ba 92 00 00           jmp     Z_ShutDown_; P:\LIBMACT\zone.c
  017276  00 00 00 00 00 00 00 00 00 00 align 10h
