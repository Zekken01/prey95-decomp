
VID_Init_:  ; 1BFC0
  01BFC0  51                       push    ecx
  01BFC1  56                       push    esi
  01BFC2  83 ec 1c                 sub     esp, 1Ch
  01BFC5  89 c1                    mov     ecx, eax
  01BFC7  ba 13 00 00 00           mov     edx, 13h
  01BFCC  89 e3                    mov     ebx, esp
  01BFCE  b8 10 00 00 00           mov     eax, 10h
  01BFD3  66 89 14 24              mov     [esp+24h+var_24], dx
  01BFD7  89 e2                    mov     edx, esp
  01BFD9  e8 ca 6a 00 00           call    int386_; int386
  01BFDE  ba c8 03 00 00           mov     edx, 3C8h
  01BFE3  30 c0                    xor     al, al
  01BFE5  ee                       out     dx, al
  01BFE6  31 db                    xor     ebx, ebx
  01BFE8  ba c9 03 00 00           mov     edx, 3C9h
  01BFED  eb 0d                    jmp     short loc_1BFFC
  01BFEF  8a 04 01                 mov     al, [ecx+eax]
  01BFF2  25 ff 00 00 00           and     eax, 0FFh
  01BFF7  c1 f8 02                 sar     eax, 2
  01BFFA  43                       inc     ebx
  01BFFB  ee                       out     dx, al
  01BFFC  0f bf c3                 movsx   eax, bx
  01BFFF  3d 00 03 00 00           cmp     eax, 300h
  01C004  7c e9                    jl      short loc_1BFEF
  01C006  ba 01 00 00 00           mov     edx, 1
  01C00B  bb 40 01 00 00           mov     ebx, 140h
  01C010  b9 c8 00 00 00           mov     ecx, 0C8h
  01C015  be 9a 99 99 3f           mov     esi, 3F99999Ah
  01C01A  b8 08 00 00 00           mov     eax, 8
  01C01F  89 15 f0 3e 0e 00        mov     _vid_flushall, edx; P:\LIBMACT\vidmsdos.c
  01C025  89 1d 04 3f 0e 00        mov     dword_E3F04, ebx
  01C02B  89 0d 08 3f 0e 00        mov     dword_E3F08, ecx
  01C031  89 35 0c 3f 0e 00        mov     dword_E3F0C, esi
  01C037  89 15 fc 3e 0e 00        mov     dword_E3EFC, edx
  01C03D  89 1d 00 3f 0e 00        mov     dword_E3F00, ebx
  01C043  a3 10 3f 0e 00           mov     dword_E3F10, eax
  01C048  ba 00 01 00 00           mov     edx, 100h
  01C04D  bb f0 44 0d 00           mov     ebx, offset _display_buffer_0; P:\LIBMACT\vidmsdos.c
  01C052  89 15 14 3f 0e 00        mov     dword_E3F14, edx
  01C058  89 1d f4 3e 0e 00        mov     _vid, ebx; P:\LIBMACT\vidmsdos.c
  01C05E  83 c4 1c                 add     esp, 1Ch
  01C061  5e                       pop     esi
  01C062  59                       pop     ecx
  01C063  c3                       retn

VID_Shutdown_:  ; 1C064
  01C064  53                       push    ebx
  01C065  52                       push    edx
  01C066  83 ec 1c                 sub     esp, 1Ch
  01C069  ba 03 00 00 00           mov     edx, 3
  01C06E  89 e3                    mov     ebx, esp
  01C070  b8 10 00 00 00           mov     eax, 10h
  01C075  66 89 14 24              mov     [esp+24h+var_24], dx
  01C079  89 e2                    mov     edx, esp
  01C07B  e8 28 6a 00 00           call    int386_; int386
  01C080  83 c4 1c                 add     esp, 1Ch
  01C083  5a                       pop     edx
  01C084  5b                       pop     ebx
  01C085  8d 40 00                 lea     eax, [eax+0]

VID_GetBuffer_:  ; 1C088
  01C088  c3                       retn
  01C089  8d 40 00                 lea     eax, [eax+0]

VID_Update_:  ; 1C08C
  01C08C  51                       push    ecx
  01C08D  56                       push    esi
  01C08E  57                       push    edi
  01C08F  bf 00 00 0a 00           mov     edi, offset unk_A0000
  01C094  31 d2                    xor     edx, edx
  01C096  8b 35 f4 3e 0e 00        mov     esi, _vid; P:\LIBMACT\vidmsdos.c
  01C09C  89 15 f0 3e 0e 00        mov     _vid_flushall, edx; P:\LIBMACT\vidmsdos.c
  01C0A2  fc                       cld
  01C0A3  b9 00 7d 00 00           mov     ecx, 7D00h
  01C0A8  f3 66 a5                 rep movsw
  01C0AB  5f                       pop     edi
  01C0AC  5e                       pop     esi
  01C0AD  59                       pop     ecx
  01C0AE  c3                       retn
  01C0AF  90                       nop

VID_UpdateScreen_:  ; 1C0B0
  01C0B0  51                       push    ecx
  01C0B1  52                       push    edx
  01C0B2  56                       push    esi
  01C0B3  57                       push    edi
  01C0B4  bf 00 00 0a 00           mov     edi, offset unk_A0000
  01C0B9  31 d2                    xor     edx, edx
  01C0BB  8b 35 f4 3e 0e 00        mov     esi, _vid; P:\LIBMACT\vidmsdos.c
  01C0C1  89 15 f0 3e 0e 00        mov     _vid_flushall, edx; P:\LIBMACT\vidmsdos.c
  01C0C7  fc                       cld
  01C0C8  b9 00 7d 00 00           mov     ecx, 7D00h
  01C0CD  f3 66 a5                 rep movsw
  01C0D0  5f                       pop     edi
  01C0D1  5e                       pop     esi
  01C0D2  5a                       pop     edx
  01C0D3  59                       pop     ecx
  01C0D4  c3                       retn
  01C0D5  8d 40 00                 lea     eax, [eax+0]

VID_NormalizePalette_:  ; 1C0D8
  01C0D8  53                       push    ebx
  01C0D9  51                       push    ecx
  01C0DA  52                       push    edx
  01C0DB  89 c1                    mov     ecx, eax
  01C0DD  31 c0                    xor     eax, eax
  01C0DF  0f bf d0                 movsx   edx, ax
  01C0E2  81 fa 00 03 00 00        cmp     edx, 300h
  01C0E8  7c 04                    jl      short loc_1C0EE
  01C0EA  5a                       pop     edx
  01C0EB  59                       pop     ecx
  01C0EC  5b                       pop     ebx
  01C0ED  c3                       retn
  01C0EE  31 db                    xor     ebx, ebx
  01C0F0  8a 1c 11                 mov     bl, [ecx+edx]
  01C0F3  c1 fb 02                 sar     ebx, 2
  01C0F6  40                       inc     eax
  01C0F7  88 1c 11                 mov     [ecx+edx], bl
  01C0FA  0f bf d0                 movsx   edx, ax
  01C0FD  81 fa 00 03 00 00        cmp     edx, 300h
  01C103  7c e9                    jl      short loc_1C0EE
  01C105  5a                       pop     edx
  01C106  59                       pop     ecx
  01C107  5b                       pop     ebx
  01C108  c3                       retn
  01C109  8d 40 00                 lea     eax, [eax+0]

VID_GetPalette_:  ; 1C10C
  01C10C  53                       push    ebx
  01C10D  51                       push    ecx
  01C10E  52                       push    edx
  01C10F  56                       push    esi
  01C110  89 c6                    mov     esi, eax
  01C112  ba c7 03 00 00           mov     edx, 3C7h
  01C117  30 c0                    xor     al, al
  01C119  ee                       out     dx, al
  01C11A  31 db                    xor     ebx, ebx
  01C11C  ba c9 03 00 00           mov     edx, 3C9h
  01C121  0f bf cb                 movsx   ecx, bx
  01C124  81 f9 00 03 00 00        cmp     ecx, 300h
  01C12A  7c 05                    jl      short loc_1C131
  01C12C  5e                       pop     esi
  01C12D  5a                       pop     edx
  01C12E  59                       pop     ecx
  01C12F  5b                       pop     ebx
  01C130  c3                       retn
  01C131  29 c0                    sub     eax, eax
  01C133  ec                       in      al, dx
  01C134  c0 e0 02                 shl     al, 2
  01C137  43                       inc     ebx
  01C138  88 04 31                 mov     [ecx+esi], al
  01C13B  0f bf cb                 movsx   ecx, bx
  01C13E  81 f9 00 03 00 00        cmp     ecx, 300h
  01C144  7c eb                    jl      short loc_1C131
  01C146  5e                       pop     esi
  01C147  5a                       pop     edx
  01C148  59                       pop     ecx
  01C149  5b                       pop     ebx
  01C14A  c3                       retn
  01C14B  90                       nop

VID_SetPalette_:  ; 1C14C
  01C14C  53                       push    ebx
  01C14D  51                       push    ecx
  01C14E  52                       push    edx
  01C14F  89 c1                    mov     ecx, eax
  01C151  ba c8 03 00 00           mov     edx, 3C8h
  01C156  30 c0                    xor     al, al
  01C158  ee                       out     dx, al
  01C159  31 db                    xor     ebx, ebx
  01C15B  ba c9 03 00 00           mov     edx, 3C9h
  01C160  0f bf c3                 movsx   eax, bx
  01C163  3d 00 03 00 00           cmp     eax, 300h
  01C168  7c 04                    jl      short loc_1C16E
  01C16A  5a                       pop     edx
  01C16B  59                       pop     ecx
  01C16C  5b                       pop     ebx
  01C16D  c3                       retn
  01C16E  8a 04 01                 mov     al, [ecx+eax]
  01C171  25 ff 00 00 00           and     eax, 0FFh
  01C176  c1 f8 02                 sar     eax, 2
  01C179  43                       inc     ebx
  01C17A  ee                       out     dx, al
  01C17B  0f bf c3                 movsx   eax, bx
  01C17E  3d 00 03 00 00           cmp     eax, 300h
  01C183  7c e9                    jl      short loc_1C16E
  01C185  5a                       pop     edx
  01C186  59                       pop     ecx
  01C187  5b                       pop     ebx
  01C188  c3                       retn
  01C189  8d 40 00                 lea     eax, [eax+0]

VID_ClearViewBuffer_:  ; 1C18C
  01C18C  51                       push    ecx
  01C18D  57                       push    edi
  01C18E  8b 3d f4 3e 0e 00        mov     edi, _vid; P:\LIBMACT\vidmsdos.c
  01C194  fc                       cld
  01C195  89 c1                    mov     ecx, eax
  01C197  c1 e1 08                 shl     ecx, 8
  01C19A  01 c8                    add     eax, ecx
  01C19C  b9 00 7d 00 00           mov     ecx, 7D00h
  01C1A1  f3 66 ab                 rep stosw
  01C1A4  5f                       pop     edi
  01C1A5  59                       pop     ecx
  01C1A6  8b c0                    mov     eax, eax

ServiceEvents_:  ; 1C1A8
  01C1A8  c3                       retn
  01C1A9  8d 40 00                 lea     eax, [eax+0]

MOUSE_GetPosition_:  ; 1C1AC
  01C1AC  53                       push    ebx
  01C1AD  51                       push    ecx
  01C1AE  56                       push    esi
  01C1AF  83 ec 38                 sub     esp, 38h
  01C1B2  89 c6                    mov     esi, eax
  01C1B4  89 d1                    mov     ecx, edx
  01C1B6  ba 03 00 00 00           mov     edx, 3
  01C1BB  8d 5c 24 1c              lea     ebx, [esp+44h+var_28]
  01C1BF  b8 33 00 00 00           mov     eax, 33h ; '3'
  01C1C4  66 89 14 24              mov     [esp+44h+var_44], dx
  01C1C8  89 e2                    mov     edx, esp
  01C1CA  e8 d9 68 00 00           call    int386_; int386
  01C1CF  8b 44 24 22              mov     eax, [esp+44h+var_22]
  01C1D3  c1 f8 10                 sar     eax, 10h
  01C1D6  89 06                    mov     [esi], eax
  01C1D8  8b 44 24 26              mov     eax, [esp+44h+var_1E]
  01C1DC  c1 f8 10                 sar     eax, 10h
  01C1DF  89 01                    mov     [ecx], eax
  01C1E1  83 c4 38                 add     esp, 38h
  01C1E4  5e                       pop     esi
  01C1E5  59                       pop     ecx
  01C1E6  5b                       pop     ebx
  01C1E7  c3                       retn

MOUSE_GetDelta_:  ; 1C1E8
  01C1E8  53                       push    ebx
  01C1E9  51                       push    ecx
  01C1EA  56                       push    esi
  01C1EB  83 ec 38                 sub     esp, 38h
  01C1EE  89 c6                    mov     esi, eax
  01C1F0  89 d1                    mov     ecx, edx
  01C1F2  ba 0b 00 00 00           mov     edx, 0Bh
  01C1F7  8d 5c 24 1c              lea     ebx, [esp+44h+var_28]
  01C1FB  b8 33 00 00 00           mov     eax, 33h ; '3'
  01C200  66 89 14 24              mov     [esp+44h+var_44], dx
  01C204  89 e2                    mov     edx, esp
  01C206  e8 9d 68 00 00           call    int386_; int386
  01C20B  8b 44 24 22              mov     eax, [esp+44h+var_22]
  01C20F  c1 f8 10                 sar     eax, 10h
  01C212  89 06                    mov     [esi], eax
  01C214  8b 44 24 26              mov     eax, [esp+44h+var_1E]
  01C218  c1 f8 10                 sar     eax, 10h
  01C21B  89 01                    mov     [ecx], eax
  01C21D  83 c4 38                 add     esp, 38h
  01C220  5e                       pop     esi
  01C221  59                       pop     ecx
  01C222  5b                       pop     ebx
  01C223  c3                       retn

MOUSE_GetButtons_:  ; 1C224
  01C224  53                       push    ebx
  01C225  52                       push    edx
  01C226  83 ec 38                 sub     esp, 38h
  01C229  ba 03 00 00 00           mov     edx, 3
  01C22E  8d 5c 24 1c              lea     ebx, [esp+40h+var_24]
  01C232  b8 33 00 00 00           mov     eax, 33h ; '3'
  01C237  66 89 14 24              mov     [esp+40h+var_40], dx
  01C23B  89 e2                    mov     edx, esp
  01C23D  e8 66 68 00 00           call    int386_; int386
  01C242  31 c0                    xor     eax, eax
  01C244  8a 44 24 20              mov     al, [esp+40h+var_20]
  01C248  83 c4 38                 add     esp, 38h
  01C24B  5a                       pop     edx
  01C24C  5b                       pop     ebx
  01C24D  c3                       retn
  01C24E  8b c0                    mov     eax, eax

MOUSE_Init_:  ; 1C250
  01C250  53                       push    ebx
  01C251  52                       push    edx
  01C252  83 ec 38                 sub     esp, 38h
  01C255  89 e3                    mov     ebx, esp
  01C257  31 d2                    xor     edx, edx
  01C259  b8 33 00 00 00           mov     eax, 33h ; '3'
  01C25E  66 89 54 24 1c           mov     [esp+40h+var_24], dx
  01C263  8d 54 24 1c              lea     edx, [esp+40h+var_24]
  01C267  e8 3c 68 00 00           call    int386_; int386
  01C26C  31 c0                    xor     eax, eax
  01C26E  66 8b 04 24              mov     ax, [esp+40h+var_40]
  01C272  3d ff ff 00 00           cmp     eax, 0FFFFh
  01C277  0f 94 c0                 setz    al
  01C27A  25 ff 00 00 00           and     eax, 0FFh
  01C27F  83 c4 38                 add     esp, 38h
  01C282  5a                       pop     edx
  01C283  5b                       pop     ebx
  01C284  c3                       retn
  01C285  00 00 00 00 00 00 00 00 00 00 00 align 10h
