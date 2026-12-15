
; ==== raster.asm + precise.asm (object 2) 30000-3019D
RASTER_DrawBlockPrep_:
  030000  a1 d4 33 0d 00           mov     eax, _RASTER_srcptr; raster.asm
  030005  8b 1d dc 33 0d 00        mov     ebx, _RASTER_vlookup; D:\SOURCE\PREY\texture.c
  03000B  8b 0d ac 33 0d 00        mov     ecx, _RASTER_uand; D:\SOURCE\PREY\texture.c
  030011  8b 15 b0 33 0d 00        mov     edx, _RASTER_vand; D:\SOURCE\PREY\texture.c
  030017  a3 e4 00 03 00           mov     ds:dword_300E4, eax
  03001C  89 1d c4 00 03 00        mov     ds:dword_300C4, ebx
  030022  89 0d ca 00 03 00        mov     ds:dword_300CA, ecx
  030028  89 15 bd 00 03 00        mov     ds:dword_300BD, edx
  03002E  a1 88 33 0d 00           mov     eax, _RASTER_vshift; D:\SOURCE\PREY\texture.c
  030033  8b 1d 94 33 0d 00        mov     ebx, _RASTER_shademap; D:\SOURCE\PREY\texture.c
  030039  8b 0d 8c 33 0d 00        mov     ecx, _RASTER_shadeshift; D:\SOURCE\PREY\texture.c
  03003F  8b 15 90 33 0d 00        mov     edx, _RASTER_fracshift; D:\SOURCE\PREY\texture.c
  030045  a2 d0 00 03 00           mov     ds:byte_300D0, al
  03004A  89 1d dd 00 03 00        mov     ds:dword_300DD, ebx
  030050  88 0d b5 00 03 00        mov     ds:byte_300B5, cl
  030056  88 0d ba 00 03 00        mov     ds:byte_300BA, cl
  03005C  88 15 a4 00 03 00        mov     ds:byte_300A4, dl
  030062  88 15 a0 00 03 00        mov     ds:byte_300A0, dl
  030068  c3                       retn
  030069  00 00 00 00 00 00 00     align 10h
RASTER_DrawBlockLine_:
  030070  55                       push    ebp; raster.asm
  030071  8b 35 c4 33 0d 00        mov     esi, _RASTER_ustep; D:\SOURCE\PREY\texture.c
  030077  8b 3d d0 33 0d 00        mov     edi, _RASTER_vstep; D:\SOURCE\PREY\texture.c
  03007D  a1 cc 33 0d 00           mov     eax, _RASTER_ufrac; D:\SOURCE\PREY\texture.c
  030082  8b 1d c8 33 0d 00        mov     ebx, _RASTER_vfrac; D:\SOURCE\PREY\texture.c
  030088  89 35 a7 00 03 00        mov     ds:dword_300A7, esi
  03008E  89 3d af 00 03 00        mov     ds:dword_300AF, edi
  030094  8b 2d d8 33 0d 00        mov     ebp, _RASTER_destptr; D:\SOURCE\PREY\texture.c
  03009A  89 c6                    mov     esi, eax
  03009C  89 df                    mov     edi, ebx
  03009E  c1                       db 0C1h
  03009F  eb                       db 0EBh
byte_300A0:
  0300A0  1f                       db 1Fh
  0300A1  90                       nop
  0300A2  c1                       db 0C1h
  0300A3  e8                       db 0E8h
byte_300A4:
  0300A4  1f                       db 1Fh
  0300A5  81                       db  81h
  0300A6  c6                       db 0C6h
dword_300A7:
  0300A7  78 56 34 12              dd 12345678h
  0300AB  89 da                    mov     edx, ebx
  0300AD  81                       db  81h
  0300AE  c7                       db 0C7h
dword_300AF:
  0300AF  78 56 34 12              dd 12345678h
  0300B3  c1                       db 0C1h
  0300B4  eb                       db 0EBh
byte_300B5:
  0300B5  1f                       db 1Fh
  0300B6  89 c1                    mov     ecx, eax
  0300B8  c1                       db 0C1h
  0300B9  e8                       db 0E8h
byte_300BA:
  0300BA  1f                       db 1Fh
  0300BB  81                       db  81h
  0300BC  e2                       db 0E2h
dword_300BD:
  0300BD  78 56 34 12              dd 12345678h
  0300C1  8b                       db  8Bh
  0300C2  1c 9d                    sbb     al, 9Dh
dword_300C4:
  0300C4  78 56 34 12              dd 12345678h
  0300C8  81                       db  81h
  0300C9  e1                       db 0E1h
dword_300CA:
  0300CA  78 56 34 12              dd 12345678h
  0300CE  c1                       db 0C1h
  0300CF  e2                       db 0E2h
byte_300D0:
  0300D0  1f                       db 1Fh
  0300D1  01 c3                    add     ebx, eax
  0300D3  83 c5 01                 add     ebp, 1
  0300D6  a1 7c 33 0d 00           mov     eax, _RASTER_colormap; D:\SOURCE\PREY\texture.c
  0300DB  02                       db    2
  0300DC  a3                       db 0A3h
dword_300DD:
  0300DD  78 56 34 12              dd 12345678h
  0300E1  8a                       db  8Ah
  0300E2  84 0a                    test    [edx], cl
dword_300E4:
  0300E4  78 56 34 12              dd 12345678h
  0300E8  ff 0d c0 33 0d 00        dec     _RASTER_count; D:\SOURCE\PREY\texture.c
  0300EE  90                       nop
  0300EF  8a 10                    mov     dl, [eax]
  0300F1  89 fb                    mov     ebx, edi
  0300F3  89 f0                    mov     eax, esi
  0300F5  90                       nop
  0300F6  88 55 00                 mov     [ebp+0], dl
  0300F9  75 a3                    jnz     short near ptr unk_3009E
  0300FB  5d                       pop     ebp
  0300FC  c3                       retn
  0300FD  00                       db    0
  0300FE  00                       db    0
  0300FF  00                       db    0
RASTER_DrawSurfaceLine_:
  030100  55                       push    ebp; raster.asm
  030101  a1 c4 33 0d 00           mov     eax, _RASTER_ustep; D:\SOURCE\PREY\texture.c
  030106  8b 1d d0 33 0d 00        mov     ebx, _RASTER_vstep; D:\SOURCE\PREY\texture.c
  03010C  8b 35 d4 33 0d 00        mov     esi, _RASTER_srcptr; D:\SOURCE\PREY\texture.c
  030112  a3 39 01 03 00           mov     ds:dword_30139, eax
  030117  8b 3d d8 33 0d 00        mov     edi, _RASTER_destptr; D:\SOURCE\PREY\texture.c
  03011D  89 1d 42 01 03 00        mov     ds:dword_30142, ebx
  030123  8b 0d cc 33 0d 00        mov     ecx, _RASTER_ufrac; D:\SOURCE\PREY\texture.c
  030129  8b 15 c8 33 0d 00        mov     edx, _RASTER_vfrac; D:\SOURCE\PREY\texture.c
  03012F  8b 2d c0 33 0d 00        mov     ebp, _RASTER_count; D:\SOURCE\PREY\texture.c
  030135  8a 06                    mov     al, [esi]
  030137  81                       db  81h
  030138  c1                       db 0C1h
dword_30139:
  030139  78 56 34 12              dd 12345678h
  03013D  19 db                    sbb     ebx, ebx
  03013F  90                       nop
  030140  81                       db  81h
  030141  c2                       db 0C2h
dword_30142:
  030142  78 56 34 12              dd 12345678h
  030146  88 07                    mov     [edi], al
  030148  19 c0                    sbb     eax, eax
  03014A  83 e3 04                 and     ebx, 4
  03014D  83 e0 08                 and     eax, 8
  030150  83 c7 01                 add     edi, 1
  030153  03 b4 18 78 56 34 12     add     esi, [eax+ebx+12345678h]
  03015A  4d                       dec     ebp
  03015B  75 d8                    jnz     short loc_30135
  03015D  5d                       pop     ebp
  03015E  c3                       retn
  03015F  00                       db    0
PRECISION_High_:
  030160  9b db e2                 fclex; precise.asm
  030163  9b d9 3d 28 27 04 00     fstcw   word_42728
  03016A  66 81 25 28 27 04 00 ff fc and     word_42728, 0FCFFh
  030173  66 81 0d 28 27 04 00 00 03 or      word_42728, 300h
  03017C  d9 2d 28 27 04 00        fldcw   word_42728
  030182  c3                       retn
PRECISION_Low_:
  030183  9b db e2                 fclex; precise.asm
  030186  9b d9 3d 28 27 04 00     fstcw   word_42728
  03018D  66 81 25 28 27 04 00 ff fc and     word_42728, 0FCFFh
  030196  d9 2d 28 27 04 00        fldcw   word_42728
  03019C  c3                       retn

; ==== joystick.asm 2328C-232EB
JoyStick_Vals_:
  02328C  66 9c                    pushfw
  02328E  55                       push    ebp
  02328F  fa                       cli
  023290  66 ba 01 02              mov     dx, 201h
  023294  ec                       in      al, dx; Game I/O port
  023295  ee                       out     dx, al; Game I/O port
  023296  8a 25 1c 30 04 00        mov     ah, _Joy_xb; joystick.asm
  02329C  8a 2d 1d 30 04 00        mov     ch, _Joy_yb; joystick.asm
  0232A2  66 31 f6                 xor     si, si
  0232A5  66 31 ff                 xor     di, di
  0232A8  30 ff                    xor     bh, bh
  0232AA  bd 88 13 00 00           mov     ebp, 1388h
loc_232AF:
  0232AF  ec                       in      al, dx; Game I/O port
  0232B0  4d                       dec     ebp
  0232B1  74 14                    jz      short loc_232C7
  0232B3  88 c3                    mov     bl, al
  0232B5  20 e3                    and     bl, ah
  0232B7  66 01 de                 add     si, bx
  0232BA  88 d9                    mov     cl, bl
  0232BC  88 c3                    mov     bl, al
  0232BE  20 eb                    and     bl, ch
  0232C0  66 01 df                 add     di, bx
  0232C3  00 d9                    add     cl, bl
  0232C5  75 e8                    jnz     short loc_232AF
loc_232C7:
  0232C7  8a 0d 1e 30 04 00        mov     cl, _Joy_xs; joystick.asm
  0232CD  66 d3 ee                 shr     si, cl
  0232D0  8a 0d 1f 30 04 00        mov     cl, _Joy_ys; joystick.asm
  0232D6  66 d3 ef                 shr     di, cl
  0232D9  66 89 35 20 30 04 00     mov     _Joy_x, si; joystick.asm
  0232E0  66 89 3d 22 30 04 00     mov     _Joy_y, di; joystick.asm
  0232E7  5d                       pop     ebp
  0232E8  66 9d                    popfw
  0232EA  c3                       retn
