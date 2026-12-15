
KB_KeyEvent_:  ; 1D120
  01D120  53                       push    ebx
  01D121  51                       push    ecx
  01D122  85 d2                    test    edx, edx
  01D124  75 0b                    jnz     short loc_1D131
  01D126  30 ff                    xor     bh, bh
  01D128  88 b8 c0 40 0e 00        mov     _KB_KeyDown[eax], bh; P:\LIBMACT\keyboard.c
  01D12E  59                       pop     ecx
  01D12F  5b                       pop     ebx
  01D130  c3                       retn
  01D131  c6 80 c0 40 0e 00 01     mov     _KB_KeyDown[eax], 1; P:\LIBMACT\keyboard.c
  01D138  a2 54 41 0e 00           mov     _KB_LastScan, al; P:\LIBMACT\keyboard.c
  01D13D  8b 15 44 41 0e 00        mov     edx, _KeyPadActive; P:\LIBMACT\keyboard.c
  01D143  85 d2                    test    edx, edx
  01D145  75 1d                    jnz     short loc_1D164
  01D147  83 f8 47                 cmp     eax, 47h ; 'G'
  01D14A  7c 05                    jl      short loc_1D151
  01D14C  83 f8 53                 cmp     eax, 53h ; 'S'
  01D14F  7e 0f                    jle     short loc_1D160
  01D151  83 f8 67                 cmp     eax, 67h ; 'g'
  01D154  7c 05                    jl      short loc_1D15B
  01D156  83 f8 68                 cmp     eax, 68h ; 'h'
  01D159  7e 05                    jle     short loc_1D160
  01D15B  83 f8 37                 cmp     eax, 37h ; '7'
  01D15E  75 04                    jnz     short loc_1D164
  01D160  30 d2                    xor     dl, dl
  01D162  eb 20                    jmp     short loc_1D184
  01D164  80 3d f6 40 0e 00 00     cmp     byte_E40F6, 0
  01D16B  75 09                    jnz     short loc_1D176
  01D16D  80 3d ea 40 0e 00 00     cmp     byte_E40EA, 0
  01D174  74 08                    jz      short loc_1D17E
  01D176  8a 90 a2 2a 04 00        mov     dl, _ShiftNames[eax]; P:\LIBMACT\keyboard.c
  01D17C  eb 06                    jmp     short loc_1D184
  01D17E  8a 90 22 2a 04 00        mov     dl, _ASCIINames[eax]; P:\LIBMACT\keyboard.c
  01D184  8b 1d 40 41 0e 00        mov     ebx, _Keytail; P:\LIBMACT\keyboard.c
  01D18A  43                       inc     ebx
  01D18B  81 e3 ff 00 00 00        and     ebx, 0FFh
  01D191  3b 1d 4c 41 0e 00        cmp     ebx, _Keyhead; P:\LIBMACT\keyboard.c
  01D197  74 12                    jz      short loc_1D1AB
  01D199  8b 0d 40 41 0e 00        mov     ecx, _Keytail; P:\LIBMACT\keyboard.c
  01D19F  88 91 c0 3f 0e 00        mov     _KeyboardQueue[ecx], dl; P:\LIBMACT\keyboard.c
  01D1A5  89 1d 40 41 0e 00        mov     _Keytail, ebx; P:\LIBMACT\keyboard.c
  01D1AB  84 d2                    test    dl, dl
  01D1AD  75 27                    jnz     short loc_1D1D6
  01D1AF  8b 15 40 41 0e 00        mov     edx, _Keytail; P:\LIBMACT\keyboard.c
  01D1B5  42                       inc     edx
  01D1B6  81 e2 ff 00 00 00        and     edx, 0FFh
  01D1BC  3b 15 4c 41 0e 00        cmp     edx, _Keyhead; P:\LIBMACT\keyboard.c
  01D1C2  74 12                    jz      short loc_1D1D6
  01D1C4  8b 1d 40 41 0e 00        mov     ebx, _Keytail; P:\LIBMACT\keyboard.c
  01D1CA  88 83 c0 3f 0e 00        mov     _KeyboardQueue[ebx], al; P:\LIBMACT\keyboard.c
  01D1D0  89 15 40 41 0e 00        mov     _Keytail, edx; P:\LIBMACT\keyboard.c
  01D1D6  59                       pop     ecx
  01D1D7  5b                       pop     ebx
  01D1D8  c3                       retn
  01D1D9  8d 40 00                 lea     eax, [eax+0]

KB_Isr_:  ; 1D1DC
  01D1DC  60                       pusha
  01D1DD  1e                       push    ds
  01D1DE  06                       push    es
  01D1DF  0f a0                    push    fs
  01D1E1  0f a8                    push    gs
  01D1E3  89 e5                    mov     ebp, esp
  01D1E5  fc                       cld
  01D1E6  e8 a5 3e 00 00           call    __GETDS
  01D1EB  ba 60 00 00 00           mov     edx, 60h ; '`'
  01D1F0  29 c0                    sub     eax, eax
  01D1F2  ec                       in      al, dx; 8042 keyboard controller data register
  01D1F3  ba 61 00 00 00           mov     edx, 61h ; 'a'
  01D1F8  89 c6                    mov     esi, eax
  01D1FA  89 c3                    mov     ebx, eax
  01D1FC  29 c0                    sub     eax, eax
  01D1FE  ec                       in      al, dx; PC/XT PPI port B bits:
  01D1FF  89 c1                    mov     ecx, eax
  01D201  0c 80                    or      al, 80h
  01D203  ee                       out     dx, al; PC/XT PPI port B bits:
  01D204  88 c8                    mov     al, cl
  01D206  ee                       out     dx, al; PC/XT PPI port B bits:
  01D207  b8 01 00 00 00           mov     eax, 1
  01D20C  8b 0d 48 41 0e 00        mov     ecx, _PauseCount; P:\LIBMACT\keyboard.c
  01D212  8a 89 94 29 04 00        mov     cl, _PauseScanCode[ecx]; P:\LIBMACT\keyboard.c
  01D218  81 e1 ff 00 00 00        and     ecx, 0FFh
  01D21E  39 ce                    cmp     esi, ecx
  01D220  75 34                    jnz     short loc_1D256
  01D222  8b 0d 48 41 0e 00        mov     ecx, _PauseCount; P:\LIBMACT\keyboard.c
  01D228  01 05 48 41 0e 00        add     _PauseCount, eax; P:\LIBMACT\keyboard.c
  01D22E  83 3d 48 41 0e 00 06     cmp     _PauseCount, 6; P:\LIBMACT\keyboard.c
  01D235  75 1d                    jnz     short loc_1D254
  01D237  bb 59 00 00 00           mov     ebx, 59h ; 'Y'
  01D23C  80 3d 19 41 0e 00 00     cmp     byte_E4119, 0
  01D243  74 05                    jz      short loc_1D24A
  01D245  bb d9 00 00 00           mov     ebx, 0D9h
  01D24A  31 f6                    xor     esi, esi
  01D24C  89 35 48 41 0e 00        mov     _PauseCount, esi; P:\LIBMACT\keyboard.c
  01D252  eb 02                    jmp     short loc_1D256
  01D254  31 c0                    xor     eax, eax
  01D256  85 c0                    test    eax, eax
  01D258  0f 84 42 01 00 00        jz      loc_1D3A0
  01D25E  31 ff                    xor     edi, edi
  01D260  89 3d 48 41 0e 00        mov     _PauseCount, edi; P:\LIBMACT\keyboard.c
  01D266  80 3d 19 41 0e 00 00     cmp     byte_E4119, 0
  01D26D  74 08                    jz      short loc_1D277
  01D26F  30 c9                    xor     cl, cl
  01D271  88 0d 19 41 0e 00        mov     byte_E4119, cl
  01D277  81 fb e0 00 00 00        cmp     ebx, 0E0h
  01D27D  75 0f                    jnz     short loc_1D28E
  01D27F  c7 05 50 41 0e 00 01 00 00 00 mov     _ExtendedKeyFlag, 1; P:\LIBMACT\keyboard.c
  01D289  e9 12 01 00 00           jmp     loc_1D3A0
  01D28E  89 d9                    mov     ecx, ebx
  01D290  89 d8                    mov     eax, ebx
  01D292  81 e1 80 00 00 00        and     ecx, 80h
  01D298  83 e0 7f                 and     eax, 7Fh
  01D29B  83 3d 50 41 0e 00 00     cmp     _ExtendedKeyFlag, 0; P:\LIBMACT\keyboard.c
  01D2A2  74 19                    jz      short loc_1D2BD
  01D2A4  83 f8 2a                 cmp     eax, 2Ah ; '*'
  01D2A7  74 05                    jz      short loc_1D2AE
  01D2A9  83 f8 36                 cmp     eax, 36h ; '6'
  01D2AC  75 04                    jnz     short loc_1D2B2
  01D2AE  31 db                    xor     ebx, ebx
  01D2B0  eb 0b                    jmp     short loc_1D2BD
  01D2B2  8a 80 a2 29 04 00        mov     al, _ExtendedScanCodes[eax]; P:\LIBMACT\keyboard.c
  01D2B8  25 ff 00 00 00           and     eax, 0FFh
  01D2BD  85 db                    test    ebx, ebx
  01D2BF  0f 84 d3 00 00 00        jz      loc_1D398
  01D2C5  85 c9                    test    ecx, ecx
  01D2C7  74 0d                    jz      short loc_1D2D6
  01D2C9  30 f6                    xor     dh, dh
  01D2CB  88 b0 c0 40 0e 00        mov     _KB_KeyDown[eax], dh; P:\LIBMACT\keyboard.c
  01D2D1  e9 c2 00 00 00           jmp     loc_1D398
  01D2D6  c6 80 c0 40 0e 00 01     mov     _KB_KeyDown[eax], 1; P:\LIBMACT\keyboard.c
  01D2DD  a2 54 41 0e 00           mov     _KB_LastScan, al; P:\LIBMACT\keyboard.c
  01D2E2  8b 1d 44 41 0e 00        mov     ebx, _KeyPadActive; P:\LIBMACT\keyboard.c
  01D2E8  85 db                    test    ebx, ebx
  01D2EA  75 1d                    jnz     short loc_1D309
  01D2EC  83 f8 47                 cmp     eax, 47h ; 'G'
  01D2EF  7c 05                    jl      short loc_1D2F6
  01D2F1  83 f8 53                 cmp     eax, 53h ; 'S'
  01D2F4  7e 0f                    jle     short loc_1D305
  01D2F6  83 f8 67                 cmp     eax, 67h ; 'g'
  01D2F9  7c 05                    jl      short loc_1D300
  01D2FB  83 f8 68                 cmp     eax, 68h ; 'h'
  01D2FE  7e 05                    jle     short loc_1D305
  01D300  83 f8 37                 cmp     eax, 37h ; '7'
  01D303  75 04                    jnz     short loc_1D309
  01D305  30 db                    xor     bl, bl
  01D307  eb 20                    jmp     short loc_1D329
  01D309  80 3d f6 40 0e 00 00     cmp     byte_E40F6, 0
  01D310  75 09                    jnz     short loc_1D31B
  01D312  80 3d ea 40 0e 00 00     cmp     byte_E40EA, 0
  01D319  74 08                    jz      short loc_1D323
  01D31B  8a 98 a2 2a 04 00        mov     bl, _ShiftNames[eax]; P:\LIBMACT\keyboard.c
  01D321  eb 06                    jmp     short loc_1D329
  01D323  8a 98 22 2a 04 00        mov     bl, _ASCIINames[eax]; P:\LIBMACT\keyboard.c
  01D329  8b 0d 40 41 0e 00        mov     ecx, _Keytail; P:\LIBMACT\keyboard.c
  01D32F  41                       inc     ecx
  01D330  81 e1 ff 00 00 00        and     ecx, 0FFh
  01D336  84 db                    test    bl, bl
  01D338  75 45                    jnz     short loc_1D37F
  01D33A  3b 0d 4c 41 0e 00        cmp     ecx, _Keyhead; P:\LIBMACT\keyboard.c
  01D340  74 14                    jz      short loc_1D356
  01D342  8b 1d 40 41 0e 00        mov     ebx, _Keytail; P:\LIBMACT\keyboard.c
  01D348  30 d2                    xor     dl, dl
  01D34A  88 93 c0 3f 0e 00        mov     _KeyboardQueue[ebx], dl; P:\LIBMACT\keyboard.c
  01D350  89 0d 40 41 0e 00        mov     _Keytail, ecx; P:\LIBMACT\keyboard.c
  01D356  8b 1d 40 41 0e 00        mov     ebx, _Keytail; P:\LIBMACT\keyboard.c
  01D35C  43                       inc     ebx
  01D35D  81 e3 ff 00 00 00        and     ebx, 0FFh
  01D363  3b 1d 4c 41 0e 00        cmp     ebx, _Keyhead; P:\LIBMACT\keyboard.c
  01D369  74 2d                    jz      short loc_1D398
  01D36B  8b 0d 40 41 0e 00        mov     ecx, _Keytail; P:\LIBMACT\keyboard.c
  01D371  88 81 c0 3f 0e 00        mov     _KeyboardQueue[ecx], al; P:\LIBMACT\keyboard.c
  01D377  89 1d 40 41 0e 00        mov     _Keytail, ebx; P:\LIBMACT\keyboard.c
  01D37D  eb 19                    jmp     short loc_1D398
  01D37F  3b 0d 4c 41 0e 00        cmp     ecx, _Keyhead; P:\LIBMACT\keyboard.c
  01D385  74 11                    jz      short loc_1D398
  01D387  a1 40 41 0e 00           mov     eax, _Keytail; P:\LIBMACT\keyboard.c
  01D38C  88 98 c0 3f 0e 00        mov     _KeyboardQueue[eax], bl; P:\LIBMACT\keyboard.c
  01D392  89 0d 40 41 0e 00        mov     _Keytail, ecx; P:\LIBMACT\keyboard.c
  01D398  31 f6                    xor     esi, esi
  01D39A  89 35 50 41 0e 00        mov     _ExtendedKeyFlag, esi; P:\LIBMACT\keyboard.c
  01D3A0  b0 20                    mov     al, 20h ; ' '
  01D3A2  ba 20 00 00 00           mov     edx, 20h ; ' '
  01D3A7  ee                       out     dx, al; Interrupt controller, 8259A.
  01D3A8  0f a9                    pop     gs
  01D3AA  0f a1                    pop     fs
  01D3AC  07                       pop     es
  01D3AD  1f                       pop     ds
  01D3AE  61                       popa
  01D3AF  cf                       iret

KB_KeyWaiting_:  ; 1D3B0
  01D3B0  a1 4c 41 0e 00           mov     eax, _Keyhead; P:\LIBMACT\keyboard.c
  01D3B5  3b 05 40 41 0e 00        cmp     eax, _Keytail; P:\LIBMACT\keyboard.c
  01D3BB  0f 95 c0                 setnz   al
  01D3BE  25 ff 00 00 00           and     eax, 0FFh
  01D3C3  c3                       retn

KB_Getch_:  ; 1D3C4
  01D3C4  52                       push    edx
  01D3C5  a1 4c 41 0e 00           mov     eax, _Keyhead; P:\LIBMACT\keyboard.c
  01D3CA  3b 05 40 41 0e 00        cmp     eax, _Keytail; P:\LIBMACT\keyboard.c
  01D3D0  0f 95 c0                 setnz   al
  01D3D3  25 ff 00 00 00           and     eax, 0FFh
  01D3D8  75 07                    jnz     short loc_1D3E1
  01D3DA  e8 c9 ed ff ff           call    ServiceEvents_; P:\LIBMACT\vidmsdos.c
  01D3DF  eb e4                    jmp     short loc_1D3C5
  01D3E1  a1 4c 41 0e 00           mov     eax, _Keyhead; P:\LIBMACT\keyboard.c
  01D3E6  8a 80 c0 3f 0e 00        mov     al, _KeyboardQueue[eax]; P:\LIBMACT\keyboard.c
  01D3EC  8b 15 4c 41 0e 00        mov     edx, _Keyhead; P:\LIBMACT\keyboard.c
  01D3F2  42                       inc     edx
  01D3F3  81 e2 ff 00 00 00        and     edx, 0FFh
  01D3F9  89 15 4c 41 0e 00        mov     _Keyhead, edx; P:\LIBMACT\keyboard.c
  01D3FF  5a                       pop     edx
  01D400  c3                       retn
  01D401  8d 40 00                 lea     eax, [eax+0]

KB_Addch_:  ; 1D404
  01D404  53                       push    ebx
  01D405  52                       push    edx
  01D406  8b 15 40 41 0e 00        mov     edx, _Keytail; P:\LIBMACT\keyboard.c
  01D40C  42                       inc     edx
  01D40D  81 e2 ff 00 00 00        and     edx, 0FFh
  01D413  3b 15 4c 41 0e 00        cmp     edx, _Keyhead; P:\LIBMACT\keyboard.c
  01D419  74 12                    jz      short loc_1D42D
  01D41B  8b 1d 40 41 0e 00        mov     ebx, _Keytail; P:\LIBMACT\keyboard.c
  01D421  88 83 c0 3f 0e 00        mov     _KeyboardQueue[ebx], al; P:\LIBMACT\keyboard.c
  01D427  89 15 40 41 0e 00        mov     _Keytail, edx; P:\LIBMACT\keyboard.c
  01D42D  5a                       pop     edx
  01D42E  5b                       pop     ebx
  01D42F  c3                       retn

KB_TurnKeypadOn_:  ; 1D430
  01D430  c7 05 44 41 0e 00 01 00 00 00 mov     _KeyPadActive, 1; P:\LIBMACT\keyboard.c
  01D43A  c3                       retn
  01D43B  90                       nop

KB_TurnKeypadOff_:  ; 1D43C
  01D43C  52                       push    edx
  01D43D  31 d2                    xor     edx, edx
  01D43F  89 15 44 41 0e 00        mov     _KeyPadActive, edx; P:\LIBMACT\keyboard.c
  01D445  5a                       pop     edx
  01D446  c3                       retn
  01D447  90                       nop

KB_KeypadActive_:  ; 1D448
  01D448  a1 44 41 0e 00           mov     eax, _KeyPadActive; P:\LIBMACT\keyboard.c
  01D44D  c3                       retn
  01D44E  8b c0                    mov     eax, eax

KB_FlushKeyboardQueue_:  ; 1D450
  01D450  52                       push    edx
  01D451  31 d2                    xor     edx, edx
  01D453  89 15 4c 41 0e 00        mov     _Keyhead, edx; P:\LIBMACT\keyboard.c
  01D459  89 15 40 41 0e 00        mov     _Keytail, edx; P:\LIBMACT\keyboard.c
  01D45F  5a                       pop     edx
  01D460  c3                       retn
  01D461  8d 40 00                 lea     eax, [eax+0]

KB_ClearKeysDown_:  ; 1D464
  01D464  53                       push    ebx
  01D465  52                       push    edx
  01D466  30 e4                    xor     ah, ah
  01D468  88 25 54 41 0e 00        mov     _KB_LastScan, ah; P:\LIBMACT\keyboard.c
  01D46E  bb 80 00 00 00           mov     ebx, 80h
  01D473  b8 c0 40 0e 00           mov     eax, offset _KB_KeyDown; P:\LIBMACT\keyboard.c
  01D478  31 d2                    xor     edx, edx
  01D47A  e8 91 e7 ff ff           call    memset_; set386
  01D47F  5a                       pop     edx
  01D480  5b                       pop     ebx
  01D481  c3                       retn
  01D482  8b c0                    mov     eax, eax

KB_ScanCodeToString_:  ; 1D484
  01D484  52                       push    edx
  01D485  31 d2                    xor     edx, edx
  01D487  88 c2                    mov     dl, al
  01D489  83 fa 6a                 cmp     edx, 6Ah ; 'j'
  01D48C  7c 02                    jl      short loc_1D490
  01D48E  30 c0                    xor     al, al
  01D490  25 ff 00 00 00           and     eax, 0FFh
  01D495  8b 04 85 24 2b 04 00     mov     eax, _ScanStrings[eax*4]; P:\LIBMACT\keyboard.c
  01D49C  5a                       pop     edx
  01D49D  c3                       retn
  01D49E  8b c0                    mov     eax, eax

KB_StringToScanCode_:  ; 1D4A0
  01D4A0  53                       push    ebx
  01D4A1  51                       push    ecx; s2
  01D4A2  52                       push    edx; s1
  01D4A3  89 c1                    mov     ecx, eax
  01D4A5  30 db                    xor     bl, bl
  01D4A7  31 c0                    xor     eax, eax
  01D4A9  88 d8                    mov     al, bl
  01D4AB  83 f8 6a                 cmp     eax, 6Ah ; 'j'
  01D4AE  7c 06                    jl      short loc_1D4B6
  01D4B0  30 d8                    xor     al, bl
  01D4B2  5a                       pop     edx
  01D4B3  59                       pop     ecx
  01D4B4  5b                       pop     ebx
  01D4B5  c3                       retn
  01D4B6  89 ca                    mov     edx, ecx
  01D4B8  8b 04 85 24 2b 04 00     mov     eax, _ScanStrings[eax*4]; P:\LIBMACT\keyboard.c
  01D4BF  e8 42 4b 00 00           call    strcmpi_; stricmp
  01D4C4  85 c0                    test    eax, eax
  01D4C6  75 06                    jnz     short loc_1D4CE
  01D4C8  88 d8                    mov     al, bl
  01D4CA  5a                       pop     edx
  01D4CB  59                       pop     ecx
  01D4CC  5b                       pop     ebx
  01D4CD  c3                       retn
  01D4CE  fe c3                    inc     bl
  01D4D0  31 c0                    xor     eax, eax
  01D4D2  88 d8                    mov     al, bl
  01D4D4  83 f8 6a                 cmp     eax, 6Ah ; 'j'
  01D4D7  7c dd                    jl      short loc_1D4B6
  01D4D9  30 d8                    xor     al, bl
  01D4DB  5a                       pop     edx
  01D4DC  59                       pop     ecx
  01D4DD  5b                       pop     ebx
  01D4DE  c3                       retn
  01D4DF  90                       nop

KB_Startup_:  ; 1D4E0
  01D4E0  53                       push    ebx
  01D4E1  51                       push    ecx
  01D4E2  52                       push    edx
  01D4E3  8b 15 90 29 04 00        mov     edx, _KeyboardStarted; P:\LIBMACT\keyboard.c
  01D4E9  85 d2                    test    edx, edx
  01D4EB  75 76                    jnz     short loc_1D563
  01D4ED  bb 01 00 00 00           mov     ebx, 1
  01D4F2  31 c9                    xor     ecx, ecx
  01D4F4  89 1d 90 29 04 00        mov     _KeyboardStarted, ebx; P:\LIBMACT\keyboard.c
  01D4FA  89 15 44 41 0e 00        mov     _KeyPadActive, edx; P:\LIBMACT\keyboard.c
  01D500  89 15 4c 41 0e 00        mov     _Keyhead, edx; P:\LIBMACT\keyboard.c
  01D506  89 15 40 41 0e 00        mov     _Keytail, edx; P:\LIBMACT\keyboard.c
  01D50C  30 e4                    xor     ah, ah
  01D50E  88 25 54 41 0e 00        mov     _KB_LastScan, ah; P:\LIBMACT\keyboard.c
  01D514  bb 80 00 00 00           mov     ebx, 80h
  01D519  b8 c0 40 0e 00           mov     eax, offset _KB_KeyDown; P:\LIBMACT\keyboard.c
  01D51E  e8 ed e6 ff ff           call    memset_; set386
  01D523  89 0d 48 41 0e 00        mov     _PauseCount, ecx; P:\LIBMACT\keyboard.c
  01D529  89 0d 50 41 0e 00        mov     _ExtendedKeyFlag, ecx; P:\LIBMACT\keyboard.c
  01D52F  b8 09 00 00 00           mov     eax, 9
  01D534  bb dc d1 01 00           mov     ebx, offset KB_Isr_; P:\LIBMACT\keyboard.c
  01D539  e8 d2 58 00 00           call    _dos_getvect_; d_getvec
  01D53E  8c c9                    mov     ecx, cs
  01D540  a3 9c 29 04 00           mov     _oldkeyboardisr, eax; P:\LIBMACT\keyboard.c
  01D545  b8 09 80 00 00           mov     eax, 8009h
  01D54A  66 89 15 a0 29 04 00     mov     word_429A0, dx
  01D551  e8 ee 58 00 00           call    _dos_setvect_; d_setvec
  01D556  68 3c 10 04 00           push    offset aKbStartupKeybo; "KB_Startup: Keyboard Started\n"
  01D55B  e8 0f fa ff ff           call    printf_; printf
  01D560  83 c4 04                 add     esp, 4
  01D563  5a                       pop     edx
  01D564  59                       pop     ecx
  01D565  5b                       pop     ebx
  01D566  c3                       retn
  01D567  90                       nop

KB_Shutdown_:  ; 1D568
  01D568  53                       push    ebx
  01D569  51                       push    ecx
  01D56A  52                       push    edx
  01D56B  56                       push    esi
  01D56C  83 3d 90 29 04 00 00     cmp     _KeyboardStarted, 0; P:\LIBMACT\keyboard.c
  01D573  74 62                    jz      short loc_1D5D7
  01D575  b8 09 00 00 00           mov     eax, 9
  01D57A  66 8b 0d a0 29 04 00     mov     cx, word_429A0
  01D581  8b 1d 9c 29 04 00        mov     ebx, _oldkeyboardisr; P:\LIBMACT\keyboard.c
  01D587  e8 b8 58 00 00           call    _dos_setvect_; d_setvec
  01D58C  31 db                    xor     ebx, ebx
  01D58E  89 1d 48 41 0e 00        mov     _PauseCount, ebx; P:\LIBMACT\keyboard.c
  01D594  89 1d 50 41 0e 00        mov     _ExtendedKeyFlag, ebx; P:\LIBMACT\keyboard.c
  01D59A  bb 1a 04 00 00           mov     ebx, 41Ah
  01D59F  b8 1c 04 00 00           mov     eax, 41Ch
  01D5A4  31 f6                    xor     esi, esi
  01D5A6  66 8b 1b                 mov     bx, [ebx]
  01D5A9  89 35 90 29 04 00        mov     _KeyboardStarted, esi; P:\LIBMACT\keyboard.c
  01D5AF  66 89 18                 mov     [eax], bx
  01D5B2  89 35 4c 41 0e 00        mov     _Keyhead, esi; P:\LIBMACT\keyboard.c
  01D5B8  89 35 40 41 0e 00        mov     _Keytail, esi; P:\LIBMACT\keyboard.c
  01D5BE  30 e4                    xor     ah, ah
  01D5C0  88 25 54 41 0e 00        mov     _KB_LastScan, ah; P:\LIBMACT\keyboard.c
  01D5C6  bb 80 00 00 00           mov     ebx, 80h
  01D5CB  b8 c0 40 0e 00           mov     eax, offset _KB_KeyDown; P:\LIBMACT\keyboard.c
  01D5D0  31 d2                    xor     edx, edx
  01D5D2  e8 39 e6 ff ff           call    memset_; set386
  01D5D7  5e                       pop     esi
  01D5D8  5a                       pop     edx
  01D5D9  59                       pop     ecx
  01D5DA  5b                       pop     ebx
  01D5DB  c3                       retn
  01D5DC  00 00 00 00              align 10h
