
Align_:  ; 1F150
  01F150  a8 01                    test    al, 1
  01F152  74 01                    jz      short locret_1F155
  01F154  40                       inc     eax
  01F155  c3                       retn
  01F156  8b c0                    mov     eax, eax

LBMRLEDecompress_:  ; 1F158
  01F158  51                       push    ecx
  01F159  56                       push    esi
  01F15A  57                       push    edi
  01F15B  55                       push    ebp
  01F15C  83 ec 10                 sub     esp, 10h
  01F15F  89 c5                    mov     ebp, eax
  01F161  89 54 24 08              mov     [esp+20h+var_18], edx
  01F165  89 1c 24                 mov     [esp+20h+var_20], ebx
  01F168  31 d2                    xor     edx, edx
  01F16A  89 54 24 04              mov     [esp+20h+var_1C], edx
  01F16E  8a 55 00                 mov     dl, [ebp+0]
  01F171  88 54 24 0c              mov     [esp+20h+var_14], dl
  01F175  31 d2                    xor     edx, edx
  01F177  8a 54 24 0c              mov     dl, [esp+20h+var_14]
  01F17B  45                       inc     ebp
  01F17C  81 fa 80 00 00 00        cmp     edx, 80h
  01F182  7e 31                    jle     short loc_1F1B5
  01F184  80 f2 ff                 xor     dl, 0FFh
  01F187  80 c2 02                 add     dl, 2
  01F18A  31 c9                    xor     ecx, ecx
  01F18C  88 54 24 0c              mov     [esp+20h+var_14], dl
  01F190  8a 4c 24 0c              mov     cl, [esp+20h+var_14]
  01F194  8a 55 00                 mov     dl, [ebp+0]
  01F197  8b 44 24 08              mov     eax, [esp+20h+var_18]
  01F19B  8b 74 24 08              mov     esi, [esp+20h+var_18]
  01F19F  81 e2 ff 00 00 00        and     edx, 0FFh
  01F1A5  45                       inc     ebp
  01F1A6  89 cb                    mov     ebx, ecx
  01F1A8  01 ce                    add     esi, ecx
  01F1AA  e8 61 ca ff ff           call    memset_; set386
  01F1AF  89 74 24 08              mov     [esp+20h+var_18], esi
  01F1B3  eb 37                    jmp     short loc_1F1EC
  01F1B5  7d 2f                    jge     short loc_1F1E6
  01F1B7  fe c2                    inc     dl
  01F1B9  88 54 24 0c              mov     [esp+20h+var_14], dl
  01F1BD  31 d2                    xor     edx, edx
  01F1BF  8b 7c 24 08              mov     edi, [esp+20h+var_18]
  01F1C3  8a 54 24 0c              mov     dl, [esp+20h+var_14]
  01F1C7  89 ee                    mov     esi, ebp
  01F1C9  89 d1                    mov     ecx, edx
  01F1CB  57                       push    edi
  01F1CC  89 c8                    mov     eax, ecx
  01F1CE  c1 e9 02                 shr     ecx, 2
  01F1D1  f2 a5                    repne movsd
  01F1D3  8a c8                    mov     cl, al
  01F1D5  80 e1 03                 and     cl, 3
  01F1D8  f2 a4                    repne movsb
  01F1DA  5f                       pop     edi
  01F1DB  8d 1c 17                 lea     ebx, [edi+edx]
  01F1DE  01 d5                    add     ebp, edx
  01F1E0  89 5c 24 08              mov     [esp+20h+var_18], ebx
  01F1E4  eb 06                    jmp     short loc_1F1EC
  01F1E6  30 e4                    xor     ah, ah
  01F1E8  88 64 24 0c              mov     [esp+20h+var_14], ah
  01F1EC  31 d2                    xor     edx, edx
  01F1EE  8b 7c 24 04              mov     edi, [esp+20h+var_1C]
  01F1F2  8a 54 24 0c              mov     dl, [esp+20h+var_14]
  01F1F6  01 d7                    add     edi, edx
  01F1F8  8b 04 24                 mov     eax, [esp+20h+var_20]
  01F1FB  89 7c 24 04              mov     [esp+20h+var_1C], edi
  01F1FF  39 c7                    cmp     edi, eax
  01F201  0f 8c 67 ff ff ff        jl      loc_1F16E
  01F207  7e 0d                    jle     short loc_1F216
  01F209  68 cc 13 04 00           push    offset aLbmrledecompre; "LBMRLEDecompress: Decompression exceede"...
  01F20E  e8 21 ca ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F213  83 c4 04                 add     esp, 4
  01F216  89 e8                    mov     eax, ebp
  01F218  83 c4 10                 add     esp, 10h
  01F21B  5d                       pop     ebp
  01F21C  5f                       pop     edi
  01F21D  5e                       pop     esi
  01F21E  59                       pop     ecx
  01F21F  c3                       retn

MungeBitPlanes_:  ; 1F220
  01F220  51                       push    ecx
  01F221  56                       push    esi
  01F222  57                       push    edi
  01F223  55                       push    ebp
  01F224  83 ec 10                 sub     esp, 10h
  01F227  89 04 24                 mov     [esp+20h+var_20], eax
  01F22A  89 54 24 04              mov     [esp+20h+var_1C], edx
  01F22E  89 df                    mov     edi, ebx
  01F230  31 d2                    xor     edx, edx
  01F232  bd 08 00 00 00           mov     ebp, 8
  01F237  89 54 24 08              mov     [esp+20h+var_18], edx
  01F23B  89 54 24 0c              mov     [esp+20h+var_14], edx
  01F23F  85 c0                    test    eax, eax
  01F241  7e 52                    jle     short loc_1F295
  01F243  31 db                    xor     ebx, ebx
  01F245  31 c0                    xor     eax, eax
  01F247  85 ff                    test    edi, edi
  01F249  7e 1c                    jle     short loc_1F267
  01F24B  8b 54 24 08              mov     edx, [esp+20h+var_18]
  01F24F  88 c1                    mov     cl, al
  01F251  0f b6 b2 60 43 0e 00     movzx   esi, _bitplanes[edx]; P:\LIBMACT\lbmlib.c
  01F258  81 c2 80 00 00 00        add     edx, 80h
  01F25E  d3 e6                    shl     esi, cl
  01F260  40                       inc     eax
  01F261  09 f3                    or      ebx, esi
  01F263  39 f8                    cmp     eax, edi
  01F265  7c e8                    jl      short loc_1F24F
  01F267  8b 44 24 04              mov     eax, [esp+20h+var_1C]
  01F26B  88 18                    mov     [eax], bl
  01F26D  8d 58 01                 lea     ebx, [eax+1]
  01F270  89 5c 24 04              mov     [esp+20h+var_1C], ebx
  01F274  4d                       dec     ebp
  01F275  75 0e                    jnz     short loc_1F285
  01F277  8b 4c 24 08              mov     ecx, [esp+20h+var_18]
  01F27B  41                       inc     ecx
  01F27C  bd 08 00 00 00           mov     ebp, 8
  01F281  89 4c 24 08              mov     [esp+20h+var_18], ecx
  01F285  8b 74 24 0c              mov     esi, [esp+20h+var_14]
  01F289  46                       inc     esi
  01F28A  8b 14 24                 mov     edx, [esp+20h+var_20]
  01F28D  89 74 24 0c              mov     [esp+20h+var_14], esi
  01F291  39 d6                    cmp     esi, edx
  01F293  7c ae                    jl      short loc_1F243
  01F295  83 c4 10                 add     esp, 10h
  01F298  5d                       pop     ebp
  01F299  5f                       pop     edi
  01F29A  5e                       pop     esi
  01F29B  59                       pop     ecx
  01F29C  c3                       retn
  01F29D  8d 40 00                 lea     eax, [eax+0]

LoadLBM_:  ; 1F2A0
  01F2A0  56                       push    esi
  01F2A1  57                       push    edi
  01F2A2  55                       push    ebp
  01F2A3  83 ec 50                 sub     esp, 50h
  01F2A6  89 54 24 14              mov     [esp+5Ch+var_48], edx
  01F2AA  89 5c 24 34              mov     [esp+5Ch+var_28], ebx
  01F2AE  89 4c 24 38              mov     [esp+5Ch+var_24], ecx
  01F2B2  89 44 24 3c              mov     [esp+5Ch+var_20], eax
  01F2B6  31 d2                    xor     edx, edx
  01F2B8  8b 18                    mov     ebx, [eax]
  01F2BA  89 54 24 44              mov     [esp+5Ch+var_18], edx
  01F2BE  81 fb 46 4f 52 4d        cmp     ebx, 4D524F46h
  01F2C4  74 0d                    jz      short loc_1F2D3
  01F2C6  68 00 14 04 00           push    offset aLoadlbmNoFormI; "LoadLBM: No FORM ID at start of file!\n"
  01F2CB  e8 64 c9 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F2D0  83 c4 04                 add     esp, 4
  01F2D3  8b 4c 24 3c              mov     ecx, [esp+5Ch+var_20]
  01F2D7  83 c1 04                 add     ecx, 4
  01F2DA  8b 01                    mov     eax, [ecx]
  01F2DC  89 4c 24 3c              mov     [esp+5Ch+var_20], ecx
  01F2E0  8d 71 04                 lea     esi, [ecx+4]
  01F2E3  e8 ec ca ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F2E8  89 74 24 3c              mov     [esp+5Ch+var_20], esi
  01F2EC  a8 01                    test    al, 1
  01F2EE  74 01                    jz      short loc_1F2F1
  01F2F0  40                       inc     eax
  01F2F1  8b 54 24 3c              mov     edx, [esp+5Ch+var_20]
  01F2F5  01 c2                    add     edx, eax
  01F2F7  8b 44 24 3c              mov     eax, [esp+5Ch+var_20]
  01F2FB  8b 00                    mov     eax, [eax]
  01F2FD  89 54 24 40              mov     [esp+5Ch+var_1C], edx
  01F301  89 44 24 48              mov     [esp+5Ch+var_14], eax
  01F305  3d 49 4c 42 4d           cmp     eax, 4D424C49h
  01F30A  74 41                    jz      short loc_1F34D
  01F30C  3d 50 42 4d 20           cmp     eax, 204D4250h
  01F311  74 3a                    jz      short loc_1F34D
  01F313  c1 f8 18                 sar     eax, 18h
  01F316  25 ff 00 00 00           and     eax, 0FFh
  01F31B  50                       push    eax
  01F31C  8b 44 24 4c              mov     eax, [esp+60h+var_14]
  01F320  c1 f8 10                 sar     eax, 10h
  01F323  25 ff 00 00 00           and     eax, 0FFh
  01F328  50                       push    eax
  01F329  8b 44 24 50              mov     eax, [esp+64h+var_14]
  01F32D  c1 f8 08                 sar     eax, 8
  01F330  25 ff 00 00 00           and     eax, 0FFh
  01F335  50                       push    eax
  01F336  8b 44 24 54              mov     eax, [esp+68h+var_14]
  01F33A  25 ff 00 00 00           and     eax, 0FFh
  01F33F  50                       push    eax
  01F340  68 28 14 04 00           push    offset aUnrecognizedFo; "Unrecognized form type: %c%c%c%c\n"
  01F345  e8 ea c8 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F34A  83 c4 14                 add     esp, 14h
  01F34D  8b 44 24 3c              mov     eax, [esp+5Ch+var_20]
  01F351  83 c0 04                 add     eax, 4
  01F354  8b 54 24 40              mov     edx, [esp+5Ch+var_1C]
  01F358  89 44 24 3c              mov     [esp+5Ch+var_20], eax
  01F35C  39 d0                    cmp     eax, edx
  01F35E  0f 83 fd 02 00 00        jnb     loc_1F661
  01F364  8b 7c 24 3c              mov     edi, [esp+5Ch+var_20]
  01F368  8b 54 24 3c              mov     edx, [esp+5Ch+var_20]
  01F36C  8b 47 04                 mov     eax, [edi+4]
  01F36F  83 c7 04                 add     edi, 4
  01F372  8b 12                    mov     edx, [edx]
  01F374  e8 5b ca ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F379  89 7c 24 3c              mov     [esp+5Ch+var_20], edi
  01F37D  89 c1                    mov     ecx, eax
  01F37F  8d 6f 04                 lea     ebp, [edi+4]
  01F382  89 44 24 18              mov     [esp+5Ch+var_44], eax
  01F386  89 6c 24 3c              mov     [esp+5Ch+var_20], ebp
  01F38A  81 fa 43 4d 41 50        cmp     edx, 50414D43h
  01F390  72 17                    jb      short loc_1F3A9
  01F392  0f 86 e0 00 00 00        jbe     loc_1F478
  01F398  81 fa 42 4f 44 59        cmp     edx, 59444F42h
  01F39E  0f 84 ff 00 00 00        jz      loc_1F4A3
  01F3A4  e9 90 02 00 00           jmp     loc_1F639
  01F3A9  81 fa 42 4d 48 44        cmp     edx, 44484D42h
  01F3AF  0f 85 84 02 00 00        jnz     loc_1F639
  01F3B5  b9 14 00 00 00           mov     ecx, 14h
  01F3BA  89 e7                    mov     edi, esp
  01F3BC  89 ee                    mov     esi, ebp
  01F3BE  57                       push    edi
  01F3BF  89 c8                    mov     eax, ecx
  01F3C1  c1 e9 02                 shr     ecx, 2
  01F3C4  f2 a5                    repne movsd
  01F3C6  8a c8                    mov     cl, al
  01F3C8  80 e1 03                 and     cl, 3
  01F3CB  f2 a4                    repne movsb
  01F3CD  5f                       pop     edi
  01F3CE  8b 44 24 fe              mov     eax, [esp+5Ch+var_5E]
  01F3D2  c1 f8 10                 sar     eax, 10h
  01F3D5  e8 de c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F3DA  66 89 04 24              mov     word ptr [esp+5Ch+var_5E+2], ax
  01F3DE  8b 04 24                 mov     eax, [esp+5Ch+var_5E+2]
  01F3E1  c1 f8 10                 sar     eax, 10h
  01F3E4  e8 cf c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F3E9  66 89 44 24 02           mov     word ptr [esp+5Ch+var_5A], ax
  01F3EE  8b 44 24 02              mov     eax, [esp+5Ch+var_5A]
  01F3F2  c1 f8 10                 sar     eax, 10h
  01F3F5  e8 be c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F3FA  66 89 44 24 04           mov     word ptr [esp+5Ch+var_5A+2], ax
  01F3FF  8b 44 24 04              mov     eax, [esp+5Ch+var_5A+2]
  01F403  c1 f8 10                 sar     eax, 10h
  01F406  e8 ad c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F40B  66 89 44 24 06           mov     [esp+5Ch+var_56], ax
  01F410  8b 44 24 0e              mov     eax, [esp+5Ch+var_4E]
  01F414  c1 f8 10                 sar     eax, 10h
  01F417  e8 9c c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F41C  66 89 44 24 10           mov     word ptr [esp+5Ch+var_4E+2], ax
  01F421  8b 44 24 10              mov     eax, [esp+5Ch+var_4E+2]
  01F425  c1 f8 10                 sar     eax, 10h
  01F428  e8 8b c9 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F42D  66 89 44 24 12           mov     [esp+5Ch+var_4A], ax
  01F432  31 c0                    xor     eax, eax
  01F434  8b 54 24 38              mov     edx, [esp+5Ch+var_24]
  01F438  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F43C  89 02                    mov     [edx], eax
  01F43E  31 c0                    xor     eax, eax
  01F440  8b 54 24 60              mov     edx, [esp+5Ch+arg_0]
  01F444  66 8b 44 24 02           mov     ax, word ptr [esp+5Ch+var_5A]
  01F449  89 02                    mov     [edx], eax
  01F44B  31 c0                    xor     eax, eax
  01F44D  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F451  3d 40 01 00 00           cmp     eax, 140h
  01F456  7f 12                    jg      short loc_1F46A
  01F458  31 c0                    xor     eax, eax
  01F45A  66 8b 44 24 02           mov     ax, word ptr [esp+5Ch+var_5A]
  01F45F  3d c8 00 00 00           cmp     eax, 0C8h
  01F464  0f 8e cf 01 00 00        jle     loc_1F639
  01F46A  b8 01 00 00 00           mov     eax, 1
  01F46F  83 c4 50                 add     esp, 50h
  01F472  5d                       pop     ebp
  01F473  5f                       pop     edi
  01F474  5e                       pop     esi
  01F475  c2 04 00                 retn    4
  01F478  bb 00 03 00 00           mov     ebx, 300h
  01F47D  8b 44 24 34              mov     eax, [esp+5Ch+var_28]
  01F481  8b 7c 24 34              mov     edi, [esp+5Ch+var_28]
  01F485  31 d2                    xor     edx, edx
  01F487  89 ee                    mov     esi, ebp
  01F489  e8 82 c7 ff ff           call    memset_; set386
  01F48E  57                       push    edi
  01F48F  89 c8                    mov     eax, ecx
  01F491  c1 e9 02                 shr     ecx, 2
  01F494  f2 a5                    repne movsd
  01F496  8a c8                    mov     cl, al
  01F498  80 e1 03                 and     cl, 3
  01F49B  f2 a4                    repne movsb
  01F49D  5f                       pop     edi
  01F49E  e9 96 01 00 00           jmp     loc_1F639
  01F4A3  8b 44 24 14              mov     eax, [esp+5Ch+var_48]
  01F4A7  89 44 24 20              mov     [esp+5Ch+var_3C], eax
  01F4AB  81 7c 24 48 50 42 4d 20  cmp     [esp+5Ch+var_14], 204D4250h
  01F4B3  0f 85 81 00 00 00        jnz     loc_1F53A
  01F4B9  31 f6                    xor     esi, esi
  01F4BB  89 74 24 1c              mov     [esp+5Ch+var_40], esi
  01F4BF  eb 46                    jmp     short loc_1F507
  01F4C1  84 c0                    test    al, al
  01F4C3  75 29                    jnz     short loc_1F4EE
  01F4C5  8b 7c 24 20              mov     edi, [esp+5Ch+var_3C]
  01F4C9  31 c9                    xor     ecx, ecx
  01F4CB  89 ee                    mov     esi, ebp
  01F4CD  66 8b 0c 24              mov     cx, word ptr [esp+5Ch+var_5E+2]
  01F4D1  57                       push    edi
  01F4D2  89 c8                    mov     eax, ecx
  01F4D4  c1 e9 02                 shr     ecx, 2
  01F4D7  f2 a5                    repne movsd
  01F4D9  8a c8                    mov     cl, al
  01F4DB  80 e1 03                 and     cl, 3
  01F4DE  f2 a4                    repne movsb
  01F4E0  5f                       pop     edi
  01F4E1  31 c0                    xor     eax, eax
  01F4E3  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F4E7  a8 01                    test    al, 1
  01F4E9  74 01                    jz      short loc_1F4EC
  01F4EB  40                       inc     eax
  01F4EC  01 c5                    add     ebp, eax
  01F4EE  8b 54 24 1c              mov     edx, [esp+5Ch+var_40]
  01F4F2  31 c0                    xor     eax, eax
  01F4F4  8b 5c 24 20              mov     ebx, [esp+5Ch+var_3C]
  01F4F8  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F4FC  42                       inc     edx
  01F4FD  01 c3                    add     ebx, eax
  01F4FF  89 54 24 1c              mov     [esp+5Ch+var_40], edx
  01F503  89 5c 24 20              mov     [esp+5Ch+var_3C], ebx
  01F507  31 c0                    xor     eax, eax
  01F509  8b 7c 24 1c              mov     edi, [esp+5Ch+var_40]
  01F50D  66 8b 44 24 02           mov     ax, word ptr [esp+5Ch+var_5A]
  01F512  39 f8                    cmp     eax, edi
  01F514  0f 8e 1f 01 00 00        jle     loc_1F639
  01F51A  31 c0                    xor     eax, eax
  01F51C  8a 44 24 0a              mov     al, [esp+5Ch+var_52]
  01F520  83 f8 01                 cmp     eax, 1
  01F523  75 9c                    jnz     short loc_1F4C1
  01F525  8b 54 24 20              mov     edx, [esp+5Ch+var_3C]
  01F529  31 db                    xor     ebx, ebx
  01F52B  89 e8                    mov     eax, ebp
  01F52D  66 8b 1c 24              mov     bx, word ptr [esp+5Ch+var_5E+2]
  01F531  e8 22 fc ff ff           call    LBMRLEDecompress_; P:\LIBMACT\lbmlib.c
  01F536  89 c5                    mov     ebp, eax
  01F538  eb b4                    jmp     short loc_1F4EE
  01F53A  31 c0                    xor     eax, eax
  01F53C  8a 44 24 08              mov     al, [esp+5Ch+var_54]
  01F540  89 44 24 24              mov     [esp+5Ch+var_38], eax
  01F544  31 c0                    xor     eax, eax
  01F546  8a 44 24 09              mov     al, [esp+5Ch+var_53]
  01F54A  83 f8 01                 cmp     eax, 1
  01F54D  75 0e                    jnz     short loc_1F55D
  01F54F  8b 5c 24 24              mov     ebx, [esp+5Ch+var_38]
  01F553  01 c3                    add     ebx, eax
  01F555  89 44 24 44              mov     [esp+5Ch+var_18], eax
  01F559  89 5c 24 24              mov     [esp+5Ch+var_38], ebx
  01F55D  31 d2                    xor     edx, edx
  01F55F  66 8b 14 24              mov     dx, word ptr [esp+5Ch+var_5E+2]
  01F563  83 c2 0f                 add     edx, 0Fh
  01F566  89 d0                    mov     eax, edx
  01F568  c1 fa 1f                 sar     edx, 1Fh
  01F56B  c1 e2 04                 shl     edx, 4
  01F56E  1b c2                    sbb     eax, edx
  01F570  c1 f8 04                 sar     eax, 4
  01F573  31 c9                    xor     ecx, ecx
  01F575  01 c0                    add     eax, eax
  01F577  89 4c 24 4c              mov     [esp+5Ch+var_10], ecx
  01F57B  89 44 24 28              mov     [esp+5Ch+var_34], eax
  01F57F  e9 a2 00 00 00           jmp     loc_1F626
  01F584  31 f6                    xor     esi, esi
  01F586  8b 7c 24 24              mov     edi, [esp+5Ch+var_38]
  01F58A  89 74 24 2c              mov     [esp+5Ch+var_30], esi
  01F58E  85 ff                    test    edi, edi
  01F590  7e 66                    jle     short loc_1F5F8
  01F592  c7 44 24 30 60 43 0e 00  mov     [esp+5Ch+var_2C], offset _bitplanes; P:\LIBMACT\lbmlib.c
  01F59A  31 c0                    xor     eax, eax
  01F59C  8a 44 24 0a              mov     al, [esp+5Ch+var_52]
  01F5A0  83 f8 01                 cmp     eax, 1
  01F5A3  75 13                    jnz     short loc_1F5B8
  01F5A5  8b 5c 24 28              mov     ebx, [esp+5Ch+var_34]
  01F5A9  8b 54 24 30              mov     edx, [esp+5Ch+var_2C]
  01F5AD  89 e8                    mov     eax, ebp
  01F5AF  e8 a4 fb ff ff           call    LBMRLEDecompress_; P:\LIBMACT\lbmlib.c
  01F5B4  89 c5                    mov     ebp, eax
  01F5B6  eb 22                    jmp     short loc_1F5DA
  01F5B8  84 c0                    test    al, al
  01F5BA  75 1e                    jnz     short loc_1F5DA
  01F5BC  8b 4c 24 28              mov     ecx, [esp+5Ch+var_34]
  01F5C0  8b 7c 24 30              mov     edi, [esp+5Ch+var_2C]
  01F5C4  89 ee                    mov     esi, ebp
  01F5C6  57                       push    edi
  01F5C7  89 c8                    mov     eax, ecx
  01F5C9  c1 e9 02                 shr     ecx, 2
  01F5CC  f2 a5                    repne movsd
  01F5CE  8a c8                    mov     cl, al
  01F5D0  80 e1 03                 and     cl, 3
  01F5D3  f2 a4                    repne movsb
  01F5D5  5f                       pop     edi
  01F5D6  03 6c 24 28              add     ebp, [esp+5Ch+var_34]
  01F5DA  8b 44 24 30              mov     eax, [esp+5Ch+var_2C]
  01F5DE  8b 54 24 2c              mov     edx, [esp+5Ch+var_30]
  01F5E2  8b 5c 24 24              mov     ebx, [esp+5Ch+var_38]
  01F5E6  05 80 00 00 00           add     eax, 80h
  01F5EB  42                       inc     edx
  01F5EC  89 44 24 30              mov     [esp+5Ch+var_2C], eax
  01F5F0  89 54 24 2c              mov     [esp+5Ch+var_30], edx
  01F5F4  39 da                    cmp     edx, ebx
  01F5F6  7c a2                    jl      short loc_1F59A
  01F5F8  8b 54 24 20              mov     edx, [esp+5Ch+var_3C]
  01F5FC  31 db                    xor     ebx, ebx
  01F5FE  31 c0                    xor     eax, eax
  01F600  8a 5c 24 08              mov     bl, [esp+5Ch+var_54]
  01F604  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F608  8b 4c 24 4c              mov     ecx, [esp+5Ch+var_10]
  01F60C  e8 0f fc ff ff           call    MungeBitPlanes_; P:\LIBMACT\lbmlib.c
  01F611  31 c0                    xor     eax, eax
  01F613  8b 74 24 20              mov     esi, [esp+5Ch+var_3C]
  01F617  66 8b 04 24              mov     ax, word ptr [esp+5Ch+var_5E+2]
  01F61B  41                       inc     ecx
  01F61C  01 c6                    add     esi, eax
  01F61E  89 4c 24 4c              mov     [esp+5Ch+var_10], ecx
  01F622  89 74 24 20              mov     [esp+5Ch+var_3C], esi
  01F626  31 c0                    xor     eax, eax
  01F628  8b 4c 24 4c              mov     ecx, [esp+5Ch+var_10]
  01F62C  66 8b 44 24 02           mov     ax, word ptr [esp+5Ch+var_5A]
  01F631  39 c8                    cmp     eax, ecx
  01F633  0f 8f 4b ff ff ff        jg      loc_1F584
  01F639  f6 44 24 18 01           test    byte ptr [esp+5Ch+var_44], 1
  01F63E  74 07                    jz      short loc_1F647
  01F640  8b 44 24 18              mov     eax, [esp+5Ch+var_44]
  01F644  40                       inc     eax
  01F645  eb 04                    jmp     short loc_1F64B
  01F647  8b 44 24 18              mov     eax, [esp+5Ch+var_44]
  01F64B  8b 5c 24 3c              mov     ebx, [esp+5Ch+var_20]
  01F64F  01 c3                    add     ebx, eax
  01F651  8b 4c 24 40              mov     ecx, [esp+5Ch+var_1C]
  01F655  89 5c 24 3c              mov     [esp+5Ch+var_20], ebx
  01F659  39 cb                    cmp     ebx, ecx
  01F65B  0f 82 03 fd ff ff        jb      loc_1F364
  01F661  83 7c 24 44 00           cmp     [esp+5Ch+var_18], 0
  01F666  74 0e                    jz      short loc_1F676
  01F668  b8 02 00 00 00           mov     eax, 2
  01F66D  83 c4 50                 add     esp, 50h
  01F670  5d                       pop     ebp
  01F671  5f                       pop     edi
  01F672  5e                       pop     esi
  01F673  c2 04 00                 retn    4
  01F676  31 c0                    xor     eax, eax
  01F678  83 c4 50                 add     esp, 50h
  01F67B  5d                       pop     ebp
  01F67C  5f                       pop     edi
  01F67D  5e                       pop     esi
  01F67E  c2 04 00                 retn    4
  01F681  8d 40 00                 lea     eax, [eax+0]

SaveLBM_:  ; 1F684
  01F684  56                       push    esi
  01F685  57                       push    edi
  01F686  55                       push    ebp
  01F687  83 ec 2c                 sub     esp, 2Ch
  01F68A  89 44 24 14              mov     [esp+38h+var_24], eax
  01F68E  89 5c 24 18              mov     [esp+38h+var_20], ebx
  01F692  89 4c 24 20              mov     [esp+38h+var_18], ecx
  01F696  89 54 24 1c              mov     [esp+38h+var_1C], edx
  01F69A  8d 6a 01                 lea     ebp, [edx+1]
  01F69D  c6 02 46                 mov     byte ptr [edx], 46h ; 'F'
  01F6A0  c6 45 00 4f              mov     byte ptr [ebp+0], 4Fh ; 'O'
  01F6A4  45                       inc     ebp
  01F6A5  c6 45 00 52              mov     byte ptr [ebp+0], 52h ; 'R'
  01F6A9  45                       inc     ebp
  01F6AA  c6 45 00 4d              mov     byte ptr [ebp+0], 4Dh ; 'M'
  01F6AE  45                       inc     ebp
  01F6AF  89 6c 24 28              mov     [esp+38h+var_10], ebp
  01F6B3  83 c5 04                 add     ebp, 4
  01F6B6  c6 45 00 50              mov     byte ptr [ebp+0], 50h ; 'P'
  01F6BA  45                       inc     ebp
  01F6BB  c6 45 00 42              mov     byte ptr [ebp+0], 42h ; 'B'
  01F6BF  45                       inc     ebp
  01F6C0  c6 45 00 4d              mov     byte ptr [ebp+0], 4Dh ; 'M'
  01F6C4  45                       inc     ebp
  01F6C5  c6 45 00 20              mov     byte ptr [ebp+0], 20h ; ' '
  01F6C9  45                       inc     ebp
  01F6CA  c6 45 00 42              mov     byte ptr [ebp+0], 42h ; 'B'
  01F6CE  45                       inc     ebp
  01F6CF  c6 45 00 4d              mov     byte ptr [ebp+0], 4Dh ; 'M'
  01F6D3  45                       inc     ebp
  01F6D4  bb 14 00 00 00           mov     ebx, 14h
  01F6D9  c6 45 00 48              mov     byte ptr [ebp+0], 48h ; 'H'
  01F6DD  45                       inc     ebp
  01F6DE  89 e0                    mov     eax, esp
  01F6E0  31 d2                    xor     edx, edx
  01F6E2  c6 45 00 44              mov     byte ptr [ebp+0], 44h ; 'D'
  01F6E6  e8 25 c5 ff ff           call    memset_; set386
  01F6EB  8b 54 24 1e              mov     edx, [esp+38h+var_1C+2]
  01F6EF  8b 5c 24 3a              mov     ebx, [esp+3Ah]
  01F6F3  c1 fa 10                 sar     edx, 10h
  01F6F6  45                       inc     ebp
  01F6F7  89 d0                    mov     eax, edx
  01F6F9  c1 fb 10                 sar     ebx, 10h
  01F6FC  e8 b7 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F701  66 89 04 24              mov     [esp+38h+var_38], ax
  01F705  89 d8                    mov     eax, ebx
  01F707  89 6c 24 24              mov     [esp+38h+var_14], ebp
  01F70B  e8 a8 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F710  66 89 44 24 02           mov     [esp+38h+var_36], ax
  01F715  b8 08 00 00 00           mov     eax, 8
  01F71A  83 c5 04                 add     ebp, 4
  01F71D  e8 96 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F722  88 44 24 08              mov     [esp+38h+var_30], al
  01F726  b8 05 00 00 00           mov     eax, 5
  01F72B  b9 14 00 00 00           mov     ecx, 14h
  01F730  89 e6                    mov     esi, esp
  01F732  e8 81 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F737  88 44 24 0e              mov     [esp+38h+var_2A], al
  01F73B  b8 06 00 00 00           mov     eax, 6
  01F740  89 ef                    mov     edi, ebp
  01F742  e8 71 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F747  88 44 24 0f              mov     [esp+38h+var_29], al
  01F74B  89 d0                    mov     eax, edx
  01F74D  83 c5 14                 add     ebp, 14h
  01F750  e8 63 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F755  66 89 44 24 10           mov     [esp+38h+var_28], ax
  01F75A  89 ea                    mov     edx, ebp
  01F75C  89 d8                    mov     eax, ebx
  01F75E  8b 5c 24 24              mov     ebx, [esp+38h+var_14]
  01F762  e8 51 c6 ff ff           call    MotoShort_; P:\LIBMACT\util_lib.c
  01F767  29 da                    sub     edx, ebx
  01F769  66 89 44 24 12           mov     [esp+38h+var_26], ax
  01F76E  83 ea 04                 sub     edx, 4
  01F771  57                       push    edi
  01F772  89 c8                    mov     eax, ecx
  01F774  c1 e9 02                 shr     ecx, 2
  01F777  f2 a5                    repne movsd
  01F779  8a c8                    mov     cl, al
  01F77B  80 e1 03                 and     cl, 3
  01F77E  f2 a4                    repne movsb
  01F780  5f                       pop     edi
  01F781  89 d0                    mov     eax, edx
  01F783  e8 4c c6 ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F788  89 03                    mov     [ebx], eax
  01F78A  f6 c2 01                 test    dl, 1
  01F78D  74 05                    jz      short loc_1F794
  01F78F  c6 45 00 00              mov     byte ptr [ebp+0], 0
  01F793  45                       inc     ebp
  01F794  c6 45 00 43              mov     byte ptr [ebp+0], 43h ; 'C'
  01F798  45                       inc     ebp
  01F799  c6 45 00 4d              mov     byte ptr [ebp+0], 4Dh ; 'M'
  01F79D  45                       inc     ebp
  01F79E  c6 45 00 41              mov     byte ptr [ebp+0], 41h ; 'A'
  01F7A2  45                       inc     ebp
  01F7A3  c6 45 00 50              mov     byte ptr [ebp+0], 50h ; 'P'
  01F7A7  45                       inc     ebp
  01F7A8  89 eb                    mov     ebx, ebp
  01F7AA  83 c5 04                 add     ebp, 4
  01F7AD  89 ef                    mov     edi, ebp
  01F7AF  81 c5 00 03 00 00        add     ebp, 300h
  01F7B5  89 ea                    mov     edx, ebp
  01F7B7  b9 00 03 00 00           mov     ecx, 300h
  01F7BC  29 da                    sub     edx, ebx
  01F7BE  8b 74 24 18              mov     esi, [esp+38h+var_20]
  01F7C2  83 ea 04                 sub     edx, 4
  01F7C5  57                       push    edi
  01F7C6  89 c8                    mov     eax, ecx
  01F7C8  c1 e9 02                 shr     ecx, 2
  01F7CB  f2 a5                    repne movsd
  01F7CD  8a c8                    mov     cl, al
  01F7CF  80 e1 03                 and     cl, 3
  01F7D2  f2 a4                    repne movsb
  01F7D4  5f                       pop     edi
  01F7D5  89 d0                    mov     eax, edx
  01F7D7  e8 f8 c5 ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F7DC  89 03                    mov     [ebx], eax
  01F7DE  f6 c2 01                 test    dl, 1
  01F7E1  74 05                    jz      short loc_1F7E8
  01F7E3  c6 45 00 00              mov     byte ptr [ebp+0], 0
  01F7E7  45                       inc     ebp
  01F7E8  8b 54 24 20              mov     edx, [esp+38h+var_18]
  01F7EC  0f af 54 24 3c           imul    edx, [esp+38h+arg_0]
  01F7F1  c6 45 00 42              mov     byte ptr [ebp+0], 42h ; 'B'
  01F7F5  45                       inc     ebp
  01F7F6  c6 45 00 4f              mov     byte ptr [ebp+0], 4Fh ; 'O'
  01F7FA  45                       inc     ebp
  01F7FB  c6 45 00 44              mov     byte ptr [ebp+0], 44h ; 'D'
  01F7FF  45                       inc     ebp
  01F800  c6 45 00 59              mov     byte ptr [ebp+0], 59h ; 'Y'
  01F804  45                       inc     ebp
  01F805  89 eb                    mov     ebx, ebp
  01F807  83 c5 04                 add     ebp, 4
  01F80A  89 ef                    mov     edi, ebp
  01F80C  01 d5                    add     ebp, edx
  01F80E  89 d1                    mov     ecx, edx
  01F810  89 ea                    mov     edx, ebp
  01F812  29 da                    sub     edx, ebx
  01F814  8b 74 24 14              mov     esi, [esp+38h+var_24]
  01F818  83 ea 04                 sub     edx, 4
  01F81B  57                       push    edi
  01F81C  89 c8                    mov     eax, ecx
  01F81E  c1 e9 02                 shr     ecx, 2
  01F821  f2 a5                    repne movsd
  01F823  8a c8                    mov     cl, al
  01F825  80 e1 03                 and     cl, 3
  01F828  f2 a4                    repne movsb
  01F82A  5f                       pop     edi
  01F82B  89 d0                    mov     eax, edx
  01F82D  e8 a2 c5 ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F832  89 03                    mov     [ebx], eax
  01F834  f6 c2 01                 test    dl, 1
  01F837  74 05                    jz      short loc_1F83E
  01F839  c6 45 00 00              mov     byte ptr [ebp+0], 0
  01F83D  45                       inc     ebp
  01F83E  8b 74 24 28              mov     esi, [esp+38h+var_10]
  01F842  89 ea                    mov     edx, ebp
  01F844  29 f2                    sub     edx, esi
  01F846  83 ea 04                 sub     edx, 4
  01F849  89 d0                    mov     eax, edx
  01F84B  e8 84 c5 ff ff           call    MotoLong_; P:\LIBMACT\util_lib.c
  01F850  89 06                    mov     [esi], eax
  01F852  f6 c2 01                 test    dl, 1
  01F855  74 05                    jz      short loc_1F85C
  01F857  c6 45 00 00              mov     byte ptr [ebp+0], 0
  01F85B  45                       inc     ebp
  01F85C  8b 7c 24 1c              mov     edi, [esp+38h+var_1C]
  01F860  89 e8                    mov     eax, ebp
  01F862  29 f8                    sub     eax, edi
  01F864  83 c4 2c                 add     esp, 2Ch
  01F867  5d                       pop     ebp
  01F868  5f                       pop     edi
  01F869  5e                       pop     esi
  01F86A  c2 04 00                 retn    4
  01F86D  00 00 00                 align 10h
