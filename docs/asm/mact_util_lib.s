
Error_:  ; 1BC34
  01BC34  53                       push    ebx
  01BC35  51                       push    ecx
  01BC36  52                       push    edx
  01BC37  83 ec 04                 sub     esp, 4
  01BC3A  83 3d 24 27 04 00 00     cmp     dword_42724, 0
  01BC41  75 3c                    jnz     short loc_1BC7F
  01BC43  bb 01 00 00 00           mov     ebx, 1
  01BC48  8d 54 24 18              lea     edx, [esp+10h+arg_4]
  01BC4C  89 1d 24 27 04 00        mov     dword_42724, ebx
  01BC52  e8 ed b5 ff ff           call    ShutDown_; D:\SOURCE\PREY\preymain.c
  01BC57  8b 44 24 14              mov     eax, [esp+10h+arg_0]
  01BC5B  89 14 24                 mov     [esp+10h+var_10], edx
  01BC5E  89 e2                    mov     edx, esp
  01BC60  31 c9                    xor     ecx, ecx
  01BC62  e8 22 63 00 00           call    vprintf_; vprintf
  01BC67  68 b0 09 04 00           push    offset asc_409B0; "\n"
  01BC6C  89 4c 24 04              mov     [esp+14h+var_10], ecx
  01BC70  e8 fa 12 00 00           call    printf_; printf
  01BC75  83 c4 04                 add     esp, 4
  01BC78  89 d8                    mov     eax, ebx; int
  01BC7A  e8 0b 47 00 00           call    exit_; exit
  01BC7F  83 c4 04                 add     esp, 4
  01BC82  5a                       pop     edx
  01BC83  59                       pop     ecx
  01BC84  5b                       pop     ebx
  01BC85  c3                       retn
  01BC86  8b c0                    mov     eax, eax

CheckParm_:  ; 1BC88
  01BC88  53                       push    ebx
  01BC89  51                       push    ecx
  01BC8A  52                       push    edx
  01BC8B  56                       push    esi
  01BC8C  57                       push    edi
  01BC8D  81 ec 84 00 00 00        sub     esp, 84h
  01BC93  89 c1                    mov     ecx, eax
  01BC95  a1 30 bc 01 00           mov     eax, ds:dword_1BC30
  01BC9A  b3 01                    mov     bl, 1
  01BC9C  89 84 24 80 00 00 00     mov     [esp+98h+var_18], eax
  01BCA3  eb 50                    jmp     short loc_1BCF5
  01BCA5  8d 14 85 00 00 00 00     lea     edx, ds:0[eax*4]
  01BCAC  a1 7c 2d 04 00           mov     eax, __argv; argcv386
  01BCB1  89 e7                    mov     edi, esp
  01BCB3  8b 34 02                 mov     esi, [edx+eax]
  01BCB6  57                       push    edi
  01BCB7  8a 06                    mov     al, [esi]
  01BCB9  88 07                    mov     [edi], al
  01BCBB  3c 00                    cmp     al, 0
  01BCBD  74 10                    jz      short loc_1BCCF
  01BCBF  8a 46 01                 mov     al, [esi+1]
  01BCC2  83 c6 02                 add     esi, 2
  01BCC5  88 47 01                 mov     [edi+1], al
  01BCC8  83 c7 02                 add     edi, 2
  01BCCB  3c 00                    cmp     al, 0
  01BCCD  75 e8                    jnz     short loc_1BCB7
  01BCCF  5f                       pop     edi
  01BCD0  8d 94 24 80 00 00 00     lea     edx, [esp+98h+var_18]
  01BCD7  89 e0                    mov     eax, esp
  01BCD9  e8 55 6b 00 00           call    strtok_; strtok
  01BCDE  85 c0                    test    eax, eax
  01BCE0  74 11                    jz      short loc_1BCF3
  01BCE2  89 c2                    mov     edx, eax
  01BCE4  89 c8                    mov     eax, ecx
  01BCE6  e8 1b 63 00 00           call    strcmpi_; stricmp
  01BCEB  85 c0                    test    eax, eax
  01BCED  75 04                    jnz     short loc_1BCF3
  01BCEF  88 d8                    mov     al, bl
  01BCF1  eb 12                    jmp     short loc_1BD05
  01BCF3  fe c3                    inc     bl
  01BCF5  31 c0                    xor     eax, eax
  01BCF7  8b 15 78 2d 04 00        mov     edx, __argc; argcv386
  01BCFD  88 d8                    mov     al, bl
  01BCFF  39 d0                    cmp     eax, edx
  01BD01  7c a2                    jl      short loc_1BCA5
  01BD03  30 d8                    xor     al, bl
  01BD05  81 c4 84 00 00 00        add     esp, 84h
  01BD0B  5f                       pop     edi
  01BD0C  5e                       pop     esi
  01BD0D  5a                       pop     edx
  01BD0E  59                       pop     ecx
  01BD0F  5b                       pop     ebx
  01BD10  c3                       retn
  01BD11  8d 40 00                 lea     eax, [eax+0]

ParseHex_:  ; 1BD14
  01BD14  53                       push    ebx
  01BD15  51                       push    ecx
  01BD16  52                       push    edx
  01BD17  89 c1                    mov     ecx, eax
  01BD19  89 c3                    mov     ebx, eax
  01BD1B  8a 20                    mov     ah, [eax]
  01BD1D  31 d2                    xor     edx, edx
  01BD1F  84 e4                    test    ah, ah
  01BD21  74 58                    jz      short loc_1BD7B
  01BD23  31 c0                    xor     eax, eax
  01BD25  8a 03                    mov     al, [ebx]
  01BD27  c1 e2 04                 shl     edx, 4
  01BD2A  83 f8 30                 cmp     eax, 30h ; '0'
  01BD2D  7c 0c                    jl      short loc_1BD3B
  01BD2F  83 f8 39                 cmp     eax, 39h ; '9'
  01BD32  7f 07                    jg      short loc_1BD3B
  01BD34  83 e8 30                 sub     eax, 30h ; '0'
  01BD37  01 c2                    add     edx, eax
  01BD39  eb 38                    jmp     short loc_1BD73
  01BD3B  31 c0                    xor     eax, eax
  01BD3D  8a 03                    mov     al, [ebx]
  01BD3F  83 f8 61                 cmp     eax, 61h ; 'a'
  01BD42  7c 0c                    jl      short loc_1BD50
  01BD44  83 f8 66                 cmp     eax, 66h ; 'f'
  01BD47  7f 07                    jg      short loc_1BD50
  01BD49  83 e8 57                 sub     eax, 57h ; 'W'
  01BD4C  01 c2                    add     edx, eax
  01BD4E  eb 23                    jmp     short loc_1BD73
  01BD50  31 c0                    xor     eax, eax
  01BD52  8a 03                    mov     al, [ebx]
  01BD54  83 f8 41                 cmp     eax, 41h ; 'A'
  01BD57  7c 0c                    jl      short loc_1BD65
  01BD59  83 f8 46                 cmp     eax, 46h ; 'F'
  01BD5C  7f 07                    jg      short loc_1BD65
  01BD5E  83 e8 37                 sub     eax, 37h ; '7'
  01BD61  01 c2                    add     edx, eax
  01BD63  eb 0e                    jmp     short loc_1BD73
  01BD65  51                       push    ecx
  01BD66  68 b4 09 04 00           push    offset aBadHexNumberS; "Bad hex number: %s"
  01BD6B  e8 c4 fe ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01BD70  83 c4 08                 add     esp, 8
  01BD73  8a 43 01                 mov     al, [ebx+1]
  01BD76  43                       inc     ebx
  01BD77  84 c0                    test    al, al
  01BD79  75 a8                    jnz     short loc_1BD23
  01BD7B  89 d0                    mov     eax, edx
  01BD7D  5a                       pop     edx
  01BD7E  59                       pop     ecx
  01BD7F  5b                       pop     ebx
  01BD80  c3                       retn
  01BD81  8d 40 00                 lea     eax, [eax+0]

ParseNum_:  ; 1BD84
  01BD84  52                       push    edx
  01BD85  31 d2                    xor     edx, edx
  01BD87  8a 10                    mov     dl, [eax]
  01BD89  83 fa 24                 cmp     edx, 24h ; '$'
  01BD8C  75 08                    jnz     short loc_1BD96
  01BD8E  40                       inc     eax
  01BD8F  e8 80 ff ff ff           call    ParseHex_; P:\LIBMACT\util_lib.c
  01BD94  5a                       pop     edx
  01BD95  c3                       retn
  01BD96  83 fa 30                 cmp     edx, 30h ; '0'
  01BD99  75 14                    jnz     short loc_1BDAF
  01BD9B  31 d2                    xor     edx, edx
  01BD9D  8a 50 01                 mov     dl, [eax+1]
  01BDA0  83 fa 78                 cmp     edx, 78h ; 'x'
  01BDA3  75 0a                    jnz     short loc_1BDAF
  01BDA5  83 c0 02                 add     eax, 2
  01BDA8  e8 67 ff ff ff           call    ParseHex_; P:\LIBMACT\util_lib.c
  01BDAD  5a                       pop     edx
  01BDAE  c3                       retn
  01BDAF  e8 14 6b 00 00           call    atol_; atol
  01BDB4  5a                       pop     edx
  01BDB5  c3                       retn
  01BDB6  8b c0                    mov     eax, eax

MotoShort_:  ; 1BDB8
  01BDB8  52                       push    edx
  01BDB9  88 c2                    mov     dl, al
  01BDBB  98                       cwde
  01BDBC  c1 f8 08                 sar     eax, 8
  01BDBF  25 ff 00 00 00           and     eax, 0FFh
  01BDC4  30 f6                    xor     dh, dh
  01BDC6  c1 e2 08                 shl     edx, 8
  01BDC9  30 e4                    xor     ah, ah
  01BDCB  01 d0                    add     eax, edx
  01BDCD  5a                       pop     edx
  01BDCE  8b c0                    mov     eax, eax

IntelShort_:  ; 1BDD0
  01BDD0  c3                       retn
  01BDD1  8d 40 00                 lea     eax, [eax+0]

MotoLong_:  ; 1BDD4
  01BDD4  53                       push    ebx
  01BDD5  52                       push    edx
  01BDD6  89 c2                    mov     edx, eax
  01BDD8  c1 fa 08                 sar     edx, 8
  01BDDB  88 c3                    mov     bl, al
  01BDDD  81 e2 ff 00 00 00        and     edx, 0FFh
  01BDE3  88 d7                    mov     bh, dl
  01BDE5  89 c2                    mov     edx, eax
  01BDE7  c1 fa 10                 sar     edx, 10h
  01BDEA  c1 f8 18                 sar     eax, 18h
  01BDED  81 e2 ff 00 00 00        and     edx, 0FFh
  01BDF3  25 ff 00 00 00           and     eax, 0FFh
  01BDF8  88 c6                    mov     dh, al
  01BDFA  31 c0                    xor     eax, eax
  01BDFC  88 d8                    mov     al, bl
  01BDFE  c1 e0 18                 shl     eax, 18h
  01BE01  88 fb                    mov     bl, bh
  01BE03  81 e3 ff 00 00 00        and     ebx, 0FFh
  01BE09  c1 e3 10                 shl     ebx, 10h
  01BE0C  01 c3                    add     ebx, eax
  01BE0E  31 c0                    xor     eax, eax
  01BE10  88 d0                    mov     al, dl
  01BE12  c1 e0 08                 shl     eax, 8
  01BE15  01 c3                    add     ebx, eax
  01BE17  31 c0                    xor     eax, eax
  01BE19  88 f0                    mov     al, dh
  01BE1B  01 d8                    add     eax, ebx
  01BE1D  5a                       pop     edx
  01BE1E  5b                       pop     ebx
  01BE1F  90                       nop

IntelLong_:  ; 1BE20
  01BE20  c3                       retn
  01BE21  8d 40 00                 lea     eax, [eax+0]

HeapSort_:  ; 1BE24
  01BE24  56                       push    esi
  01BE25  57                       push    edi
  01BE26  89 c6                    mov     esi, eax
  01BE28  89 df                    mov     edi, ebx
  01BE2A  0f af d3                 imul    edx, ebx
  01BE2D  8b 44 24 0c              mov     eax, [esp+8+arg_0]
  01BE31  a3 dc 44 0d 00           mov     _Switch, eax; P:\LIBMACT\util_lib.c
  01BE36  89 f0                    mov     eax, esi
  01BE38  29 d8                    sub     eax, ebx
  01BE3A  a3 d0 44 0d 00           mov     _Base, eax; P:\LIBMACT\util_lib.c
  01BE3F  89 15 e4 44 0d 00        mov     dword_D44E4, edx
  01BE45  89 d0                    mov     eax, edx
  01BE47  c1 fa 1f                 sar     edx, 1Fh
  01BE4A  f7 fb                    idiv    ebx
  01BE4C  89 c2                    mov     edx, eax
  01BE4E  c1 fa 1f                 sar     edx, 1Fh
  01BE51  2b c2                    sub     eax, edx
  01BE53  d1 f8                    sar     eax, 1
  01BE55  89 1d d8 44 0d 00        mov     _Width, ebx; P:\LIBMACT\util_lib.c
  01BE5B  89 c3                    mov     ebx, eax
  01BE5D  0f af df                 imul    ebx, edi
  01BE60  89 0d d4 44 0d 00        mov     _Comp, ecx; P:\LIBMACT\util_lib.c
  01BE66  39 fb                    cmp     ebx, edi
  01BE68  7c 24                    jl      short loc_1BE8E
  01BE6A  8b 15 e4 44 0d 00        mov     edx, dword_D44E4
  01BE70  89 d8                    mov     eax, ebx
  01BE72  89 1d e8 44 0d 00        mov     dword_D44E8, ebx
  01BE78  e8 73 00 00 00           call    newsift_down_; P:\LIBMACT\util_lib.c
  01BE7D  8b 1d e8 44 0d 00        mov     ebx, dword_D44E8
  01BE83  a1 d8 44 0d 00           mov     eax, _Width; P:\LIBMACT\util_lib.c
  01BE88  29 c3                    sub     ebx, eax
  01BE8A  39 c3                    cmp     ebx, eax
  01BE8C  7d dc                    jge     short loc_1BE6A
  01BE8E  a1 d8 44 0d 00           mov     eax, _Width; P:\LIBMACT\util_lib.c
  01BE93  01 c0                    add     eax, eax
  01BE95  8b 1d e4 44 0d 00        mov     ebx, dword_D44E4
  01BE9B  a3 e0 44 0d 00           mov     dword_D44E0, eax
  01BEA0  39 c3                    cmp     ebx, eax
  01BEA2  7c 3e                    jl      short loc_1BEE2
  01BEA4  8b 15 d0 44 0d 00        mov     edx, _Base; P:\LIBMACT\util_lib.c
  01BEAA  89 f0                    mov     eax, esi
  01BEAC  01 da                    add     edx, ebx
  01BEAE  89 1d e8 44 0d 00        mov     dword_D44E8, ebx
  01BEB4  ff 15 dc 44 0d 00        call    _Switch; P:\LIBMACT\util_lib.c
  01BEBA  8b 1d e8 44 0d 00        mov     ebx, dword_D44E8
  01BEC0  a1 d8 44 0d 00           mov     eax, _Width; P:\LIBMACT\util_lib.c
  01BEC5  29 c3                    sub     ebx, eax
  01BEC7  89 da                    mov     edx, ebx
  01BEC9  89 1d e8 44 0d 00        mov     dword_D44E8, ebx
  01BECF  e8 1c 00 00 00           call    newsift_down_; P:\LIBMACT\util_lib.c
  01BED4  8b 1d e8 44 0d 00        mov     ebx, dword_D44E8
  01BEDA  3b 1d e0 44 0d 00        cmp     ebx, dword_D44E0
  01BEE0  7d c2                    jge     short loc_1BEA4
  01BEE2  89 1d e8 44 0d 00        mov     dword_D44E8, ebx
  01BEE8  5f                       pop     edi
  01BEE9  5e                       pop     esi
  01BEEA  c2 04 00                 retn    4
  01BEED  8d 40 00                 lea     eax, [eax+0]

newsift_down_:  ; 1BEF0
  01BEF0  53                       push    ebx
  01BEF1  51                       push    ecx
  01BEF2  56                       push    esi
  01BEF3  89 c1                    mov     ecx, eax
  01BEF5  89 d6                    mov     esi, edx
  01BEF7  8d 1c 09                 lea     ebx, [ecx+ecx]
  01BEFA  39 f3                    cmp     ebx, esi
  01BEFC  7f 52                    jg      short loc_1BF50
  01BEFE  a1 d8 44 0d 00           mov     eax, _Width; P:\LIBMACT\util_lib.c
  01BF03  01 d8                    add     eax, ebx
  01BF05  39 f0                    cmp     eax, esi
  01BF07  7f 1f                    jg      short loc_1BF28
  01BF09  8b 15 d0 44 0d 00        mov     edx, _Base; P:\LIBMACT\util_lib.c
  01BF0F  a1 d8 44 0d 00           mov     eax, _Width; P:\LIBMACT\util_lib.c
  01BF14  01 da                    add     edx, ebx
  01BF16  01 d0                    add     eax, edx
  01BF18  ff 15 d4 44 0d 00        call    _Comp; P:\LIBMACT\util_lib.c
  01BF1E  85 c0                    test    eax, eax
  01BF20  7e 06                    jle     short loc_1BF28
  01BF22  03 1d d8 44 0d 00        add     ebx, _Width; P:\LIBMACT\util_lib.c
  01BF28  a1 d0 44 0d 00           mov     eax, _Base; P:\LIBMACT\util_lib.c
  01BF2D  8d 14 18                 lea     edx, [eax+ebx]
  01BF30  01 c8                    add     eax, ecx
  01BF32  ff 15 d4 44 0d 00        call    _Comp; P:\LIBMACT\util_lib.c
  01BF38  85 c0                    test    eax, eax
  01BF3A  7d 14                    jge     short loc_1BF50
  01BF3C  a1 d0 44 0d 00           mov     eax, _Base; P:\LIBMACT\util_lib.c
  01BF41  8d 14 18                 lea     edx, [eax+ebx]
  01BF44  01 c8                    add     eax, ecx
  01BF46  ff 15 dc 44 0d 00        call    _Switch; P:\LIBMACT\util_lib.c
  01BF4C  89 d9                    mov     ecx, ebx
  01BF4E  eb a7                    jmp     short loc_1BEF7
  01BF50  5e                       pop     esi
  01BF51  59                       pop     ecx
  01BF52  5b                       pop     ebx
  01BF53  c3                       retn

SafeMalloc_:  ; 1BF54
  01BF54  53                       push    ebx
  01BF55  52                       push    edx
  01BF56  89 c2                    mov     edx, eax
  01BF58  e8 c2 69 00 00           call    malloc_; nmalloc
  01BF5D  89 c3                    mov     ebx, eax
  01BF5F  85 c0                    test    eax, eax
  01BF61  75 0e                    jnz     short loc_1BF71
  01BF63  52                       push    edx
  01BF64  68 c8 09 04 00           push    (offset aSsafemallocFai+1); "SafeMalloc failure for %lu bytes"
  01BF69  e8 c6 fc ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01BF6E  83 c4 08                 add     esp, 8
  01BF71  89 d8                    mov     eax, ebx
  01BF73  5a                       pop     edx
  01BF74  5b                       pop     ebx
  01BF75  c3                       retn
  01BF76  8b c0                    mov     eax, eax

SafeRealloc_:  ; 1BF78
  01BF78  53                       push    ebx
  01BF79  51                       push    ecx
  01BF7A  89 c1                    mov     ecx, eax
  01BF7C  89 d3                    mov     ebx, edx
  01BF7E  8b 00                    mov     eax, [eax]
  01BF80  e8 7d 6a 00 00           call    realloc_; nrealloc
  01BF85  89 01                    mov     [ecx], eax
  01BF87  85 c0                    test    eax, eax
  01BF89  75 0e                    jnz     short loc_1BF99
  01BF8B  53                       push    ebx
  01BF8C  68 ec 09 04 00           push    (offset aSafereallocFai+3); "SafeRealloc failure for %ld bytes"
  01BF91  e8 9e fc ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01BF96  83 c4 08                 add     esp, 8
  01BF99  59                       pop     ecx
  01BF9A  5b                       pop     ebx
  01BF9B  c3                       retn

SafeFree_:  ; 1BF9C
  01BF9C  52                       push    edx
  01BF9D  89 c2                    mov     edx, eax
  01BF9F  85 c0                    test    eax, eax
  01BFA1  75 0d                    jnz     short loc_1BFB0
  01BFA3  68 10 0a 04 00           push    (offset aPesafefreeTrie+2); "SafeFree : Tried to free a freed pointe"...
  01BFA8  e8 87 fc ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01BFAD  83 c4 04                 add     esp, 4
  01BFB0  89 d0                    mov     eax, edx
  01BFB2  e8 6d 67 00 00           call    free_; nfree
  01BFB7  5a                       pop     edx
  01BFB8  c3                       retn
  01BFB9  00 00 00 00 00 00 00     align 10h
