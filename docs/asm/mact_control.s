
CONTROL_GetMouseDelta_:  ; 1DD90
  01DD90  53                       push    ebx
  01DD91  51                       push    ecx
  01DD92  56                       push    esi
  01DD93  89 c6                    mov     esi, eax
  01DD95  89 d3                    mov     ebx, edx
  01DD97  e8 4c e4 ff ff           call    MOUSE_GetDelta_; P:\LIBMACT\vidmsdos.c
  01DD9C  c1 26 05                 shl     dword ptr [esi], 5
  01DD9F  c1 23 06                 shl     dword ptr [ebx], 6
  01DDA2  8b 06                    mov     eax, [esi]
  01DDA4  99                       cdq
  01DDA5  31 d0                    xor     eax, edx
  01DDA7  29 d0                    sub     eax, edx
  01DDA9  89 c1                    mov     ecx, eax
  01DDAB  8b 03                    mov     eax, [ebx]
  01DDAD  99                       cdq
  01DDAE  31 d0                    xor     eax, edx
  01DDB0  29 d0                    sub     eax, edx
  01DDB2  39 c1                    cmp     ecx, eax
  01DDB4  7e 12                    jle     short loc_1DDC8
  01DDB6  8b 03                    mov     eax, [ebx]
  01DDB8  89 c2                    mov     edx, eax
  01DDBA  b9 03 00 00 00           mov     ecx, 3
  01DDBF  c1 fa 1f                 sar     edx, 1Fh
  01DDC2  f7 f9                    idiv    ecx
  01DDC4  89 03                    mov     [ebx], eax
  01DDC6  eb 10                    jmp     short loc_1DDD8
  01DDC8  8b 06                    mov     eax, [esi]
  01DDCA  89 c2                    mov     edx, eax
  01DDCC  bb 03 00 00 00           mov     ebx, 3
  01DDD1  c1 fa 1f                 sar     edx, 1Fh
  01DDD4  f7 fb                    idiv    ebx
  01DDD6  89 06                    mov     [esi], eax
  01DDD8  b9 0f 00 00 00           mov     ecx, 0Fh
  01DDDD  8b 1d 38 2d 04 00        mov     ebx, _CONTROL_MouseSensitivity; P:\LIBMACT\control.c
  01DDE3  8b 06                    mov     eax, [esi]
  01DDE5  f7 eb                    imul    ebx
  01DDE7  0f ad d0                 shrd    eax, edx, cl
  01DDEA  89 06                    mov     [esi], eax
  01DDEC  5e                       pop     esi
  01DDED  59                       pop     ecx
  01DDEE  5b                       pop     ebx
  01DDEF  c3                       retn

CONTROL_GetMouseSensitivity_:  ; 1DDF0
  01DDF0  a1 38 2d 04 00           mov     eax, _CONTROL_MouseSensitivity; P:\LIBMACT\control.c
  01DDF5  2d 00 10 00 00           sub     eax, 1000h
  01DDFA  c3                       retn
  01DDFB  90                       nop

CONTROL_SetMouseSensitivity_:  ; 1DDFC
  01DDFC  05 00 10 00 00           add     eax, 1000h
  01DE01  a3 38 2d 04 00           mov     _CONTROL_MouseSensitivity, eax; P:\LIBMACT\control.c
  01DE06  c3                       retn
  01DE07  90                       nop

CONTROL_GetMouseButtons_:  ; 1DE08
  01DE08  e9 17 e4 ff ff           jmp     MOUSE_GetButtons_; P:\LIBMACT\vidmsdos.c
  01DE0D  8d 40 00                 lea     eax, [eax+0]

CONTROL_StartMouse_:  ; 1DE10
  01DE10  e9 3b e4 ff ff           jmp     MOUSE_Init_; P:\LIBMACT\vidmsdos.c
  01DE15  8d 40 00                 lea     eax, [eax+0]

CONTROL_GetJoyAbs_:  ; 1DE18
  01DE18  51                       push    ecx
  01DE19  56                       push    esi
  01DE1A  57                       push    edi
  01DE1B  55                       push    ebp
  01DE1C  83 ec 04                 sub     esp, 4
  01DE1F  89 14 24                 mov     [esp+14h+var_14], edx
  01DE22  89 dd                    mov     ebp, ebx
  01DE24  66 85 c0                 test    ax, ax
  01DE27  74 31                    jz      short loc_1DE5A
  01DE29  b7 02                    mov     bh, 2
  01DE2B  31 c9                    xor     ecx, ecx
  01DE2D  b0 08                    mov     al, 8
  01DE2F  66 89 0d 20 30 04 00     mov     _Joy_x, cx; joystick.asm
  01DE36  66 89 0d 22 30 04 00     mov     _Joy_y, cx; joystick.asm
  01DE3D  b1 03                    mov     cl, 3
  01DE3F  88 3d 1e 30 04 00        mov     _Joy_xs, bh; joystick.asm
  01DE45  88 0d 1f 30 04 00        mov     _Joy_ys, cl; joystick.asm
  01DE4B  b5 04                    mov     ch, 4
  01DE4D  a2 1d 30 04 00           mov     _Joy_yb, al; joystick.asm
  01DE52  88 2d 1c 30 04 00        mov     _Joy_xb, ch; joystick.asm
  01DE58  eb 2a                    jmp     short loc_1DE84
  01DE5A  b2 01                    mov     dl, 1
  01DE5C  b3 02                    mov     bl, 2
  01DE5E  66 a3 20 30 04 00        mov     _Joy_x, ax; joystick.asm
  01DE64  66 a3 22 30 04 00        mov     _Joy_y, ax; joystick.asm
  01DE6A  88 15 1f 30 04 00        mov     _Joy_ys, dl; joystick.asm
  01DE70  88 15 1c 30 04 00        mov     _Joy_xb, dl; joystick.asm
  01DE76  30 e4                    xor     ah, ah
  01DE78  88 1d 1d 30 04 00        mov     _Joy_yb, bl; joystick.asm
  01DE7E  88 25 1e 30 04 00        mov     _Joy_xs, ah; joystick.asm
  01DE84  e8 03 54 00 00           call    JoyStick_Vals_; joystick.asm
  01DE89  8b 14 24                 mov     edx, [esp+14h+var_14]
  01DE8C  66 a1 20 30 04 00        mov     ax, _Joy_x; joystick.asm
  01DE92  66 89 02                 mov     [edx], ax
  01DE95  66 a1 22 30 04 00        mov     ax, _Joy_y; joystick.asm
  01DE9B  66 89 45 00              mov     [ebp+0], ax
  01DE9F  83 c4 04                 add     esp, 4
  01DEA2  5d                       pop     ebp
  01DEA3  5f                       pop     edi
  01DEA4  5e                       pop     esi
  01DEA5  59                       pop     ecx
  01DEA6  c3                       retn
  01DEA7  90                       nop

CONTROL_GetJoyDelta_:  ; 1DEA8
  01DEA8  51                       push    ecx
  01DEA9  56                       push    esi
  01DEAA  57                       push    edi
  01DEAB  83 ec 08                 sub     esp, 8
  01DEAE  89 d6                    mov     esi, edx
  01DEB0  89 d9                    mov     ecx, ebx
  01DEB2  31 ff                    xor     edi, edi
  01DEB4  8d 5c 24 04              lea     ebx, [esp+14h+var_10]
  01DEB8  66 89 c7                 mov     di, ax
  01DEBB  89 e2                    mov     edx, esp
  01DEBD  89 f8                    mov     eax, edi
  01DEBF  e8 54 ff ff ff           call    CONTROL_GetJoyAbs_; P:\LIBMACT\control.c
  01DEC4  8d 04 bd 00 00 00 00     lea     eax, ds:0[edi*4]
  01DECB  29 f8                    sub     eax, edi
  01DECD  ba 68 42 0e 00           mov     edx, offset _JoyDefs; P:\LIBMACT\control.c
  01DED2  c1 e0 03                 shl     eax, 3
  01DED5  01 c2                    add     edx, eax
  01DED7  8b 04 24                 mov     eax, [esp+14h+var_14]
  01DEDA  66 3b 42 04              cmp     ax, [edx+4]
  01DEDE  73 35                    jnb     short loc_1DF15
  01DEE0  66 8b 3a                 mov     di, [edx]
  01DEE3  66 39 f8                 cmp     ax, di
  01DEE6  73 03                    jnb     short loc_1DEEB
  01DEE8  89 3c 24                 mov     [esp+14h+var_14], edi
  01DEEB  8b 04 24                 mov     eax, [esp+14h+var_14]
  01DEEE  66 8b 5a 04              mov     bx, [edx+4]
  01DEF2  29 d8                    sub     eax, ebx
  01DEF4  89 c7                    mov     edi, eax
  01DEF6  f7 df                    neg     edi
  01DEF8  89 3c 24                 mov     [esp+14h+var_14], edi
  01DEFB  89 f8                    mov     eax, edi
  01DEFD  66 8b 5a 10              mov     bx, [edx+10h]
  01DF01  0f af c3                 imul    eax, ebx
  01DF04  89 04 24                 mov     [esp+14h+var_14], eax
  01DF07  31 c0                    xor     eax, eax
  01DF09  66 8b 04 24              mov     ax, word ptr [esp+14h+var_14]
  01DF0D  89 c3                    mov     ebx, eax
  01DF0F  f7 db                    neg     ebx
  01DF11  89 1e                    mov     [esi], ebx
  01DF13  eb 3a                    jmp     short loc_1DF4F
  01DF15  66 3b 42 08              cmp     ax, [edx+8]
  01DF19  76 2e                    jbe     short loc_1DF49
  01DF1B  66 8b 5a 0c              mov     bx, [edx+0Ch]
  01DF1F  66 39 d8                 cmp     ax, bx
  01DF22  76 03                    jbe     short loc_1DF27
  01DF24  89 1c 24                 mov     [esp+14h+var_14], ebx
  01DF27  8b 3c 24                 mov     edi, [esp+14h+var_14]
  01DF2A  66 8b 42 08              mov     ax, [edx+8]
  01DF2E  29 c7                    sub     edi, eax
  01DF30  89 3c 24                 mov     [esp+14h+var_14], edi
  01DF33  89 f8                    mov     eax, edi
  01DF35  66 8b 5a 14              mov     bx, [edx+14h]
  01DF39  0f af c3                 imul    eax, ebx
  01DF3C  89 04 24                 mov     [esp+14h+var_14], eax
  01DF3F  31 c0                    xor     eax, eax
  01DF41  66 8b 04 24              mov     ax, word ptr [esp+14h+var_14]
  01DF45  89 06                    mov     [esi], eax
  01DF47  eb 06                    jmp     short loc_1DF4F
  01DF49  c7 06 00 00 00 00        mov     dword ptr [esi], 0
  01DF4F  8b 44 24 04              mov     eax, [esp+14h+var_10]
  01DF53  66 3b 42 06              cmp     ax, [edx+6]
  01DF57  73 3b                    jnb     short loc_1DF94
  01DF59  66 8b 5a 02              mov     bx, [edx+2]
  01DF5D  66 39 d8                 cmp     ax, bx
  01DF60  73 04                    jnb     short loc_1DF66
  01DF62  89 5c 24 04              mov     [esp+14h+var_10], ebx
  01DF66  8b 44 24 04              mov     eax, [esp+14h+var_10]
  01DF6A  66 8b 72 06              mov     si, [edx+6]
  01DF6E  29 f0                    sub     eax, esi
  01DF70  89 c7                    mov     edi, eax
  01DF72  f7 df                    neg     edi
  01DF74  89 7c 24 04              mov     [esp+14h+var_10], edi
  01DF78  89 f8                    mov     eax, edi
  01DF7A  66 8b 5a 12              mov     bx, [edx+12h]
  01DF7E  0f af c3                 imul    eax, ebx
  01DF81  89 44 24 04              mov     [esp+14h+var_10], eax
  01DF85  31 c0                    xor     eax, eax
  01DF87  66 8b 44 24 04           mov     ax, word ptr [esp+14h+var_10]
  01DF8C  89 c6                    mov     esi, eax
  01DF8E  f7 de                    neg     esi
  01DF90  89 31                    mov     [ecx], esi
  01DF92  eb 44                    jmp     short loc_1DFD8
  01DF94  66 3b 42 0a              cmp     ax, [edx+0Ah]
  01DF98  76 38                    jbe     short loc_1DFD2
  01DF9A  66 8b 5a 0e              mov     bx, [edx+0Eh]
  01DF9E  66 39 d8                 cmp     ax, bx
  01DFA1  76 04                    jbe     short loc_1DFA7
  01DFA3  89 5c 24 04              mov     [esp+14h+var_10], ebx
  01DFA7  8b 74 24 04              mov     esi, [esp+14h+var_10]
  01DFAB  66 8b 42 0a              mov     ax, [edx+0Ah]
  01DFAF  29 c6                    sub     esi, eax
  01DFB1  89 74 24 04              mov     [esp+14h+var_10], esi
  01DFB5  89 f0                    mov     eax, esi
  01DFB7  66 8b 7a 16              mov     di, [edx+16h]
  01DFBB  0f af c7                 imul    eax, edi
  01DFBE  89 44 24 04              mov     [esp+14h+var_10], eax
  01DFC2  31 c0                    xor     eax, eax
  01DFC4  66 8b 44 24 04           mov     ax, word ptr [esp+14h+var_10]
  01DFC9  89 01                    mov     [ecx], eax
  01DFCB  83 c4 08                 add     esp, 8
  01DFCE  5f                       pop     edi
  01DFCF  5e                       pop     esi
  01DFD0  59                       pop     ecx
  01DFD1  c3                       retn
  01DFD2  c7 01 00 00 00 00        mov     dword ptr [ecx], 0
  01DFD8  83 c4 08                 add     esp, 8
  01DFDB  5f                       pop     edi
  01DFDC  5e                       pop     esi
  01DFDD  59                       pop     ecx
  01DFDE  c3                       retn
  01DFDF  90                       nop

CONTROL_JoyButtons_:  ; 1DFE0
  01DFE0  53                       push    ebx
  01DFE1  52                       push    edx
  01DFE2  89 c3                    mov     ebx, eax
  01DFE4  ba 01 02 00 00           mov     edx, 201h
  01DFE9  29 c0                    sub     eax, eax
  01DFEB  ec                       in      al, dx; Game I/O port
  01DFEC  66 85 db                 test    bx, bx
  01DFEF  74 05                    jz      short loc_1DFF6
  01DFF1  c0 e8 06                 shr     al, 6
  01DFF4  eb 03                    jmp     short loc_1DFF9
  01DFF6  c0 e8 04                 shr     al, 4
  01DFF9  83 3d 24 2d 04 00 00     cmp     _CONTROL_GamePadPresent, 0; P:\LIBMACT\control.c
  01E000  74 09                    jz      short loc_1E00B
  01E002  66 85 db                 test    bx, bx
  01E005  75 04                    jnz     short loc_1E00B
  01E007  b3 0f                    mov     bl, 0Fh
  01E009  eb 02                    jmp     short loc_1E00D
  01E00B  b3 03                    mov     bl, 3
  01E00D  20 d8                    and     al, bl
  01E00F  30 d8                    xor     al, bl
  01E011  5a                       pop     edx
  01E012  5b                       pop     ebx
  01E013  c3                       retn

CONTROL_SetJoyScale_:  ; 1E014
  01E014  53                       push    ebx
  01E015  51                       push    ecx
  01E016  52                       push    edx
  01E017  56                       push    esi
  01E018  83 3d 24 2d 04 00 00     cmp     _CONTROL_GamePadPresent, 0; P:\LIBMACT\control.c
  01E01F  74 07                    jz      short loc_1E028
  01E021  bb 00 0a 00 00           mov     ebx, 0A00h
  01E026  eb 05                    jmp     short loc_1E02D
  01E028  bb 00 20 00 00           mov     ebx, 2000h
  01E02D  25 ff ff 00 00           and     eax, 0FFFFh
  01E032  8d 0c 85 00 00 00 00     lea     ecx, ds:0[eax*4]
  01E039  29 c1                    sub     ecx, eax
  01E03B  be 68 42 0e 00           mov     esi, offset _JoyDefs; P:\LIBMACT\control.c
  01E040  c1 e1 03                 shl     ecx, 3
  01E043  01 ce                    add     esi, ecx
  01E045  31 c0                    xor     eax, eax
  01E047  31 c9                    xor     ecx, ecx
  01E049  66 8b 46 04              mov     ax, [esi+4]
  01E04D  66 8b 0e                 mov     cx, [esi]
  01E050  29 c8                    sub     eax, ecx
  01E052  89 c1                    mov     ecx, eax
  01E054  75 05                    jnz     short loc_1E05B
  01E056  b9 01 00 00 00           mov     ecx, 1
  01E05B  89 da                    mov     edx, ebx
  01E05D  89 d8                    mov     eax, ebx
  01E05F  c1 fa 1f                 sar     edx, 1Fh
  01E062  f7 f9                    idiv    ecx
  01E064  31 c9                    xor     ecx, ecx
  01E066  66 89 46 10              mov     [esi+10h], ax
  01E06A  31 c0                    xor     eax, eax
  01E06C  66 8b 4e 0c              mov     cx, [esi+0Ch]
  01E070  66 8b 46 08              mov     ax, [esi+8]
  01E074  29 c1                    sub     ecx, eax
  01E076  75 05                    jnz     short loc_1E07D
  01E078  b9 01 00 00 00           mov     ecx, 1
  01E07D  89 da                    mov     edx, ebx
  01E07F  89 d8                    mov     eax, ebx
  01E081  c1 fa 1f                 sar     edx, 1Fh
  01E084  f7 f9                    idiv    ecx
  01E086  31 c9                    xor     ecx, ecx
  01E088  66 89 46 14              mov     [esi+14h], ax
  01E08C  31 c0                    xor     eax, eax
  01E08E  66 8b 4e 06              mov     cx, [esi+6]
  01E092  66 8b 46 02              mov     ax, [esi+2]
  01E096  29 c1                    sub     ecx, eax
  01E098  75 05                    jnz     short loc_1E09F
  01E09A  b9 01 00 00 00           mov     ecx, 1
  01E09F  89 da                    mov     edx, ebx
  01E0A1  89 d8                    mov     eax, ebx
  01E0A3  c1 fa 1f                 sar     edx, 1Fh
  01E0A6  f7 f9                    idiv    ecx
  01E0A8  31 c9                    xor     ecx, ecx
  01E0AA  66 89 46 12              mov     [esi+12h], ax
  01E0AE  31 c0                    xor     eax, eax
  01E0B0  66 8b 4e 0e              mov     cx, [esi+0Eh]
  01E0B4  66 8b 46 0a              mov     ax, [esi+0Ah]
  01E0B8  29 c1                    sub     ecx, eax
  01E0BA  75 05                    jnz     short loc_1E0C1
  01E0BC  b9 01 00 00 00           mov     ecx, 1
  01E0C1  89 da                    mov     edx, ebx
  01E0C3  89 d8                    mov     eax, ebx
  01E0C5  c1 fa 1f                 sar     edx, 1Fh
  01E0C8  f7 f9                    idiv    ecx
  01E0CA  66 89 46 16              mov     [esi+16h], ax
  01E0CE  5e                       pop     esi
  01E0CF  5a                       pop     edx
  01E0D0  59                       pop     ecx
  01E0D1  5b                       pop     ebx
  01E0D2  c3                       retn
  01E0D3  90                       nop

CONTROL_SetupJoy_:  ; 1E0D4
  01E0D4  56                       push    esi
  01E0D5  57                       push    edi
  01E0D6  89 c7                    mov     edi, eax
  01E0D8  89 ce                    mov     esi, ecx
  01E0DA  89 d8                    mov     eax, ebx
  01E0DC  31 c9                    xor     ecx, ecx
  01E0DE  66 89 f9                 mov     cx, di
  01E0E1  8d 1c 8d 00 00 00 00     lea     ebx, ds:0[ecx*4]
  01E0E8  29 cb                    sub     ebx, ecx
  01E0EA  c1 e3 03                 shl     ebx, 3
  01E0ED  81 c3 68 42 0e 00        add     ebx, offset _JoyDefs; P:\LIBMACT\control.c
  01E0F3  66 89 13                 mov     [ebx], dx
  01E0F6  66 89 43 0c              mov     [ebx+0Ch], ax
  01E0FA  25 ff ff 00 00           and     eax, 0FFFFh
  01E0FF  81 e2 ff ff 00 00        and     edx, 0FFFFh
  01E105  29 d0                    sub     eax, edx
  01E107  89 c2                    mov     edx, eax
  01E109  bf 03 00 00 00           mov     edi, 3
  01E10E  c1 fa 1f                 sar     edx, 1Fh
  01E111  f7 ff                    idiv    edi
  01E113  8b 54 24 10              mov     edx, [esp+8+arg_4]
  01E117  29 c2                    sub     edx, eax
  01E119  66 89 53 04              mov     [ebx+4], dx
  01E11D  8b 54 24 10              mov     edx, [esp+8+arg_4]
  01E121  01 c2                    add     edx, eax
  01E123  8b 44 24 0c              mov     eax, [esp+8+arg_0]
  01E127  66 89 53 08              mov     [ebx+8], dx
  01E12B  31 d2                    xor     edx, edx
  01E12D  66 89 43 0e              mov     [ebx+0Eh], ax
  01E131  31 c0                    xor     eax, eax
  01E133  66 89 f2                 mov     dx, si
  01E136  66 8b 44 24 0c           mov     ax, word ptr [esp+8+arg_0]
  01E13B  29 d0                    sub     eax, edx
  01E13D  89 c2                    mov     edx, eax
  01E13F  c1 fa 1f                 sar     edx, 1Fh
  01E142  f7 ff                    idiv    edi
  01E144  8b 54 24 14              mov     edx, [esp+8+arg_8]
  01E148  29 c2                    sub     edx, eax
  01E14A  66 89 53 06              mov     [ebx+6], dx
  01E14E  8b 54 24 14              mov     edx, [esp+8+arg_8]
  01E152  66 89 73 02              mov     [ebx+2], si
  01E156  01 c2                    add     edx, eax
  01E158  89 c8                    mov     eax, ecx
  01E15A  66 89 53 0a              mov     [ebx+0Ah], dx
  01E15E  e8 b1 fe ff ff           call    CONTROL_SetJoyScale_; P:\LIBMACT\control.c
  01E163  5f                       pop     edi
  01E164  5e                       pop     esi
  01E165  c2 0c 00                 retn    0Ch
  01E168  25 e2 01 00 2f e2 01 00 25 e2 01 00 2f e2 01 00 25 e2 01 00 2f e2 01 00 25 e2 01 00 dd offset loc_1E225; jump table for switch statement
  01E184  a7 e2 01 00 b1 e2 01 00 a7 e2 01 00 b1 e2 01 00 a7 e2 01 00 b1 e2 01 00 a7 e2 01 00 dd offset loc_1E2A7; jump table for switch statement
  01E1A0  27 e3 01 00 31 e3 01 00 27 e3 01 00 31 e3 01 00 27 e3 01 00 31 e3 01 00 27 e3 01 00 dd offset loc_1E327; jump table for switch statement

CONTROL_CenterJoystick_:  ; 1E1BC
  01E1BC  51                       push    ecx
  01E1BD  83 ec 30                 sub     esp, 30h
  01E1C0  89 44 24 10              mov     [esp+34h+var_24], eax
  01E1C4  89 54 24 14              mov     [esp+34h+var_20], edx
  01E1C8  89 5c 24 0c              mov     [esp+34h+var_28], ebx
  01E1CC  ff 54 24 10              call    [esp+34h+var_24]
  01E1D0  bb 0c 00 00 00           mov     ebx, 0Ch
  01E1D5  89 e0                    mov     eax, esp
  01E1D7  31 d2                    xor     edx, edx
  01E1D9  e8 32 da ff ff           call    memset_; set386
  01E1DE  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E1E2  75 14                    jnz     short loc_1E1F8
  01E1E4  83 7c 24 04 00           cmp     [esp+34h+var_30], 0
  01E1E9  75 0d                    jnz     short loc_1E1F8
  01E1EB  89 e0                    mov     eax, esp
  01E1ED  e8 02 09 00 00           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01E1F2  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E1F6  74 ec                    jz      short loc_1E1E4
  01E1F8  8d 5c 24 1c              lea     ebx, [esp+34h+var_18]
  01E1FC  31 c0                    xor     eax, eax
  01E1FE  8d 54 24 20              lea     edx, [esp+34h+var_14]
  01E202  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E207  e8 0c fc ff ff           call    CONTROL_GetJoyAbs_; P:\LIBMACT\control.c
  01E20C  8a 54 24 08              mov     dl, [esp+34h+var_2C]
  01E210  89 e0                    mov     eax, esp
  01E212  80 fa 06                 cmp     dl, 6; switch 7 cases
  01E215  77 18                    ja      short def_1E21D; jumptable 0001E21D default case, cases 1,3,5
  01E217  31 d2                    xor     edx, edx
  01E219  8a 54 24 08              mov     dl, [esp+34h+var_2C]
  01E21D  2e ff 24 95 68 e1 01 00  jmp     cs:jpt_1E21D[edx*4]; switch jump
  01E225  c7 05 24 43 0e 00 01 00 00 00 mov     _CONTROL_UserInputCleared, 1; jumptable 0001E21D cases 0,2,4,6
  01E22F  83 38 00                 cmp     dword ptr [eax], 0; jumptable 0001E21D default case, cases 1,3,5
  01E232  74 0a                    jz      short loc_1E23E
  01E234  c7 05 28 43 0e 00 01 00 00 00 mov     dword_E4328, 1
  01E23E  83 78 04 00              cmp     dword ptr [eax+4], 0
  01E242  74 0a                    jz      short loc_1E24E
  01E244  c7 05 2c 43 0e 00 01 00 00 00 mov     dword_E432C, 1
  01E24E  ff 54 24 14              call    [esp+34h+var_20]
  01E252  bb 0c 00 00 00           mov     ebx, 0Ch
  01E257  89 e0                    mov     eax, esp
  01E259  31 d2                    xor     edx, edx
  01E25B  e8 b0 d9 ff ff           call    memset_; set386
  01E260  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E264  75 14                    jnz     short loc_1E27A
  01E266  83 7c 24 04 00           cmp     [esp+34h+var_30], 0
  01E26B  75 0d                    jnz     short loc_1E27A
  01E26D  89 e0                    mov     eax, esp
  01E26F  e8 80 08 00 00           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01E274  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E278  74 ec                    jz      short loc_1E266
  01E27A  8d 5c 24 2c              lea     ebx, [esp+34h+var_8]
  01E27E  31 c0                    xor     eax, eax
  01E280  8d 54 24 18              lea     edx, [esp+34h+var_1C]
  01E284  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E289  e8 8a fb ff ff           call    CONTROL_GetJoyAbs_; P:\LIBMACT\control.c
  01E28E  8a 74 24 08              mov     dh, [esp+34h+var_2C]
  01E292  89 e0                    mov     eax, esp
  01E294  80 fe 06                 cmp     dh, 6; switch 7 cases
  01E297  77 18                    ja      short def_1E29F; jumptable 0001E29F default case, cases 1,3,5
  01E299  31 d2                    xor     edx, edx
  01E29B  8a 54 24 08              mov     dl, [esp+34h+var_2C]
  01E29F  2e ff 24 95 84 e1 01 00  jmp     cs:jpt_1E29F[edx*4]; switch jump
  01E2A7  c7 05 24 43 0e 00 01 00 00 00 mov     _CONTROL_UserInputCleared, 1; jumptable 0001E29F cases 0,2,4,6
  01E2B1  83 38 00                 cmp     dword ptr [eax], 0; jumptable 0001E29F default case, cases 1,3,5
  01E2B4  74 0a                    jz      short loc_1E2C0
  01E2B6  c7 05 28 43 0e 00 01 00 00 00 mov     dword_E4328, 1
  01E2C0  83 78 04 00              cmp     dword ptr [eax+4], 0
  01E2C4  74 0a                    jz      short loc_1E2D0
  01E2C6  c7 05 2c 43 0e 00 01 00 00 00 mov     dword_E432C, 1
  01E2D0  ff 54 24 0c              call    [esp+34h+var_28]
  01E2D4  bb 0c 00 00 00           mov     ebx, 0Ch
  01E2D9  89 e0                    mov     eax, esp
  01E2DB  31 d2                    xor     edx, edx
  01E2DD  e8 2e d9 ff ff           call    memset_; set386
  01E2E2  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E2E6  75 14                    jnz     short loc_1E2FC
  01E2E8  83 7c 24 04 00           cmp     [esp+34h+var_30], 0
  01E2ED  75 0d                    jnz     short loc_1E2FC
  01E2EF  89 e0                    mov     eax, esp
  01E2F1  e8 fe 07 00 00           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01E2F6  83 3c 24 00              cmp     [esp+34h+var_34], 0
  01E2FA  74 ec                    jz      short loc_1E2E8
  01E2FC  8d 5c 24 24              lea     ebx, [esp+34h+var_10]
  01E300  31 c0                    xor     eax, eax
  01E302  8d 54 24 28              lea     edx, [esp+34h+var_C]
  01E306  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E30B  e8 08 fb ff ff           call    CONTROL_GetJoyAbs_; P:\LIBMACT\control.c
  01E310  8a 5c 24 08              mov     bl, [esp+34h+var_2C]
  01E314  89 e0                    mov     eax, esp
  01E316  80 fb 06                 cmp     bl, 6; switch 7 cases
  01E319  77 16                    ja      short def_1E31F; jumptable 0001E31F default case, cases 1,3,5
  01E31B  31 d2                    xor     edx, edx
  01E31D  88 da                    mov     dl, bl
  01E31F  2e ff 24 95 a0 e1 01 00  jmp     cs:jpt_1E31F[edx*4]; switch jump
  01E327  c7 05 24 43 0e 00 01 00 00 00 mov     _CONTROL_UserInputCleared, 1; jumptable 0001E31F cases 0,2,4,6
  01E331  83 38 00                 cmp     dword ptr [eax], 0; jumptable 0001E31F default case, cases 1,3,5
  01E334  74 0a                    jz      short loc_1E340
  01E336  c7 05 28 43 0e 00 01 00 00 00 mov     dword_E4328, 1
  01E340  83 78 04 00              cmp     dword ptr [eax+4], 0
  01E344  74 0a                    jz      short loc_1E350
  01E346  c7 05 2c 43 0e 00 01 00 00 00 mov     dword_E432C, 1
  01E350  31 d2                    xor     edx, edx
  01E352  66 8b 54 24 20           mov     dx, word ptr [esp+34h+var_14]
  01E357  89 d0                    mov     eax, edx
  01E359  c1 fa 1f                 sar     edx, 1Fh
  01E35C  c1 e2 02                 shl     edx, 2
  01E35F  1b c2                    sbb     eax, edx
  01E361  c1 f8 02                 sar     eax, 2
  01E364  89 c3                    mov     ebx, eax
  01E366  31 d2                    xor     edx, edx
  01E368  31 c0                    xor     eax, eax
  01E36A  66 8b 54 24 28           mov     dx, word ptr [esp+34h+var_C]
  01E36F  66 8b 44 24 18           mov     ax, word ptr [esp+34h+var_1C]
  01E374  29 d0                    sub     eax, edx
  01E376  99                       cdq
  01E377  31 d0                    xor     eax, edx
  01E379  29 d0                    sub     eax, edx
  01E37B  39 d8                    cmp     eax, ebx
  01E37D  7d 10                    jge     short loc_1E38F
  01E37F  8b 44 24 20              mov     eax, [esp+34h+var_14]
  01E383  31 d2                    xor     edx, edx
  01E385  01 c0                    add     eax, eax
  01E387  89 54 24 18              mov     [esp+34h+var_1C], edx
  01E38B  89 44 24 28              mov     [esp+34h+var_C], eax
  01E38F  31 d2                    xor     edx, edx
  01E391  66 8b 54 24 1c           mov     dx, word ptr [esp+34h+var_18]
  01E396  89 d0                    mov     eax, edx
  01E398  c1 fa 1f                 sar     edx, 1Fh
  01E39B  c1 e2 02                 shl     edx, 2
  01E39E  1b c2                    sbb     eax, edx
  01E3A0  c1 f8 02                 sar     eax, 2
  01E3A3  89 c3                    mov     ebx, eax
  01E3A5  31 d2                    xor     edx, edx
  01E3A7  31 c0                    xor     eax, eax
  01E3A9  66 8b 54 24 2c           mov     dx, word ptr [esp+34h+var_8]
  01E3AE  66 8b 44 24 24           mov     ax, word ptr [esp+34h+var_10]
  01E3B3  29 c2                    sub     edx, eax
  01E3B5  89 d0                    mov     eax, edx
  01E3B7  99                       cdq
  01E3B8  31 d0                    xor     eax, edx
  01E3BA  29 d0                    sub     eax, edx
  01E3BC  39 d8                    cmp     eax, ebx
  01E3BE  7d 10                    jge     short loc_1E3D0
  01E3C0  8b 44 24 1c              mov     eax, [esp+34h+var_18]
  01E3C4  31 db                    xor     ebx, ebx
  01E3C6  01 c0                    add     eax, eax
  01E3C8  89 5c 24 2c              mov     [esp+34h+var_8], ebx
  01E3CC  89 44 24 24              mov     [esp+34h+var_10], eax
  01E3D0  31 c0                    xor     eax, eax
  01E3D2  66 8b 44 24 1c           mov     ax, word ptr [esp+34h+var_18]
  01E3D7  31 c9                    xor     ecx, ecx
  01E3D9  50                       push    eax
  01E3DA  31 c0                    xor     eax, eax
  01E3DC  31 db                    xor     ebx, ebx
  01E3DE  66 8b 44 24 24           mov     ax, word ptr [esp+38h+var_14]
  01E3E3  31 d2                    xor     edx, edx
  01E3E5  50                       push    eax
  01E3E6  31 c0                    xor     eax, eax
  01E3E8  66 8b 4c 24 34           mov     cx, word ptr [esp+3Ch+var_8]
  01E3ED  66 8b 44 24 2c           mov     ax, word ptr [esp+3Ch+var_10]
  01E3F2  66 8b 5c 24 30           mov     bx, word ptr [esp+3Ch+var_C]
  01E3F7  50                       push    eax
  01E3F8  31 c0                    xor     eax, eax
  01E3FA  66 8b 54 24 24           mov     dx, word ptr [esp+40h+var_1C]
  01E3FF  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E404  e8 cb fc ff ff           call    CONTROL_SetupJoy_; P:\LIBMACT\control.c
  01E409  83 c4 30                 add     esp, 30h
  01E40C  59                       pop     ecx
  01E40D  c3                       retn
  01E40E  8b c0                    mov     eax, eax

CONTROL_StartJoy_:  ; 1E410
  01E410  53                       push    ebx
  01E411  51                       push    ecx
  01E412  52                       push    edx
  01E413  56                       push    esi
  01E414  83 ec 08                 sub     esp, 8
  01E417  31 f6                    xor     esi, esi
  01E419  8d 5c 24 04              lea     ebx, [esp+18h+var_14]
  01E41D  66 89 c6                 mov     si, ax
  01E420  89 e2                    mov     edx, esp
  01E422  89 f0                    mov     eax, esi
  01E424  e8 ef f9 ff ff           call    CONTROL_GetJoyAbs_; P:\LIBMACT\control.c
  01E429  8b 14 24                 mov     edx, [esp+18h+var_18]
  01E42C  66 85 d2                 test    dx, dx
  01E42F  74 0c                    jz      short loc_1E43D
  01E431  31 c0                    xor     eax, eax
  01E433  66 89 d0                 mov     ax, dx
  01E436  3d 7e 13 00 00           cmp     eax, 137Eh
  01E43B  7e 04                    jle     short loc_1E441
  01E43D  31 c0                    xor     eax, eax
  01E43F  eb 47                    jmp     short loc_1E488
  01E441  8b 5c 24 04              mov     ebx, [esp+18h+var_14]
  01E445  66 85 db                 test    bx, bx
  01E448  74 0d                    jz      short loc_1E457
  01E44A  31 d2                    xor     edx, edx
  01E44C  66 89 da                 mov     dx, bx
  01E44F  81 fa 7e 13 00 00        cmp     edx, 137Eh
  01E455  7e 0a                    jle     short loc_1E461
  01E457  31 c0                    xor     eax, eax
  01E459  83 c4 08                 add     esp, 8
  01E45C  5e                       pop     esi
  01E45D  5a                       pop     edx
  01E45E  59                       pop     ecx
  01E45F  5b                       pop     ebx
  01E460  c3                       retn
  01E461  52                       push    edx
  01E462  50                       push    eax
  01E463  89 d8                    mov     eax, ebx
  01E465  01 d8                    add     eax, ebx
  01E467  25 ff ff 00 00           and     eax, 0FFFFh
  01E46C  31 db                    xor     ebx, ebx
  01E46E  50                       push    eax
  01E46F  8b 44 24 0c              mov     eax, [esp+24h+var_18]
  01E473  31 c9                    xor     ecx, ecx
  01E475  01 c0                    add     eax, eax
  01E477  31 d2                    xor     edx, edx
  01E479  66 89 c3                 mov     bx, ax
  01E47C  89 f0                    mov     eax, esi
  01E47E  e8 51 fc ff ff           call    CONTROL_SetupJoy_; P:\LIBMACT\control.c
  01E483  b8 01 00 00 00           mov     eax, 1
  01E488  83 c4 08                 add     esp, 8
  01E48B  5e                       pop     esi
  01E48C  5a                       pop     edx
  01E48D  59                       pop     ecx
  01E48E  5b                       pop     ebx
  01E48F  c3                       retn

CONTROL_ShutJoy_:  ; 1E490
  01E490  52                       push    edx
  01E491  25 ff ff 00 00           and     eax, 0FFFFh
  01E496  31 d2                    xor     edx, edx
  01E498  89 14 85 18 43 0e 00     mov     _CONTROL_JoysPresent[eax*4], edx; P:\LIBMACT\control.c
  01E49F  5a                       pop     edx
  01E4A0  c3                       retn
  01E4A1  8d 40 00                 lea     eax, [eax+0]

CONTROL_ExternalStartup_:  ; 1E4A4
  01E4A4  53                       push    ebx
  01E4A5  52                       push    edx
  01E4A6  83 3d 2c 2d 04 00 00     cmp     _CONTROL_ExternalEnabled, 0; P:\LIBMACT\control.c
  01E4AD  0f 85 7c 00 00 00        jnz     loc_1E52F
  01E4B3  b8 00 12 04 00           mov     eax, offset aControl; "control"
  01E4B8  e8 cb d7 ff ff           call    CheckParm_; P:\LIBMACT\util_lib.c
  01E4BD  25 ff 00 00 00           and     eax, 0FFh
  01E4C2  75 15                    jnz     short loc_1E4D9
  01E4C4  68 00 12 04 00           push    offset aControl; "control"
  01E4C9  68 08 12 04 00           push    offset aControlStartup_2; "CONTROL_Startup: %s parameter is not pr"...
  01E4CE  e8 9c ea ff ff           call    printf_; printf
  01E4D3  83 c4 08                 add     esp, 8
  01E4D6  5a                       pop     edx
  01E4D7  5b                       pop     ebx
  01E4D8  c3                       retn
  01E4D9  40                       inc     eax
  01E4DA  8d 14 85 00 00 00 00     lea     edx, ds:0[eax*4]
  01E4E1  a1 7c 2d 04 00           mov     eax, __argv; argcv386
  01E4E6  8b 04 02                 mov     eax, [edx+eax]
  01E4E9  31 d2                    xor     edx, edx
  01E4EB  e8 d8 43 00 00           call    atol_; atol
  01E4F0  66 8b 10                 mov     dx, [eax]
  01E4F3  a3 34 43 0e 00           mov     _CONTROL_External, eax; P:\LIBMACT\control.c
  01E4F8  81 fa ad de 00 00        cmp     edx, 0DEADh
  01E4FE  74 11                    jz      short loc_1E511
  01E500  52                       push    edx
  01E501  68 4c 12 04 00           push    (offset aIxcontrolStart+2); "CONTROL_Startup: External API is incomp"...
  01E506  e8 64 ea ff ff           call    printf_; printf
  01E50B  83 c4 08                 add     esp, 8
  01E50E  5a                       pop     edx
  01E50F  5b                       pop     ebx
  01E510  c3                       retn
  01E511  8b 00                    mov     eax, [eax]
  01E513  c1 f8 10                 sar     eax, 10h
  01E516  50                       push    eax
  01E517  68 98 12 04 00           push    (offset aIxecontrolStar+3); "CONTROL_Startup: External controller fo"...
  01E51C  bb 01 00 00 00           mov     ebx, 1
  01E521  e8 49 ea ff ff           call    printf_; printf
  01E526  83 c4 08                 add     esp, 8
  01E529  89 1d 2c 2d 04 00        mov     _CONTROL_ExternalEnabled, ebx; P:\LIBMACT\control.c
  01E52F  5a                       pop     edx
  01E530  5b                       pop     ebx
  01E531  c3                       retn
  01E532  8b c0                    mov     eax, eax

CONTROL_ExternalSetup_:  ; 1E534
  01E534  53                       push    ebx
  01E535  51                       push    ecx
  01E536  52                       push    edx
  01E537  56                       push    esi
  01E538  31 c9                    xor     ecx, ecx
  01E53A  31 f6                    xor     esi, esi
  01E53C  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E541  8b 44 06 24              mov     eax, [esi+eax+24h]
  01E545  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01E548  74 09                    jz      short loc_1E553
  01E54A  89 ca                    mov     edx, ecx
  01E54C  31 db                    xor     ebx, ebx
  01E54E  e8 39 02 00 00           call    CONTROL_MapButton_; P:\LIBMACT\control.c
  01E553  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E558  8b 44 06 28              mov     eax, [esi+eax+28h]
  01E55C  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01E55F  74 0c                    jz      short loc_1E56D
  01E561  bb 01 00 00 00           mov     ebx, 1
  01E566  89 ca                    mov     edx, ecx
  01E568  e8 1f 02 00 00           call    CONTROL_MapButton_; P:\LIBMACT\control.c
  01E56D  41                       inc     ecx
  01E56E  83 c6 08                 add     esi, 8
  01E571  83 f9 08                 cmp     ecx, 8
  01E574  7c c6                    jl      short loc_1E53C
  01E576  5e                       pop     esi
  01E577  5a                       pop     edx
  01E578  59                       pop     ecx
  01E579  5b                       pop     ebx
  01E57A  c3                       retn
  01E57B  90                       nop

CONTROL_PollExternalButtons_:  ; 1E57C
  01E57C  53                       push    ebx
  01E57D  52                       push    edx
  01E57E  83 ec 38                 sub     esp, 38h
  01E581  83 3d 2c 2d 04 00 00     cmp     _CONTROL_ExternalEnabled, 0; P:\LIBMACT\control.c
  01E588  75 04                    jnz     short loc_1E58E
  01E58A  31 c0                    xor     eax, eax
  01E58C  eb 24                    jmp     short loc_1E5B2
  01E58E  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E593  c7 40 04 01 00 00 00     mov     dword ptr [eax+4], 1
  01E59A  89 e3                    mov     ebx, esp
  01E59C  8b 00                    mov     eax, [eax]
  01E59E  8d 54 24 1c              lea     edx, [esp+40h+var_24]
  01E5A2  c1 f8 10                 sar     eax, 10h
  01E5A5  e8 fe 44 00 00           call    int386_; int386
  01E5AA  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E5AF  8b 40 20                 mov     eax, [eax+20h]
  01E5B2  83 c4 38                 add     esp, 38h
  01E5B5  5a                       pop     edx
  01E5B6  5b                       pop     ebx
  01E5B7  c3                       retn

CONTROL_PollExternalMovement_:  ; 1E5B8
  01E5B8  53                       push    ebx
  01E5B9  51                       push    ecx
  01E5BA  52                       push    edx
  01E5BB  56                       push    esi
  01E5BC  57                       push    edi
  01E5BD  83 ec 38                 sub     esp, 38h
  01E5C0  89 c7                    mov     edi, eax
  01E5C2  83 3d 2c 2d 04 00 00     cmp     _CONTROL_ExternalEnabled, 0; P:\LIBMACT\control.c
  01E5C9  74 3a                    jz      short loc_1E605
  01E5CB  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E5D0  c7 40 04 02 00 00 00     mov     dword ptr [eax+4], 2
  01E5D7  89 e3                    mov     ebx, esp
  01E5D9  8b 00                    mov     eax, [eax]
  01E5DB  8d 54 24 1c              lea     edx, [esp+4Ch+var_30]
  01E5DF  c1 f8 10                 sar     eax, 10h
  01E5E2  e8 c1 44 00 00           call    int386_; int386
  01E5E7  8b 35 34 43 0e 00        mov     esi, _CONTROL_External; P:\LIBMACT\control.c
  01E5ED  b9 18 00 00 00           mov     ecx, 18h
  01E5F2  83 c6 08                 add     esi, 8
  01E5F5  57                       push    edi
  01E5F6  89 c8                    mov     eax, ecx
  01E5F8  c1 e9 02                 shr     ecx, 2
  01E5FB  f2 a5                    repne movsd
  01E5FD  8a c8                    mov     cl, al
  01E5FF  80 e1 03                 and     cl, 3
  01E602  f2 a4                    repne movsb
  01E604  5f                       pop     edi
  01E605  83 c4 38                 add     esp, 38h
  01E608  5f                       pop     edi
  01E609  5e                       pop     esi
  01E60A  5a                       pop     edx
  01E60B  59                       pop     ecx
  01E60C  5b                       pop     ebx
  01E60D  c3                       retn
  01E60E  8b c0                    mov     eax, eax

CONTROL_CheckRange_:  ; 1E610
  01E610  85 c0                    test    eax, eax
  01E612  7c 05                    jl      short loc_1E619
  01E614  83 f8 40                 cmp     eax, 40h ; '@'
  01E617  7c 10                    jl      short locret_1E629
  01E619  6a 40                    push    40h ; '@'
  01E61B  50                       push    eax
  01E61C  68 d4 12 04 00           push    (offset aParcontrolChec+3); "CONTROL_CheckRange : Index %d out of va"...
  01E621  e8 0e d6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01E626  83 c4 0c                 add     esp, 0Ch
  01E629  c3                       retn
  01E62A  8b c0                    mov     eax, eax

CONTROL_SetFlag_:  ; 1E62C
  01E62C  53                       push    ebx
  01E62D  51                       push    ecx
  01E62E  89 c3                    mov     ebx, eax
  01E630  e8 db ff ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E635  8a a3 28 42 0e 00        mov     ah, _CONTROL_Flags[ebx]; P:\LIBMACT\control.c
  01E63B  f6 c4 04                 test    ah, 4
  01E63E  75 16                    jnz     short loc_1E656
  01E640  88 d0                    mov     al, dl
  01E642  24 01                    and     al, 1
  01E644  88 e5                    mov     ch, ah
  01E646  80 e5 fe                 and     ch, 0FEh
  01E649  88 ec                    mov     ah, ch
  01E64B  08 c4                    or      ah, al
  01E64D  88 a3 28 42 0e 00        mov     _CONTROL_Flags[ebx], ah; P:\LIBMACT\control.c
  01E653  59                       pop     ecx
  01E654  5b                       pop     ebx
  01E655  c3                       retn
  01E656  85 d2                    test    edx, edx
  01E658  74 2f                    jz      short loc_1E689
  01E65A  f6 c4 08                 test    ah, 8
  01E65D  75 35                    jnz     short loc_1E694
  01E65F  8a 8b 28 42 0e 00        mov     cl, _CONTROL_Flags[ebx]; P:\LIBMACT\control.c
  01E665  8d 83 28 42 0e 00        lea     eax, _CONTROL_Flags[ebx]; P:\LIBMACT\control.c
  01E66B  f6 c1 01                 test    cl, 1
  01E66E  0f 94 c2                 setz    dl
  01E671  8a 28                    mov     ch, [eax]
  01E673  80 e2 01                 and     dl, 1
  01E676  80 e5 fe                 and     ch, 0FEh
  01E679  88 ee                    mov     dh, ch
  01E67B  08 d6                    or      dh, dl
  01E67D  88 30                    mov     [eax], dh
  01E67F  80 8b 28 42 0e 00 08     or      _CONTROL_Flags[ebx], 8; P:\LIBMACT\control.c
  01E686  59                       pop     ecx
  01E687  5b                       pop     ebx
  01E688  c3                       retn
  01E689  88 e2                    mov     dl, ah
  01E68B  80 e2 f7                 and     dl, 0F7h
  01E68E  88 93 28 42 0e 00        mov     _CONTROL_Flags[ebx], dl; P:\LIBMACT\control.c
  01E694  59                       pop     ecx
  01E695  5b                       pop     ebx
  01E696  c3                       retn
  01E697  90                       nop

CONTROL_KeyboardFunctionPressed_:  ; 1E698
  01E698  53                       push    ebx
  01E699  52                       push    edx
  01E69A  89 c2                    mov     edx, eax
  01E69C  e8 6f ff ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E6A1  8a a2 28 42 0e 00        mov     ah, _CONTROL_Flags[edx]; P:\LIBMACT\control.c
  01E6A7  31 db                    xor     ebx, ebx
  01E6A9  f6 c4 02                 test    ah, 2
  01E6AC  74 3c                    jz      short loc_1E6EA
  01E6AE  8a 1c 55 98 42 0e 00     mov     bl, _CONTROL_KeyMapping[edx*2]; P:\LIBMACT\control.c
  01E6B5  81 e3 ff 00 00 00        and     ebx, 0FFh
  01E6BB  80 bb c0 40 0e 00 00     cmp     _KB_KeyDown[ebx], 0; P:\LIBMACT\keyboard.c
  01E6C2  0f 95 c3                 setnz   bl
  01E6C5  81 e3 ff 00 00 00        and     ebx, 0FFh
  01E6CB  8a 14 55 99 42 0e 00     mov     dl, byte_E4299[edx*2]
  01E6D2  81 e2 ff 00 00 00        and     edx, 0FFh
  01E6D8  80 ba c0 40 0e 00 00     cmp     _KB_KeyDown[edx], 0; P:\LIBMACT\keyboard.c
  01E6DF  0f 95 c2                 setnz   dl
  01E6E2  81 e2 ff 00 00 00        and     edx, 0FFh
  01E6E8  09 d3                    or      ebx, edx
  01E6EA  89 d8                    mov     eax, ebx
  01E6EC  5a                       pop     edx
  01E6ED  5b                       pop     ebx
  01E6EE  c3                       retn
  01E6EF  90                       nop

CONTROL_ClearKeyboardFunction_:  ; 1E6F0
  01E6F0  53                       push    ebx
  01E6F1  52                       push    edx
  01E6F2  89 c2                    mov     edx, eax
  01E6F4  e8 17 ff ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E6F9  f6 82 28 42 0e 00 02     test    _CONTROL_Flags[edx], 2; P:\LIBMACT\control.c
  01E700  74 20                    jz      short loc_1E722
  01E702  31 c0                    xor     eax, eax
  01E704  8a 04 55 98 42 0e 00     mov     al, _CONTROL_KeyMapping[edx*2]; P:\LIBMACT\control.c
  01E70B  30 db                    xor     bl, bl
  01E70D  88 98 c0 40 0e 00        mov     _KB_KeyDown[eax], bl; P:\LIBMACT\keyboard.c
  01E713  31 c0                    xor     eax, eax
  01E715  8a 04 55 99 42 0e 00     mov     al, byte_E4299[edx*2]
  01E71C  88 98 c0 40 0e 00        mov     _KB_KeyDown[eax], bl; P:\LIBMACT\keyboard.c
  01E722  5a                       pop     edx
  01E723  5b                       pop     ebx
  01E724  c3                       retn
  01E725  8d 40 00                 lea     eax, [eax+0]

CONTROL_DefineFlag_:  ; 1E728
  01E728  53                       push    ebx
  01E729  51                       push    ecx
  01E72A  89 c3                    mov     ebx, eax
  01E72C  e8 df fe ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E731  8a a3 28 42 0e 00        mov     ah, _CONTROL_Flags[ebx]; P:\LIBMACT\control.c
  01E737  80 e2 01                 and     dl, 1
  01E73A  80 e4 fb                 and     ah, 0FBh
  01E73D  c0 e2 02                 shl     dl, 2
  01E740  88 e6                    mov     dh, ah
  01E742  08 d6                    or      dh, dl
  01E744  88 f1                    mov     cl, dh
  01E746  80 c9 02                 or      cl, 2
  01E749  88 cd                    mov     ch, cl
  01E74B  80 e5 e6                 and     ch, 0E6h
  01E74E  88 ab 28 42 0e 00        mov     _CONTROL_Flags[ebx], ch; P:\LIBMACT\control.c
  01E754  59                       pop     ecx
  01E755  5b                       pop     ebx
  01E756  c3                       retn
  01E757  90                       nop

CONTROL_FlagActive_:  ; 1E758
  01E758  52                       push    edx
  01E759  89 c2                    mov     edx, eax
  01E75B  e8 b0 fe ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E760  8a 82 28 42 0e 00        mov     al, _CONTROL_Flags[edx]; P:\LIBMACT\control.c
  01E766  c0 e0 06                 shl     al, 6
  01E769  c0 e8 07                 shr     al, 7
  01E76C  25 ff 00 00 00           and     eax, 0FFh
  01E771  5a                       pop     edx
  01E772  c3                       retn
  01E773  90                       nop

CONTROL_MapKey_:  ; 1E774
  01E774  51                       push    ecx
  01E775  89 c1                    mov     ecx, eax
  01E777  e8 94 fe ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E77C  88 14 4d 98 42 0e 00     mov     _CONTROL_KeyMapping[ecx*2], dl; P:\LIBMACT\control.c
  01E783  88 1c 4d 99 42 0e 00     mov     byte_E4299[ecx*2], bl
  01E78A  59                       pop     ecx
  01E78B  c3                       retn

CONTROL_MapButton_:  ; 1E78C
  01E78C  51                       push    ecx
  01E78D  89 c1                    mov     ecx, eax
  01E78F  e8 7c fe ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E794  85 d2                    test    edx, edx
  01E796  7c 05                    jl      short loc_1E79D
  01E798  83 fa 08                 cmp     edx, 8
  01E79B  7c 10                    jl      short loc_1E7AD
  01E79D  6a 08                    push    8
  01E79F  52                       push    edx
  01E7A0  68 1c 13 04 00           push    (offset aAcontrolMapbut+1); "CONTROL_MapButton : button %d out of va"...
  01E7A5  e8 8a d4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01E7AA  83 c4 0c                 add     esp, 0Ch
  01E7AD  c1 e2 03                 shl     edx, 3
  01E7B0  85 db                    test    ebx, ebx
  01E7B2  74 08                    jz      short loc_1E7BC
  01E7B4  89 8a ec 41 0e 00        mov     dword_E41EC[edx], ecx
  01E7BA  59                       pop     ecx
  01E7BB  c3                       retn
  01E7BC  89 8a e8 41 0e 00        mov     _CONTROL_DeviceButtonMapping[edx], ecx; P:\LIBMACT\control.c
  01E7C2  59                       pop     ecx
  01E7C3  c3                       retn

CONTROL_ClearFlags_:  ; 1E7C4
  01E7C4  52                       push    edx
  01E7C5  31 c0                    xor     eax, eax
  01E7C7  8a 90 28 42 0e 00        mov     dl, _CONTROL_Flags[eax]; P:\LIBMACT\control.c
  01E7CD  40                       inc     eax
  01E7CE  80 e2 fd                 and     dl, 0FDh
  01E7D1  88 90 27 42 0e 00        mov     byte_E4227[eax], dl
  01E7D7  83 f8 40                 cmp     eax, 40h ; '@'
  01E7DA  7c eb                    jl      short loc_1E7C7
  01E7DC  5a                       pop     edx
  01E7DD  c3                       retn
  01E7DE  8b c0                    mov     eax, eax

CONTROL_ClearAssignments_:  ; 1E7E0
  01E7E0  53                       push    ebx
  01E7E1  52                       push    edx
  01E7E2  bb 40 00 00 00           mov     ebx, 40h ; '@'
  01E7E7  ba 7f 00 00 00           mov     edx, 7Fh
  01E7EC  b8 e8 41 0e 00           mov     eax, offset _CONTROL_DeviceButtonMapping; P:\LIBMACT\control.c
  01E7F1  e8 1a d4 ff ff           call    memset_; set386
  01E7F6  bb 80 00 00 00           mov     ebx, 80h
  01E7FB  ba 7f 00 00 00           mov     edx, 7Fh
  01E800  b8 98 42 0e 00           mov     eax, offset _CONTROL_KeyMapping; P:\LIBMACT\control.c
  01E805  e8 06 d4 ff ff           call    memset_; set386
  01E80A  5a                       pop     edx
  01E80B  5b                       pop     ebx
  01E80C  c3                       retn
  01E80D  8d 40 00                 lea     eax, [eax+0]

CONTROL_GetDeviceButtons_:  ; 1E810
  01E810  53                       push    ebx
  01E811  51                       push    ecx
  01E812  52                       push    edx
  01E813  56                       push    esi
  01E814  57                       push    edi
  01E815  55                       push    ebp
  01E816  83 ec 38                 sub     esp, 38h
  01E819  ff 15 20 43 0e 00        call    _GetTime; P:\LIBMACT\control.c
  01E81F  8b 15 28 2d 04 00        mov     edx, _CONTROL_MouseEnabled; P:\LIBMACT\control.c
  01E825  89 c6                    mov     esi, eax
  01E827  30 ed                    xor     ch, ch
  01E829  85 d2                    test    edx, edx
  01E82B  74 07                    jz      short loc_1E834
  01E82D  e8 f2 d9 ff ff           call    MOUSE_GetButtons_; P:\LIBMACT\vidmsdos.c
  01E832  88 c5                    mov     ch, al
  01E834  83 3d 30 2d 04 00 00     cmp     _CONTROL_JoystickEnabled, 0; P:\LIBMACT\control.c
  01E83B  74 0e                    jz      short loc_1E84B
  01E83D  31 c0                    xor     eax, eax
  01E83F  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E844  e8 97 f7 ff ff           call    CONTROL_JoyButtons_; P:\LIBMACT\control.c
  01E849  88 c5                    mov     ch, al
  01E84B  8b 3d 2c 2d 04 00        mov     edi, _CONTROL_ExternalEnabled; P:\LIBMACT\control.c
  01E851  85 ff                    test    edi, edi
  01E853  74 2d                    jz      short loc_1E882
  01E855  75 04                    jnz     short loc_1E85B
  01E857  31 c9                    xor     ecx, ecx
  01E859  eb 25                    jmp     short loc_1E880
  01E85B  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E860  c7 40 04 01 00 00 00     mov     dword ptr [eax+4], 1
  01E867  89 e3                    mov     ebx, esp
  01E869  8b 00                    mov     eax, [eax]
  01E86B  8d 54 24 1c              lea     edx, [esp+50h+var_34]
  01E86F  c1 f8 10                 sar     eax, 10h
  01E872  e8 31 42 00 00           call    int386_; int386
  01E877  8b 0d 34 43 0e 00        mov     ecx, _CONTROL_External; P:\LIBMACT\control.c
  01E87D  8b 49 20                 mov     ecx, [ecx+20h]
  01E880  88 cd                    mov     ch, cl
  01E882  8b 3d 38 43 0e 00        mov     edi, _CONTROL_DoubleClickSpeed; P:\LIBMACT\control.c
  01E888  31 d2                    xor     edx, edx
  01E88A  31 c0                    xor     eax, eax
  01E88C  01 f7                    add     edi, esi
  01E88E  31 db                    xor     ebx, ebx
  01E890  88 eb                    mov     bl, ch
  01E892  88 d1                    mov     cl, dl
  01E894  d3 fb                    sar     ebx, cl
  01E896  83 e3 01                 and     ebx, 1
  01E899  89 98 60 41 0e 00        mov     _CONTROL_DeviceButtonState[eax], ebx; P:\LIBMACT\control.c
  01E89F  31 db                    xor     ebx, ebx
  01E8A1  8b a8 60 41 0e 00        mov     ebp, _CONTROL_DeviceButtonState[eax]; P:\LIBMACT\control.c
  01E8A7  89 98 a0 41 0e 00        mov     _CONTROL_ButtonClickedState[eax], ebx; P:\LIBMACT\control.c
  01E8AD  85 ed                    test    ebp, ebp
  01E8AF  0f 84 65 00 00 00        jz      loc_1E91A
  01E8B5  83 b8 c0 41 0e 00 00     cmp     _CONTROL_ButtonClicked[eax], 0; P:\LIBMACT\control.c
  01E8BC  75 45                    jnz     short loc_1E903
  01E8BE  bd 01 00 00 00           mov     ebp, 1
  01E8C3  8a ba e0 41 0e 00        mov     bh, _CONTROL_ButtonClickedCount[edx]; P:\LIBMACT\control.c
  01E8C9  89 a8 c0 41 0e 00        mov     _CONTROL_ButtonClicked[eax], ebp; P:\LIBMACT\control.c
  01E8CF  84 ff                    test    bh, bh
  01E8D1  74 08                    jz      short loc_1E8DB
  01E8D3  3b b0 80 41 0e 00        cmp     esi, _CONTROL_ButtonClickedTime[eax]; P:\LIBMACT\control.c
  01E8D9  7c 10                    jl      short loc_1E8EB
  01E8DB  b3 01                    mov     bl, 1
  01E8DD  89 b8 80 41 0e 00        mov     _CONTROL_ButtonClickedTime[eax], edi; P:\LIBMACT\control.c
  01E8E3  88 9a e0 41 0e 00        mov     _CONTROL_ButtonClickedCount[edx], bl; P:\LIBMACT\control.c
  01E8E9  eb 4a                    jmp     short loc_1E935
  01E8EB  b1 02                    mov     cl, 2
  01E8ED  31 db                    xor     ebx, ebx
  01E8EF  89 a8 a0 41 0e 00        mov     _CONTROL_ButtonClickedState[eax], ebp; P:\LIBMACT\control.c
  01E8F5  89 98 80 41 0e 00        mov     _CONTROL_ButtonClickedTime[eax], ebx; P:\LIBMACT\control.c
  01E8FB  88 8a e0 41 0e 00        mov     _CONTROL_ButtonClickedCount[edx], cl; P:\LIBMACT\control.c
  01E901  eb 32                    jmp     short loc_1E935
  01E903  8a 9a e0 41 0e 00        mov     bl, _CONTROL_ButtonClickedCount[edx]; P:\LIBMACT\control.c
  01E909  83 fb 02                 cmp     ebx, 2
  01E90C  75 27                    jnz     short loc_1E935
  01E90E  c7 80 a0 41 0e 00 01 00 00 00 mov     _CONTROL_ButtonClickedState[eax], 1; P:\LIBMACT\control.c
  01E918  eb 1b                    jmp     short loc_1E935
  01E91A  8a 9a e0 41 0e 00        mov     bl, _CONTROL_ButtonClickedCount[edx]; P:\LIBMACT\control.c
  01E920  83 fb 02                 cmp     ebx, 2
  01E923  75 08                    jnz     short loc_1E92D
  01E925  30 db                    xor     bl, bl
  01E927  88 9a e0 41 0e 00        mov     _CONTROL_ButtonClickedCount[edx], bl; P:\LIBMACT\control.c
  01E92D  31 db                    xor     ebx, ebx
  01E92F  89 98 c0 41 0e 00        mov     _CONTROL_ButtonClicked[eax], ebx; P:\LIBMACT\control.c
  01E935  42                       inc     edx
  01E936  83 c0 04                 add     eax, 4
  01E939  83 fa 08                 cmp     edx, 8
  01E93C  0f 8c 4c ff ff ff        jl      loc_1E88E
  01E942  83 c4 38                 add     esp, 38h
  01E945  5d                       pop     ebp
  01E946  5f                       pop     edi
  01E947  5e                       pop     esi
  01E948  5a                       pop     edx
  01E949  59                       pop     ecx
  01E94A  5b                       pop     ebx
  01E94B  c3                       retn

CONTROL_ButtonFunctionPressed_:  ; 1E94C
  01E94C  53                       push    ebx
  01E94D  51                       push    ecx
  01E94E  52                       push    edx
  01E94F  89 c1                    mov     ecx, eax
  01E951  e8 ba fc ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01E956  8a a1 28 42 0e 00        mov     ah, _CONTROL_Flags[ecx]; P:\LIBMACT\control.c
  01E95C  31 d2                    xor     edx, edx
  01E95E  f6 c4 02                 test    ah, 2
  01E961  74 2b                    jz      short loc_1E98E
  01E963  31 db                    xor     ebx, ebx
  01E965  31 c0                    xor     eax, eax
  01E967  3b 8b ec 41 0e 00        cmp     ecx, dword_E41EC[ebx]
  01E96D  75 06                    jnz     short loc_1E975
  01E96F  0b 90 a0 41 0e 00        or      edx, _CONTROL_ButtonClickedState[eax]; P:\LIBMACT\control.c
  01E975  3b 8b e8 41 0e 00        cmp     ecx, _CONTROL_DeviceButtonMapping[ebx]; P:\LIBMACT\control.c
  01E97B  75 06                    jnz     short loc_1E983
  01E97D  0b 90 60 41 0e 00        or      edx, _CONTROL_DeviceButtonState[eax]; P:\LIBMACT\control.c
  01E983  83 c0 04                 add     eax, 4
  01E986  83 c3 08                 add     ebx, 8
  01E989  83 f8 20                 cmp     eax, 20h ; ' '
  01E98C  75 d9                    jnz     short loc_1E967
  01E98E  85 d2                    test    edx, edx
  01E990  74 03                    jz      short loc_1E995
  01E992  80 ca 01                 or      dl, 1
  01E995  89 d0                    mov     eax, edx
  01E997  5a                       pop     edx
  01E998  59                       pop     ecx
  01E999  5b                       pop     ebx
  01E99A  c3                       retn
  01E99B  90                       nop

CONTROL_GetDeviceMovement_:  ; 1E99C

CONTROL_GetMovementInput_:  ; 1E99C
  01E99C  53                       push    ebx
  01E99D  51                       push    ecx
  01E99E  52                       push    edx
  01E99F  56                       push    esi
  01E9A0  57                       push    edi
  01E9A1  55                       push    ebp
  01E9A2  83 ec 38                 sub     esp, 38h
  01E9A5  89 c5                    mov     ebp, eax
  01E9A7  bb 18 00 00 00           mov     ebx, 18h
  01E9AC  31 d2                    xor     edx, edx
  01E9AE  e8 5d d2 ff ff           call    memset_; set386
  01E9B3  83 3d 28 2d 04 00 00     cmp     _CONTROL_MouseEnabled, 0; P:\LIBMACT\control.c
  01E9BA  74 0b                    jz      short loc_1E9C7
  01E9BC  8d 55 08                 lea     edx, [ebp+8]
  01E9BF  8d 45 0c                 lea     eax, [ebp+0Ch]
  01E9C2  e8 c9 f3 ff ff           call    CONTROL_GetMouseDelta_; P:\LIBMACT\control.c
  01E9C7  83 3d 30 2d 04 00 00     cmp     _CONTROL_JoystickEnabled, 0; P:\LIBMACT\control.c
  01E9CE  74 12                    jz      short loc_1E9E2
  01E9D0  31 c0                    xor     eax, eax
  01E9D2  8d 5d 08                 lea     ebx, [ebp+8]
  01E9D5  a0 34 2d 04 00           mov     al, _CONTROL_JoystickPort; P:\LIBMACT\control.c
  01E9DA  8d 55 0c                 lea     edx, [ebp+0Ch]
  01E9DD  e8 c6 f4 ff ff           call    CONTROL_GetJoyDelta_; P:\LIBMACT\control.c
  01E9E2  8b 0d 2c 2d 04 00        mov     ecx, _CONTROL_ExternalEnabled; P:\LIBMACT\control.c
  01E9E8  85 c9                    test    ecx, ecx
  01E9EA  74 3e                    jz      short loc_1EA2A
  01E9EC  74 3c                    jz      short loc_1EA2A
  01E9EE  a1 34 43 0e 00           mov     eax, _CONTROL_External; P:\LIBMACT\control.c
  01E9F3  c7 40 04 02 00 00 00     mov     dword ptr [eax+4], 2
  01E9FA  8d 5c 24 1c              lea     ebx, [esp+50h+var_34]
  01E9FE  8b 00                    mov     eax, [eax]
  01EA00  89 e2                    mov     edx, esp
  01EA02  c1 f8 10                 sar     eax, 10h
  01EA05  b9 18 00 00 00           mov     ecx, 18h
  01EA0A  e8 99 40 00 00           call    int386_; int386
  01EA0F  8b 35 34 43 0e 00        mov     esi, _CONTROL_External; P:\LIBMACT\control.c
  01EA15  89 ef                    mov     edi, ebp
  01EA17  83 c6 08                 add     esi, 8
  01EA1A  57                       push    edi
  01EA1B  89 c8                    mov     eax, ecx
  01EA1D  c1 e9 02                 shr     ecx, 2
  01EA20  f2 a5                    repne movsd
  01EA22  8a c8                    mov     cl, al
  01EA24  80 e1 03                 and     cl, 3
  01EA27  f2 a4                    repne movsb
  01EA29  5f                       pop     edi
  01EA2A  81 7d 00 ff 7f 00 00     cmp     dword ptr [ebp+0], 7FFFh
  01EA31  7e 07                    jle     short loc_1EA3A
  01EA33  c7 45 00 ff 7f 00 00     mov     dword ptr [ebp+0], 7FFFh
  01EA3A  81 7d 00 01 80 ff ff     cmp     dword ptr [ebp+0], 0FFFF8001h
  01EA41  7d 07                    jge     short loc_1EA4A
  01EA43  c7 45 00 01 80 ff ff     mov     dword ptr [ebp+0], 0FFFF8001h
  01EA4A  81 7d 04 ff 7f 00 00     cmp     dword ptr [ebp+4], 7FFFh
  01EA51  7e 07                    jle     short loc_1EA5A
  01EA53  c7 45 04 ff 7f 00 00     mov     dword ptr [ebp+4], 7FFFh
  01EA5A  81 7d 04 01 80 ff ff     cmp     dword ptr [ebp+4], 0FFFF8001h
  01EA61  7d 07                    jge     short loc_1EA6A
  01EA63  c7 45 04 01 80 ff ff     mov     dword ptr [ebp+4], 0FFFF8001h
  01EA6A  81 7d 08 ff 7f 00 00     cmp     dword ptr [ebp+8], 7FFFh
  01EA71  7e 07                    jle     short loc_1EA7A
  01EA73  c7 45 08 ff 7f 00 00     mov     dword ptr [ebp+8], 7FFFh
  01EA7A  81 7d 08 01 80 ff ff     cmp     dword ptr [ebp+8], 0FFFF8001h
  01EA81  7d 07                    jge     short loc_1EA8A
  01EA83  c7 45 08 01 80 ff ff     mov     dword ptr [ebp+8], 0FFFF8001h
  01EA8A  81 7d 0c ff 7f 00 00     cmp     dword ptr [ebp+0Ch], 7FFFh
  01EA91  7e 07                    jle     short loc_1EA9A
  01EA93  c7 45 0c ff 7f 00 00     mov     dword ptr [ebp+0Ch], 7FFFh
  01EA9A  81 7d 0c 01 80 ff ff     cmp     dword ptr [ebp+0Ch], 0FFFF8001h
  01EAA1  7d 07                    jge     short loc_1EAAA
  01EAA3  c7 45 0c 01 80 ff ff     mov     dword ptr [ebp+0Ch], 0FFFF8001h
  01EAAA  81 7d 10 ff 7f 00 00     cmp     dword ptr [ebp+10h], 7FFFh
  01EAB1  7e 07                    jle     short loc_1EABA
  01EAB3  c7 45 10 ff 7f 00 00     mov     dword ptr [ebp+10h], 7FFFh
  01EABA  81 7d 10 01 80 ff ff     cmp     dword ptr [ebp+10h], 0FFFF8001h
  01EAC1  7d 07                    jge     short loc_1EACA
  01EAC3  c7 45 10 01 80 ff ff     mov     dword ptr [ebp+10h], 0FFFF8001h
  01EACA  81 7d 14 ff 7f 00 00     cmp     dword ptr [ebp+14h], 7FFFh
  01EAD1  7e 07                    jle     short loc_1EADA
  01EAD3  c7 45 14 ff 7f 00 00     mov     dword ptr [ebp+14h], 7FFFh
  01EADA  81 7d 14 01 80 ff ff     cmp     dword ptr [ebp+14h], 0FFFF8001h
  01EAE1  7d 07                    jge     short loc_1EAEA
  01EAE3  c7 45 14 01 80 ff ff     mov     dword ptr [ebp+14h], 0FFFF8001h
  01EAEA  83 c4 38                 add     esp, 38h
  01EAED  5d                       pop     ebp
  01EAEE  5f                       pop     edi
  01EAEF  5e                       pop     esi
  01EAF0  5a                       pop     edx
  01EAF1  59                       pop     ecx
  01EAF2  5b                       pop     ebx
  01EAF3  c3                       retn

CONTROL_GetUserInput_:  ; 1EAF4
  01EAF4  53                       push    ebx
  01EAF5  51                       push    ecx
  01EAF6  52                       push    edx
  01EAF7  57                       push    edi
  01EAF8  55                       push    ebp
  01EAF9  83 ec 18                 sub     esp, 18h
  01EAFC  89 c3                    mov     ebx, eax
  01EAFE  e8 85 02 00 00           call    CONTROL_GetButtonInput_; P:\LIBMACT\control.c
  01EB03  89 e0                    mov     eax, esp
  01EB05  e8 92 fe ff ff           call    CONTROL_GetMovementInput_; P:\LIBMACT\control.c
  01EB0A  8b 44 24 0c              mov     eax, [esp+2Ch+var_20]
  01EB0E  99                       cdq
  01EB0F  31 d0                    xor     eax, edx
  01EB11  29 d0                    sub     eax, edx
  01EB13  89 c1                    mov     ecx, eax
  01EB15  8b 44 24 08              mov     eax, [esp+2Ch+var_24]
  01EB19  99                       cdq
  01EB1A  31 d0                    xor     eax, edx
  01EB1C  29 d0                    sub     eax, edx
  01EB1E  39 c1                    cmp     ecx, eax
  01EB20  7e 16                    jle     short loc_1EB38
  01EB22  8b 44 24 08              mov     eax, [esp+2Ch+var_24]
  01EB26  89 c2                    mov     edx, eax
  01EB28  b9 03 00 00 00           mov     ecx, 3
  01EB2D  c1 fa 1f                 sar     edx, 1Fh
  01EB30  f7 f9                    idiv    ecx
  01EB32  89 44 24 08              mov     [esp+2Ch+var_24], eax
  01EB36  eb 14                    jmp     short loc_1EB4C
  01EB38  8b 44 24 0c              mov     eax, [esp+2Ch+var_20]
  01EB3C  89 c2                    mov     edx, eax
  01EB3E  b9 03 00 00 00           mov     ecx, 3
  01EB43  c1 fa 1f                 sar     edx, 1Fh
  01EB46  f7 f9                    idiv    ecx
  01EB48  89 44 24 0c              mov     [esp+2Ch+var_20], eax
  01EB4C  8b 15 24 43 0e 00        mov     edx, _CONTROL_UserInputCleared; P:\LIBMACT\control.c
  01EB52  c6 43 08 08              mov     byte ptr [ebx+8], 8
  01EB56  85 d2                    test    edx, edx
  01EB58  74 40                    jz      short loc_1EB9A
  01EB5A  8b 44 24 08              mov     eax, [esp+2Ch+var_24]
  01EB5E  3d 00 f8 ff ff           cmp     eax, 0FFFFF800h
  01EB63  7f 09                    jg      short loc_1EB6E
  01EB65  c6 43 08 00              mov     byte ptr [ebx+8], 0
  01EB69  e9 6a 00 00 00           jmp     loc_1EBD8
  01EB6E  3d 00 08 00 00           cmp     eax, 800h
  01EB73  7c 09                    jl      short loc_1EB7E
  01EB75  c6 43 08 04              mov     byte ptr [ebx+8], 4
  01EB79  e9 5a 00 00 00           jmp     loc_1EBD8
  01EB7E  8b 4c 24 0c              mov     ecx, [esp+2Ch+var_20]
  01EB82  81 f9 00 f8 ff ff        cmp     ecx, 0FFFFF800h
  01EB88  7f 06                    jg      short loc_1EB90
  01EB8A  c6 43 08 06              mov     byte ptr [ebx+8], 6
  01EB8E  eb 48                    jmp     short loc_1EBD8
  01EB90  81 f9 00 08 00 00        cmp     ecx, 800h
  01EB96  7c 40                    jl      short loc_1EBD8
  01EB98  eb 3a                    jmp     short loc_1EBD4
  01EB9A  8b 4c 24 08              mov     ecx, [esp+2Ch+var_24]
  01EB9E  81 f9 00 f0 ff ff        cmp     ecx, 0FFFFF000h
  01EBA4  7f 06                    jg      short loc_1EBAC
  01EBA6  c6 43 08 00              mov     byte ptr [ebx+8], 0
  01EBAA  eb 2c                    jmp     short loc_1EBD8
  01EBAC  81 f9 00 10 00 00        cmp     ecx, 1000h
  01EBB2  7c 06                    jl      short loc_1EBBA
  01EBB4  c6 43 08 04              mov     byte ptr [ebx+8], 4
  01EBB8  eb 1e                    jmp     short loc_1EBD8
  01EBBA  8b 7c 24 0c              mov     edi, [esp+2Ch+var_20]
  01EBBE  81 ff 00 f0 ff ff        cmp     edi, 0FFFFF000h
  01EBC4  7f 06                    jg      short loc_1EBCC
  01EBC6  c6 43 08 06              mov     byte ptr [ebx+8], 6
  01EBCA  eb 0c                    jmp     short loc_1EBD8
  01EBCC  81 ff 00 10 00 00        cmp     edi, 1000h
  01EBD2  7c 04                    jl      short loc_1EBD8
  01EBD4  c6 43 08 02              mov     byte ptr [ebx+8], 2
  01EBD8  a1 60 41 0e 00           mov     eax, _CONTROL_DeviceButtonState; P:\LIBMACT\control.c
  01EBDD  89 03                    mov     [ebx], eax
  01EBDF  a1 64 41 0e 00           mov     eax, dword_E4164
  01EBE4  89 43 04                 mov     [ebx+4], eax
  01EBE7  80 3d 1a 41 0e 00 00     cmp     byte_E411A, 0
  01EBEE  75 09                    jnz     short loc_1EBF9
  01EBF0  80 3d 08 41 0e 00 00     cmp     byte_E4108, 0
  01EBF7  74 06                    jz      short loc_1EBFF
  01EBF9  c6 43 08 00              mov     byte ptr [ebx+8], 0
  01EBFD  eb 46                    jmp     short loc_1EC45
  01EBFF  80 3d 1b 41 0e 00 00     cmp     byte_E411B, 0
  01EC06  75 09                    jnz     short loc_1EC11
  01EC08  80 3d 10 41 0e 00 00     cmp     byte_E4110, 0
  01EC0F  74 06                    jz      short loc_1EC17
  01EC11  c6 43 08 04              mov     byte ptr [ebx+8], 4
  01EC15  eb 2e                    jmp     short loc_1EC45
  01EC17  80 3d 1c 41 0e 00 00     cmp     byte_E411C, 0
  01EC1E  75 09                    jnz     short loc_1EC29
  01EC20  80 3d 0b 41 0e 00 00     cmp     byte_E410B, 0
  01EC27  74 06                    jz      short loc_1EC2F
  01EC29  c6 43 08 06              mov     byte ptr [ebx+8], 6
  01EC2D  eb 16                    jmp     short loc_1EC45
  01EC2F  80 3d 1d 41 0e 00 00     cmp     byte_E411D, 0
  01EC36  75 09                    jnz     short loc_1EC41
  01EC38  80 3d 0d 41 0e 00 00     cmp     byte_E410D, 0
  01EC3F  74 04                    jz      short loc_1EC45
  01EC41  c6 43 08 02              mov     byte ptr [ebx+8], 2
  01EC45  80 3d f9 40 0e 00 00     cmp     byte_E40F9, 0
  01EC4C  75 09                    jnz     short loc_1EC57
  01EC4E  80 3d dc 40 0e 00 00     cmp     byte_E40DC, 0
  01EC55  74 06                    jz      short loc_1EC5D
  01EC57  c7 03 01 00 00 00        mov     dword ptr [ebx], 1
  01EC5D  80 3d c1 40 0e 00 00     cmp     byte_E40C1, 0
  01EC64  74 07                    jz      short loc_1EC6D
  01EC66  c7 43 04 01 00 00 00     mov     dword ptr [ebx+4], 1
  01EC6D  83 3d 24 43 0e 00 00     cmp     _CONTROL_UserInputCleared, 0; P:\LIBMACT\control.c
  01EC74  74 14                    jz      short loc_1EC8A
  01EC76  80 7b 08 08              cmp     byte ptr [ebx+8], 8
  01EC7A  75 0a                    jnz     short loc_1EC86
  01EC7C  31 ed                    xor     ebp, ebp
  01EC7E  89 2d 24 43 0e 00        mov     _CONTROL_UserInputCleared, ebp; P:\LIBMACT\control.c
  01EC84  eb 04                    jmp     short loc_1EC8A
  01EC86  c6 43 08 08              mov     byte ptr [ebx+8], 8
  01EC8A  83 3d 28 43 0e 00 00     cmp     dword_E4328, 0
  01EC91  74 14                    jz      short loc_1ECA7
  01EC93  8b 13                    mov     edx, [ebx]
  01EC95  85 d2                    test    edx, edx
  01EC97  75 08                    jnz     short loc_1ECA1
  01EC99  89 15 28 43 0e 00        mov     dword_E4328, edx
  01EC9F  eb 06                    jmp     short loc_1ECA7
  01ECA1  c7 03 00 00 00 00        mov     dword ptr [ebx], 0
  01ECA7  83 3d 2c 43 0e 00 00     cmp     dword_E432C, 0
  01ECAE  74 16                    jz      short loc_1ECC6
  01ECB0  8b 7b 04                 mov     edi, [ebx+4]
  01ECB3  85 ff                    test    edi, edi
  01ECB5  75 08                    jnz     short loc_1ECBF
  01ECB7  89 3d 2c 43 0e 00        mov     dword_E432C, edi
  01ECBD  eb 07                    jmp     short loc_1ECC6
  01ECBF  c7 43 04 00 00 00 00     mov     dword ptr [ebx+4], 0
  01ECC6  83 c4 18                 add     esp, 18h
  01ECC9  5d                       pop     ebp
  01ECCA  5f                       pop     edi
  01ECCB  5a                       pop     edx
  01ECCC  59                       pop     ecx
  01ECCD  5b                       pop     ebx
  01ECCE  c3                       retn
  01ECCF  90                       nop
  01ECD0  03 ed 01 00 0d ed 01 00 03 ed 01 00 0d ed 01 00 03 ed 01 00 0d ed 01 00 03 ed 01 00 dd offset loc_1ED03; jump table for switch statement

CONTROL_ClearUserInput_:  ; 1ECEC
  01ECEC  52                       push    edx
  01ECED  8a 50 08                 mov     dl, [eax+8]
  01ECF0  80 fa 06                 cmp     dl, 6; switch 7 cases
  01ECF3  77 18                    ja      short def_1ECFB; jumptable 0001ECFB default case, cases 1,3,5
  01ECF5  81 e2 ff 00 00 00        and     edx, 0FFh
  01ECFB  2e ff 24 95 d0 ec 01 00  jmp     cs:jpt_1ECFB[edx*4]; switch jump
  01ED03  c7 05 24 43 0e 00 01 00 00 00 mov     _CONTROL_UserInputCleared, 1; jumptable 0001ECFB cases 0,2,4,6
  01ED0D  83 38 00                 cmp     dword ptr [eax], 0; jumptable 0001ECFB default case, cases 1,3,5
  01ED10  74 0a                    jz      short loc_1ED1C
  01ED12  c7 05 28 43 0e 00 01 00 00 00 mov     dword_E4328, 1
  01ED1C  83 78 04 00              cmp     dword ptr [eax+4], 0
  01ED20  74 0a                    jz      short loc_1ED2C
  01ED22  c7 05 2c 43 0e 00 01 00 00 00 mov     dword_E432C, 1
  01ED2C  5a                       pop     edx
  01ED2D  c3                       retn
  01ED2E  8b c0                    mov     eax, eax

CONTROL_ClearButton_:  ; 1ED30
  01ED30  53                       push    ebx
  01ED31  51                       push    ecx
  01ED32  52                       push    edx
  01ED33  56                       push    esi
  01ED34  89 c2                    mov     edx, eax
  01ED36  e8 d5 f8 ff ff           call    CONTROL_CheckRange_; P:\LIBMACT\control.c
  01ED3B  83 fa 1f                 cmp     edx, 1Fh
  01ED3E  7e 1e                    jle     short loc_1ED5E
  01ED40  b8 01 00 00 00           mov     eax, 1
  01ED45  8d 4a e0                 lea     ecx, [edx-20h]
  01ED48  d3 e0                    shl     eax, cl
  01ED4A  89 c1                    mov     ecx, eax
  01ED4C  8b 35 50 43 0e 00        mov     esi, _CONTROL_ButtonState2; P:\LIBMACT\control.c
  01ED52  f7 d1                    not     ecx
  01ED54  21 ce                    and     esi, ecx
  01ED56  89 35 50 43 0e 00        mov     _CONTROL_ButtonState2, esi; P:\LIBMACT\control.c
  01ED5C  eb 1b                    jmp     short loc_1ED79
  01ED5E  b8 01 00 00 00           mov     eax, 1
  01ED63  88 d1                    mov     cl, dl
  01ED65  d3 e0                    shl     eax, cl
  01ED67  89 c1                    mov     ecx, eax
  01ED69  8b 1d 4c 43 0e 00        mov     ebx, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  01ED6F  f7 d1                    not     ecx
  01ED71  21 cb                    and     ebx, ecx
  01ED73  89 1d 4c 43 0e 00        mov     _CONTROL_ButtonState1, ebx; P:\LIBMACT\control.c
  01ED79  80 8a 28 42 0e 00 10     or      _CONTROL_Flags[edx], 10h; P:\LIBMACT\control.c
  01ED80  5e                       pop     esi
  01ED81  5a                       pop     edx
  01ED82  59                       pop     ecx
  01ED83  5b                       pop     ebx
  01ED84  c3                       retn
  01ED85  8d 40 00                 lea     eax, [eax+0]

CONTROL_GetButtonInput_:  ; 1ED88
  01ED88  53                       push    ebx
  01ED89  51                       push    ecx
  01ED8A  52                       push    edx
  01ED8B  56                       push    esi
  01ED8C  57                       push    edi
  01ED8D  55                       push    ebp
  01ED8E  83 ec 04                 sub     esp, 4
  01ED91  e8 12 d4 ff ff           call    ServiceEvents_; P:\LIBMACT\vidmsdos.c
  01ED96  e8 75 fa ff ff           call    CONTROL_GetDeviceButtons_; P:\LIBMACT\control.c
  01ED9B  b9 e0 ff ff ff           mov     ecx, 0FFFFFFE0h
  01EDA0  a1 4c 43 0e 00           mov     eax, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  01EDA5  31 d2                    xor     edx, edx
  01EDA7  31 db                    xor     ebx, ebx
  01EDA9  a3 40 43 0e 00           mov     _CONTROL_ButtonHeldState1, eax; P:\LIBMACT\control.c
  01EDAE  89 15 4c 43 0e 00        mov     _CONTROL_ButtonState1, edx; P:\LIBMACT\control.c
  01EDB4  a1 50 43 0e 00           mov     eax, _CONTROL_ButtonState2; P:\LIBMACT\control.c
  01EDB9  89 0c 24                 mov     dword ptr [esp+1Ch+var_1C], ecx
  01EDBC  a3 44 43 0e 00           mov     _CONTROL_ButtonHeldState2, eax; P:\LIBMACT\control.c
  01EDC1  89 15 50 43 0e 00        mov     _CONTROL_ButtonState2, edx; P:\LIBMACT\control.c
  01EDC7  89 d8                    mov     eax, ebx
  01EDC9  e8 ca f8 ff ff           call    CONTROL_KeyboardFunctionPressed_; P:\LIBMACT\control.c
  01EDCE  89 c2                    mov     edx, eax
  01EDD0  89 d8                    mov     eax, ebx
  01EDD2  e8 75 fb ff ff           call    CONTROL_ButtonFunctionPressed_; P:\LIBMACT\control.c
  01EDD7  09 c2                    or      edx, eax
  01EDD9  89 d8                    mov     eax, ebx
  01EDDB  e8 4c f8 ff ff           call    CONTROL_SetFlag_; P:\LIBMACT\control.c
  01EDE0  8a a3 28 42 0e 00        mov     ah, _CONTROL_Flags[ebx]; P:\LIBMACT\control.c
  01EDE6  f6 c4 10                 test    ah, 10h
  01EDE9  74 12                    jz      short loc_1EDFD
  01EDEB  f6 c4 01                 test    ah, 1
  01EDEE  75 4b                    jnz     short loc_1EE3B
  01EDF0  88 e6                    mov     dh, ah
  01EDF2  80 e6 ef                 and     dh, 0EFh
  01EDF5  88 b3 28 42 0e 00        mov     _CONTROL_Flags[ebx], dh; P:\LIBMACT\control.c
  01EDFB  eb 3e                    jmp     short loc_1EE3B
  01EDFD  83 fb 1f                 cmp     ebx, 1Fh
  01EE00  7e 1e                    jle     short loc_1EE20
  01EE02  88 e0                    mov     al, ah
  01EE04  24 01                    and     al, 1
  01EE06  8a 0c 24                 mov     cl, [esp+1Ch+var_1C]
  01EE09  25 ff 00 00 00           and     eax, 0FFh
  01EE0E  8b 2d 50 43 0e 00        mov     ebp, _CONTROL_ButtonState2; P:\LIBMACT\control.c
  01EE14  d3 e0                    shl     eax, cl
  01EE16  09 c5                    or      ebp, eax
  01EE18  89 2d 50 43 0e 00        mov     _CONTROL_ButtonState2, ebp; P:\LIBMACT\control.c
  01EE1E  eb 1b                    jmp     short loc_1EE3B
  01EE20  88 e0                    mov     al, ah
  01EE22  24 01                    and     al, 1
  01EE24  25 ff 00 00 00           and     eax, 0FFh
  01EE29  88 d9                    mov     cl, bl
  01EE2B  8b 3d 4c 43 0e 00        mov     edi, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  01EE31  d3 e0                    shl     eax, cl
  01EE33  09 c7                    or      edi, eax
  01EE35  89 3d 4c 43 0e 00        mov     _CONTROL_ButtonState1, edi; P:\LIBMACT\control.c
  01EE3B  8b 34 24                 mov     esi, dword ptr [esp+1Ch+var_1C]
  01EE3E  46                       inc     esi
  01EE3F  43                       inc     ebx
  01EE40  89 34 24                 mov     dword ptr [esp+1Ch+var_1C], esi
  01EE43  83 fb 40                 cmp     ebx, 40h ; '@'
  01EE46  0f 8c 7b ff ff ff        jl      loc_1EDC7
  01EE4C  a1 4c 43 0e 00           mov     eax, _CONTROL_ButtonState1; P:\LIBMACT\control.c
  01EE51  8b 15 40 43 0e 00        mov     edx, _CONTROL_ButtonHeldState1; P:\LIBMACT\control.c
  01EE57  8b 1d 44 43 0e 00        mov     ebx, _CONTROL_ButtonHeldState2; P:\LIBMACT\control.c
  01EE5D  21 c2                    and     edx, eax
  01EE5F  23 1d 50 43 0e 00        and     ebx, _CONTROL_ButtonState2; P:\LIBMACT\control.c
  01EE65  89 15 40 43 0e 00        mov     _CONTROL_ButtonHeldState1, edx; P:\LIBMACT\control.c
  01EE6B  89 1d 44 43 0e 00        mov     _CONTROL_ButtonHeldState2, ebx; P:\LIBMACT\control.c
  01EE71  83 c4 04                 add     esp, 4
  01EE74  5d                       pop     ebp
  01EE75  5f                       pop     edi
  01EE76  5e                       pop     esi
  01EE77  5a                       pop     edx
  01EE78  59                       pop     ecx
  01EE79  5b                       pop     ebx
  01EE7A  c3                       retn
  01EE7B  90                       nop

CONTROL_WaitRelease_:  ; 1EE7C
  01EE7C  83 ec 0c                 sub     esp, 0Ch
  01EE7F  89 e0                    mov     eax, esp
  01EE81  e8 6e fc ff ff           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01EE86  80 7c 24 08 08           cmp     [esp+0Ch+var_4], 8
  01EE8B  75 f2                    jnz     short loc_1EE7F
  01EE8D  83 3c 24 00              cmp     [esp+0Ch+var_C], 0
  01EE91  75 ec                    jnz     short loc_1EE7F
  01EE93  83 7c 24 04 00           cmp     [esp+0Ch+var_8], 0
  01EE98  75 e5                    jnz     short loc_1EE7F
  01EE9A  83 c4 0c                 add     esp, 0Ch
  01EE9D  c3                       retn
  01EE9E  8b c0                    mov     eax, eax

CONTROL_Ack_:  ; 1EEA0
  01EEA0  53                       push    ebx
  01EEA1  51                       push    ecx
  01EEA2  52                       push    edx
  01EEA3  56                       push    esi
  01EEA4  55                       push    ebp
  01EEA5  83 ec 18                 sub     esp, 18h
  01EEA8  8d 44 24 0c              lea     eax, [esp+2Ch+var_20]
  01EEAC  e8 43 fc ff ff           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01EEB1  31 db                    xor     ebx, ebx
  01EEB3  89 e0                    mov     eax, esp
  01EEB5  e8 3a fc ff ff           call    CONTROL_GetUserInput_; P:\LIBMACT\control.c
  01EEBA  8b 14 24                 mov     edx, [esp+2Ch+var_2C]
  01EEBD  39 d3                    cmp     ebx, edx
  01EEBF  75 04                    jnz     short loc_1EEC5
  01EEC1  89 54 24 0c              mov     [esp+2Ch+var_20], edx
  01EEC5  8b 4c 24 04              mov     ecx, [esp+2Ch+var_28]
  01EEC9  39 cb                    cmp     ebx, ecx
  01EECB  75 04                    jnz     short loc_1EED1
  01EECD  89 4c 24 10              mov     [esp+2Ch+var_1C], ecx
  01EED1  8b 74 24 0c              mov     esi, [esp+2Ch+var_20]
  01EED5  39 f3                    cmp     ebx, esi
  01EED7  75 0c                    jnz     short loc_1EEE5
  01EED9  3b 34 24                 cmp     esi, [esp+2Ch+var_2C]
  01EEDC  74 07                    jz      short loc_1EEE5
  01EEDE  b8 01 00 00 00           mov     eax, 1
  01EEE3  eb 02                    jmp     short loc_1EEE7
  01EEE5  89 d8                    mov     eax, ebx
  01EEE7  8b 6c 24 10              mov     ebp, [esp+2Ch+var_1C]
  01EEEB  89 c2                    mov     edx, eax
  01EEED  39 eb                    cmp     ebx, ebp
  01EEEF  75 0d                    jnz     short loc_1EEFE
  01EEF1  3b 6c 24 04              cmp     ebp, [esp+2Ch+var_28]
  01EEF5  74 07                    jz      short loc_1EEFE
  01EEF7  b8 01 00 00 00           mov     eax, 1
  01EEFC  eb 02                    jmp     short loc_1EF00
  01EEFE  89 d8                    mov     eax, ebx
  01EF00  85 d2                    test    edx, edx
  01EF02  75 04                    jnz     short loc_1EF08
  01EF04  85 c0                    test    eax, eax
  01EF06  74 ab                    jz      short loc_1EEB3
  01EF08  83 c4 18                 add     esp, 18h
  01EF0B  5d                       pop     ebp
  01EF0C  5e                       pop     esi
  01EF0D  5a                       pop     edx
  01EF0E  59                       pop     ecx
  01EF0F  5b                       pop     ebx
  01EF10  c3                       retn
  01EF11  8d 40 00                 lea     eax, [eax+0]
  01EF14  98 ef 01 00 ae ef 01 00 b5 ef 01 00 9f ef 01 00 dd offset loc_1EF98; jump table for switch statement

CONTROL_Startup_:  ; 1EF24
  01EF24  51                       push    ecx
  01EF25  56                       push    esi
  01EF26  57                       push    edi
  01EF27  55                       push    ebp
  01EF28  83 ec 04                 sub     esp, 4
  01EF2B  88 04 24                 mov     [esp+14h+var_14], al
  01EF2E  89 d0                    mov     eax, edx
  01EF30  89 da                    mov     edx, ebx
  01EF32  83 3d 3c 43 0e 00 01     cmp     _CONTROL_Started, 1; P:\LIBMACT\control.c
  01EF39  0f 84 8f 01 00 00        jz      loc_1F0CE
  01EF3F  a3 20 43 0e 00           mov     _GetTime, eax; P:\LIBMACT\control.c
  01EF44  89 d0                    mov     eax, edx
  01EF46  c1 e0 03                 shl     eax, 3
  01EF49  29 d0                    sub     eax, edx
  01EF4B  c1 e0 03                 shl     eax, 3
  01EF4E  89 15 30 43 0e 00        mov     _ticrate, edx; P:\LIBMACT\control.c
  01EF54  01 c2                    add     edx, eax
  01EF56  b9 64 00 00 00           mov     ecx, 64h ; 'd'
  01EF5B  89 d0                    mov     eax, edx
  01EF5D  c1 fa 1f                 sar     edx, 1Fh
  01EF60  f7 f9                    idiv    ecx
  01EF62  a3 38 43 0e 00           mov     _CONTROL_DoubleClickSpeed, eax; P:\LIBMACT\control.c
  01EF67  83 f8 01                 cmp     eax, 1
  01EF6A  7d 0a                    jge     short loc_1EF76
  01EF6C  c7 05 38 43 0e 00 01 00 00 00 mov     _CONTROL_DoubleClickSpeed, 1; P:\LIBMACT\control.c
  01EF76  8a 04 24                 mov     al, [esp+14h+var_14]
  01EF79  31 d2                    xor     edx, edx
  01EF7B  31 c9                    xor     ecx, ecx
  01EF7D  31 f6                    xor     esi, esi
  01EF7F  fe c8                    dec     al; switch 4 cases
  01EF81  89 15 24 2d 04 00        mov     _CONTROL_GamePadPresent, edx; P:\LIBMACT\control.c
  01EF87  3c 03                    cmp     al, 3
  01EF89  77 2f                    ja      short def_1EF90; jumptable 0001EF90 default case
  01EF8B  25 ff 00 00 00           and     eax, 0FFh
  01EF90  2e ff 24 85 14 ef 01 00  jmp     cs:jpt_1EF90[eax*4]; switch jump
  01EF98  ba 01 00 00 00           mov     edx, 1; jumptable 0001EF90 case 1
  01EF9D  eb 1b                    jmp     short def_1EF90; jumptable 0001EF90 default case
  01EF9F  bd 01 00 00 00           mov     ebp, 1; jumptable 0001EF90 case 4
  01EFA4  89 2d 24 2d 04 00        mov     _CONTROL_GamePadPresent, ebp; P:\LIBMACT\control.c
  01EFAA  89 e9                    mov     ecx, ebp
  01EFAC  eb 0c                    jmp     short def_1EF90; jumptable 0001EF90 default case
  01EFAE  b9 01 00 00 00           mov     ecx, 1; jumptable 0001EF90 case 2
  01EFB3  eb 05                    jmp     short def_1EF90; jumptable 0001EF90 default case
  01EFB5  be 01 00 00 00           mov     esi, 1; jumptable 0001EF90 case 3
  01EFBA  31 c0                    xor     eax, eax; jumptable 0001EF90 default case
  01EFBC  a3 48 43 0e 00           mov     _CONTROL_MousePresent, eax; P:\LIBMACT\control.c
  01EFC1  85 d2                    test    edx, edx
  01EFC3  74 0a                    jz      short loc_1EFCF
  01EFC5  e8 86 d2 ff ff           call    MOUSE_Init_; P:\LIBMACT\vidmsdos.c
  01EFCA  a3 48 43 0e 00           mov     _CONTROL_MousePresent, eax; P:\LIBMACT\control.c
  01EFCF  8b 15 48 43 0e 00        mov     edx, _CONTROL_MousePresent; P:\LIBMACT\control.c
  01EFD5  85 d2                    test    edx, edx
  01EFD7  75 08                    jnz     short loc_1EFE1
  01EFD9  89 15 28 2d 04 00        mov     _CONTROL_MouseEnabled, edx; P:\LIBMACT\control.c
  01EFDF  eb 18                    jmp     short loc_1EFF9
  01EFE1  68 60 13 04 00           push    (offset aExcontrolStart+3); "CONTROL_Startup: Mouse Present\n"
  01EFE6  bb 01 00 00 00           mov     ebx, 1
  01EFEB  e8 7f df ff ff           call    printf_; printf
  01EFF0  83 c4 04                 add     esp, 4
  01EFF3  89 1d 28 2d 04 00        mov     _CONTROL_MouseEnabled, ebx; P:\LIBMACT\control.c
  01EFF9  31 db                    xor     ebx, ebx
  01EFFB  31 ff                    xor     edi, edi
  01EFFD  eb 62                    jmp     short loc_1F061
  01EFFF  8d 14 85 00 00 00 00     lea     edx, ds:0[eax*4]
  01F006  89 ba 18 43 0e 00        mov     _CONTROL_JoysPresent[edx], edi; P:\LIBMACT\control.c
  01F00C  85 c9                    test    ecx, ecx
  01F00E  74 50                    jz      short loc_1F060
  01F010  e8 fb f3 ff ff           call    CONTROL_StartJoy_; P:\LIBMACT\control.c
  01F015  89 82 18 43 0e 00        mov     _CONTROL_JoysPresent[edx], eax; P:\LIBMACT\control.c
  01F01B  39 c7                    cmp     edi, eax
  01F01D  74 41                    jz      short loc_1F060
  01F01F  c7 05 30 2d 04 00 01 00 00 00 mov     _CONTROL_JoystickEnabled, 1; P:\LIBMACT\control.c
  01F029  66 85 db                 test    bx, bx
  01F02C  75 17                    jnz     short loc_1F045
  01F02E  3b 3d 24 2d 04 00        cmp     edi, _CONTROL_GamePadPresent; P:\LIBMACT\control.c
  01F034  74 0f                    jz      short loc_1F045
  01F036  68 80 13 04 00           push    offset aControlStartup_0; "CONTROL_Startup: GamePad Present\n"
  01F03B  e8 2f df ff ff           call    printf_; printf
  01F040  83 c4 04                 add     esp, 4
  01F043  eb 1b                    jmp     short loc_1F060
  01F045  3b 3d 24 2d 04 00        cmp     edi, _CONTROL_GamePadPresent; P:\LIBMACT\control.c
  01F04B  75 13                    jnz     short loc_1F060
  01F04D  31 c0                    xor     eax, eax
  01F04F  66 89 d8                 mov     ax, bx
  01F052  50                       push    eax
  01F053  68 a4 13 04 00           push    (offset aControlStartup+2); "CONTROL_Startup: Joystick %d Present\n"
  01F058  e8 12 df ff ff           call    printf_; printf
  01F05D  83 c4 08                 add     esp, 8
  01F060  43                       inc     ebx
  01F061  31 c0                    xor     eax, eax
  01F063  66 89 d8                 mov     ax, bx
  01F066  83 f8 02                 cmp     eax, 2
  01F069  7c 94                    jl      short loc_1EFFF
  01F06B  85 f6                    test    esi, esi
  01F06D  74 05                    jz      short loc_1F074
  01F06F  e8 30 f4 ff ff           call    CONTROL_ExternalStartup_; P:\LIBMACT\control.c
  01F074  bb 0c 00 00 00           mov     ebx, 0Ch
  01F079  b8 24 43 0e 00           mov     eax, offset _CONTROL_UserInputCleared; P:\LIBMACT\control.c
  01F07E  31 ed                    xor     ebp, ebp
  01F080  31 d2                    xor     edx, edx
  01F082  89 2d 4c 43 0e 00        mov     _CONTROL_ButtonState1, ebp; P:\LIBMACT\control.c
  01F088  89 2d 50 43 0e 00        mov     _CONTROL_ButtonState2, ebp; P:\LIBMACT\control.c
  01F08E  89 2d 40 43 0e 00        mov     _CONTROL_ButtonHeldState1, ebp; P:\LIBMACT\control.c
  01F094  89 2d 44 43 0e 00        mov     _CONTROL_ButtonHeldState2, ebp; P:\LIBMACT\control.c
  01F09A  e8 71 cb ff ff           call    memset_; set386
  01F09F  31 c0                    xor     eax, eax
  01F0A1  8a 90 28 42 0e 00        mov     dl, _CONTROL_Flags[eax]; P:\LIBMACT\control.c
  01F0A7  40                       inc     eax
  01F0A8  80 e2 fd                 and     dl, 0FDh
  01F0AB  88 90 27 42 0e 00        mov     byte_E4227[eax], dl
  01F0B1  83 f8 40                 cmp     eax, 40h ; '@'
  01F0B4  7c eb                    jl      short loc_1F0A1
  01F0B6  83 3d 2c 2d 04 00 00     cmp     _CONTROL_ExternalEnabled, 0; P:\LIBMACT\control.c
  01F0BD  74 05                    jz      short loc_1F0C4
  01F0BF  e8 70 f4 ff ff           call    CONTROL_ExternalSetup_; P:\LIBMACT\control.c
  01F0C4  c7 05 3c 43 0e 00 01 00 00 00 mov     _CONTROL_Started, 1; P:\LIBMACT\control.c
  01F0CE  83 c4 04                 add     esp, 4
  01F0D1  5d                       pop     ebp
  01F0D2  5f                       pop     edi
  01F0D3  5e                       pop     esi
  01F0D4  59                       pop     ecx
  01F0D5  c3                       retn
  01F0D6  8b c0                    mov     eax, eax

CONTROL_Shutdown_:  ; 1F0D8
  01F0D8  53                       push    ebx
  01F0D9  51                       push    ecx
  01F0DA  52                       push    edx
  01F0DB  83 3d 3c 43 0e 00 00     cmp     _CONTROL_Started, 0; P:\LIBMACT\control.c
  01F0E2  74 20                    jz      short loc_1F104
  01F0E4  31 c0                    xor     eax, eax
  01F0E6  eb 0a                    jmp     short loc_1F0F2
  01F0E8  31 c9                    xor     ecx, ecx
  01F0EA  40                       inc     eax
  01F0EB  89 0c 95 18 43 0e 00     mov     _CONTROL_JoysPresent[edx*4], ecx; P:\LIBMACT\control.c
  01F0F2  31 d2                    xor     edx, edx
  01F0F4  66 89 c2                 mov     dx, ax
  01F0F7  83 fa 02                 cmp     edx, 2
  01F0FA  7c ec                    jl      short loc_1F0E8
  01F0FC  31 db                    xor     ebx, ebx
  01F0FE  89 1d 3c 43 0e 00        mov     _CONTROL_Started, ebx; P:\LIBMACT\control.c
  01F104  5a                       pop     edx
  01F105  59                       pop     ecx
  01F106  5b                       pop     ebx
  01F107  c3                       retn
