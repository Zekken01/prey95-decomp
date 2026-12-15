
UpdateCRC_:  ; 22B20
  022B20  31 c2                    xor     edx, eax
  022B22  81 e2 ff 00 00 00        and     edx, 0FFh
  022B28  8b 14 55 92 2d 04 00     mov     edx, (___LargestSizeB4MiniHeapRover+2)[edx*2]; nmalloc
  022B2F  c1 f8 08                 sar     eax, 8
  022B32  c1 fa 10                 sar     edx, 10h
  022B35  31 d0                    xor     eax, edx
  022B37  c3                       retn

CalculateCRC_:  ; 22B38
  022B38  53                       push    ebx
  022B39  51                       push    ecx
  022B3A  56                       push    esi
  022B3B  89 c3                    mov     ebx, eax
  022B3D  89 d6                    mov     esi, edx
  022B3F  31 c0                    xor     eax, eax
  022B41  31 d2                    xor     edx, edx
  022B43  85 f6                    test    esi, esi
  022B45  76 25                    jbe     short loc_22B6C
  022B47  31 c9                    xor     ecx, ecx
  022B49  8a 0b                    mov     cl, [ebx]
  022B4B  31 c1                    xor     ecx, eax
  022B4D  81 e1 ff 00 00 00        and     ecx, 0FFh
  022B53  c1 f8 08                 sar     eax, 8
  022B56  66 8b 0c 4d 94 2d 04 00  mov     cx, _crc16tab[ecx*2]; P:\LIBMACT\crc.c
  022B5E  81 e1 ff ff 00 00        and     ecx, 0FFFFh
  022B64  43                       inc     ebx
  022B65  42                       inc     edx
  022B66  31 c8                    xor     eax, ecx
  022B68  39 f2                    cmp     edx, esi
  022B6A  72 db                    jb      short loc_22B47
  022B6C  5e                       pop     esi
  022B6D  59                       pop     ecx
  022B6E  5b                       pop     ebx
  022B6F  c3                       retn
