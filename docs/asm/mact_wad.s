
WAD_ReadHeader_:  ; 1C290
  01C290  53                       push    ebx
  01C291  51                       push    ecx
  01C292  52                       push    edx
  01C293  56                       push    esi
  01C294  57                       push    edi
  01C295  55                       push    ebp
  01C296  83 ec 0c                 sub     esp, 0Ch
  01C299  89 c6                    mov     esi, eax
  01C29B  b8 0c 00 00 00           mov     eax, 0Ch
  01C2A0  e8 af fc ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01C2A5  31 d2                    xor     edx, edx
  01C2A7  89 c3                    mov     ebx, eax
  01C2A9  89 c5                    mov     ebp, eax
  01C2AB  89 f0                    mov     eax, esi
  01C2AD  89 f7                    mov     edi, esi
  01C2AF  e8 0c 14 00 00           call    SafeOpenRead_; P:\LIBMACT\file_lib.c
  01C2B4  89 03                    mov     [ebx], eax
  01C2B6  29 c9                    sub     ecx, ecx
  01C2B8  49                       dec     ecx
  01C2B9  31 c0                    xor     eax, eax
  01C2BB  f2 ae                    repne scasb
  01C2BD  f7 d1                    not     ecx
  01C2BF  49                       dec     ecx
  01C2C0  8d 04 0e                 lea     eax, [esi+ecx]
  01C2C3  ba e8 0a 04 00           mov     edx, offset aWad; "wad"
  01C2C8  83 e8 03                 sub     eax, 3
  01C2CB  e8 36 5d 00 00           call    strcmpi_; stricmp
  01C2D0  85 c0                    test    eax, eax
  01C2D2  74 48                    jz      short loc_1C31C
  01C2D4  b8 14 00 00 00           mov     eax, 14h
  01C2D9  e8 76 fc ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01C2DE  89 43 08                 mov     [ebx+8], eax
  01C2E1  c7 00 00 00 00 00        mov     dword ptr [eax], 0
  01C2E7  8b 03                    mov     eax, [ebx]
  01C2E9  e8 92 14 00 00           call    SafeFileLength_; P:\LIBMACT\file_lib.c
  01C2EE  e8 2d fb ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C2F3  8b 53 08                 mov     edx, [ebx+8]
  01C2F6  89 42 04                 mov     [edx+4], eax
  01C2F9  8b 43 08                 mov     eax, [ebx+8]
  01C2FC  c7 40 08 00 00 00 00     mov     dword ptr [eax+8], 0
  01C303  8b 53 08                 mov     edx, [ebx+8]
  01C306  89 f0                    mov     eax, esi
  01C308  83 c2 0c                 add     edx, 0Ch
  01C30B  c7 43 04 01 00 00 00     mov     dword ptr [ebx+4], 1
  01C312  e8 41 17 00 00           call    ExtractFileBase_; P:\LIBMACT\file_lib.c
  01C317  e9 87 00 00 00           jmp     loc_1C3A3
  01C31C  89 e2                    mov     edx, esp
  01C31E  8b 03                    mov     eax, [ebx]
  01C320  bb 0c 00 00 00           mov     ebx, 0Ch
  01C325  e8 5e 14 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01C32A  bb 04 00 00 00           mov     ebx, 4
  01C32F  ba ec 0a 04 00           mov     edx, offset aIwad; "IWAD"
  01C334  89 e0                    mov     eax, esp
  01C336  e8 88 67 00 00           call    strncmp_; strncmp
  01C33B  85 c0                    test    eax, eax
  01C33D  74 0e                    jz      short loc_1C34D
  01C33F  56                       push    esi
  01C340  68 f4 0a 04 00           push    offset aWadFileSDoesnT; "Wad file %s doesn't have IWAD id\n"
  01C345  e8 ea f8 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C34A  83 c4 08                 add     esp, 8
  01C34D  8b 44 24 04              mov     eax, [esp+24h+offset]
  01C351  e8 ca fa ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C356  89 44 24 04              mov     [esp+24h+offset], eax; offset
  01C35A  8b 44 24 08              mov     eax, [esp+24h+origin]
  01C35E  e8 bd fa ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C363  8b 54 24 04              mov     edx, [esp+24h+offset]
  01C367  8d 34 95 00 00 00 00     lea     esi, ds:0[edx*4]
  01C36E  01 d6                    add     esi, edx
  01C370  c1 e6 02                 shl     esi, 2
  01C373  89 44 24 08              mov     [esp+24h+origin], eax; origin
  01C377  89 f0                    mov     eax, esi
  01C379  e8 d6 fb ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01C37E  89 45 08                 mov     [ebp+8], eax
  01C381  8b 44 24 04              mov     eax, [esp+24h+offset]
  01C385  89 45 04                 mov     [ebp+4], eax
  01C388  31 db                    xor     ebx, ebx
  01C38A  8b 54 24 08              mov     edx, [esp+24h+origin]
  01C38E  8b 45 00                 mov     eax, [ebp+0]
  01C391  e8 1b 63 00 00           call    _lseek_; lseek
  01C396  89 f3                    mov     ebx, esi
  01C398  8b 55 08                 mov     edx, [ebp+8]
  01C39B  8b 45 00                 mov     eax, [ebp+0]
  01C39E  e8 e5 13 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01C3A3  89 e8                    mov     eax, ebp
  01C3A5  83 c4 0c                 add     esp, 0Ch
  01C3A8  5d                       pop     ebp
  01C3A9  5f                       pop     edi
  01C3AA  5e                       pop     esi
  01C3AB  5a                       pop     edx
  01C3AC  59                       pop     ecx
  01C3AD  5b                       pop     ebx
  01C3AE  c3                       retn
  01C3AF  90                       nop

WAD_AddFile_:  ; 1C3B0
  01C3B0  53                       push    ebx
  01C3B1  51                       push    ecx
  01C3B2  52                       push    edx
  01C3B3  56                       push    esi
  01C3B4  57                       push    edi
  01C3B5  55                       push    ebp
  01C3B6  89 c2                    mov     edx, eax
  01C3B8  e8 d3 fe ff ff           call    WAD_ReadHeader_; P:\LIBMACT\wad.c
  01C3BD  52                       push    edx
  01C3BE  68 18 0b 04 00           push    (offset aTcAddingS+2); "    Adding %s.\n"
  01C3C3  89 c3                    mov     ebx, eax
  01C3C5  89 c1                    mov     ecx, eax
  01C3C7  e8 a3 0b 00 00           call    printf_; printf
  01C3CC  8b 15 b0 3f 0e 00        mov     edx, _numlumps; P:\LIBMACT\wad.c
  01C3D2  03 53 04                 add     edx, [ebx+4]
  01C3D5  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C3DC  83 c4 08                 add     esp, 8
  01C3DF  01 c2                    add     edx, eax
  01C3E1  b8 ac 3f 0e 00           mov     eax, offset _lumpinfo; P:\LIBMACT\wad.c
  01C3E6  c1 e2 02                 shl     edx, 2
  01C3E9  e8 8a fb ff ff           call    SafeRealloc_; P:\LIBMACT\util_lib.c
  01C3EE  8b 15 b0 3f 0e 00        mov     edx, _numlumps; P:\LIBMACT\wad.c
  01C3F4  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C3FB  31 ff                    xor     edi, edi
  01C3FD  01 d0                    add     eax, edx
  01C3FF  8b 35 ac 3f 0e 00        mov     esi, _lumpinfo; P:\LIBMACT\wad.c
  01C405  c1 e0 02                 shl     eax, 2
  01C408  8b 6b 04                 mov     ebp, [ebx+4]
  01C40B  01 c6                    add     esi, eax
  01C40D  85 ed                    test    ebp, ebp
  01C40F  7e 57                    jle     short loc_1C468
  01C411  66 8b 01                 mov     ax, [ecx]
  01C414  66 89 46 08              mov     [esi+8], ax
  01C418  8b 41 08                 mov     eax, [ecx+8]
  01C41B  8b 00                    mov     eax, [eax]
  01C41D  e8 fe f9 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C422  89 46 0c                 mov     [esi+0Ch], eax
  01C425  8b 41 08                 mov     eax, [ecx+8]
  01C428  8b 40 04                 mov     eax, [eax+4]
  01C42B  e8 f0 f9 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C430  89 46 10                 mov     [esi+10h], eax
  01C433  8b 41 08                 mov     eax, [ecx+8]
  01C436  8b 40 08                 mov     eax, [eax+8]
  01C439  e8 e2 f9 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01C43E  66 89 46 0a              mov     [esi+0Ah], ax
  01C442  bb 08 00 00 00           mov     ebx, 8
  01C447  8b 51 08                 mov     edx, [ecx+8]
  01C44A  89 f0                    mov     eax, esi
  01C44C  83 c2 0c                 add     edx, 0Ch
  01C44F  47                       inc     edi
  01C450  e8 97 66 00 00           call    strncpy_; strncpy
  01C455  8b 41 08                 mov     eax, [ecx+8]
  01C458  83 c6 14                 add     esi, 14h
  01C45B  83 c0 14                 add     eax, 14h
  01C45E  8b 51 04                 mov     edx, [ecx+4]
  01C461  89 41 08                 mov     [ecx+8], eax
  01C464  39 d7                    cmp     edi, edx
  01C466  7c a9                    jl      short loc_1C411
  01C468  8b 1d b0 3f 0e 00        mov     ebx, _numlumps; P:\LIBMACT\wad.c
  01C46E  03 59 04                 add     ebx, [ecx+4]
  01C471  89 c8                    mov     eax, ecx
  01C473  89 1d b0 3f 0e 00        mov     _numlumps, ebx; P:\LIBMACT\wad.c
  01C479  e8 1e fb ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01C47E  5d                       pop     ebp
  01C47F  5f                       pop     edi
  01C480  5e                       pop     esi
  01C481  5a                       pop     edx
  01C482  59                       pop     ecx
  01C483  5b                       pop     ebx
  01C484  c3                       retn
  01C485  8d 40 00                 lea     eax, [eax+0]

WAD_GetWADCRC_:  ; 1C488
  01C488  52                       push    edx
  01C489  8b 15 b0 3f 0e 00        mov     edx, _numlumps; P:\LIBMACT\wad.c
  01C48F  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C496  01 c2                    add     edx, eax
  01C498  a1 ac 3f 0e 00           mov     eax, _lumpinfo; P:\LIBMACT\wad.c
  01C49D  c1 e2 02                 shl     edx, 2
  01C4A0  e8 93 66 00 00           call    CalculateCRC_; P:\LIBMACT\crc.c
  01C4A5  5a                       pop     edx
  01C4A6  c3                       retn
  01C4A7  90                       nop

WAD_InitMultipleFiles_:  ; 1C4A8
  01C4A8  53                       push    ebx
  01C4A9  51                       push    ecx
  01C4AA  52                       push    edx
  01C4AB  56                       push    esi
  01C4AC  55                       push    ebp
  01C4AD  89 c2                    mov     edx, eax
  01C4AF  31 db                    xor     ebx, ebx
  01C4B1  b8 e8 03 00 00           mov     eax, 3E8h
  01C4B6  89 1d b0 3f 0e 00        mov     _numlumps, ebx; P:\LIBMACT\wad.c
  01C4BC  e8 93 fa ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01C4C1  8b 0a                    mov     ecx, [edx]
  01C4C3  a3 ac 3f 0e 00           mov     _lumpinfo, eax; P:\LIBMACT\wad.c
  01C4C8  85 c9                    test    ecx, ecx
  01C4CA  74 11                    jz      short loc_1C4DD
  01C4CC  8b 02                    mov     eax, [edx]
  01C4CE  e8 dd fe ff ff           call    WAD_AddFile_; P:\LIBMACT\wad.c
  01C4D3  8b 72 04                 mov     esi, [edx+4]
  01C4D6  83 c2 04                 add     edx, 4
  01C4D9  85 f6                    test    esi, esi
  01C4DB  75 ef                    jnz     short loc_1C4CC
  01C4DD  83 3d b0 3f 0e 00 00     cmp     _numlumps, 0; P:\LIBMACT\wad.c
  01C4E4  75 0d                    jnz     short loc_1C4F3
  01C4E6  68 28 0b 04 00           push    offset aWadInitfilesNo; "WAD_InitFiles: no files found"
  01C4EB  e8 44 f7 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C4F0  83 c4 04                 add     esp, 4
  01C4F3  ba 04 00 00 00           mov     edx, 4
  01C4F8  a1 b0 3f 0e 00           mov     eax, _numlumps; P:\LIBMACT\wad.c
  01C4FD  e8 6e 66 00 00           call    calloc_; calloc
  01C502  a3 a0 3f 0e 00           mov     _lumpcache, eax; P:\LIBMACT\wad.c
  01C507  85 c0                    test    eax, eax
  01C509  75 16                    jnz     short loc_1C521
  01C50B  a1 b0 3f 0e 00           mov     eax, _numlumps; P:\LIBMACT\wad.c
  01C510  c1 e0 02                 shl     eax, 2
  01C513  50                       push    eax
  01C514  68 48 0b 04 00           push    (offset aAlwadInitfiles+2); "WAD_InitFiles: lumpcache malloc failed "...
  01C519  e8 16 f7 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C51E  83 c4 08                 add     esp, 8
  01C521  8b 2d b0 3f 0e 00        mov     ebp, _numlumps; P:\LIBMACT\wad.c
  01C527  55                       push    ebp
  01C528  68 7c 0b 04 00           push    (offset aOunwadWadManag+3); "Wad: Wad Manager Started NUMLUMPS=%ld\n"
  01C52D  e8 3d 0a 00 00           call    printf_; printf
  01C532  83 c4 08                 add     esp, 8
  01C535  5d                       pop     ebp
  01C536  5e                       pop     esi
  01C537  5a                       pop     edx
  01C538  59                       pop     ecx
  01C539  5b                       pop     ebx
  01C53A  c3                       retn
  01C53B  90                       nop

WAD_InitFile_:  ; 1C53C
  01C53C  52                       push    edx
  01C53D  83 ec 08                 sub     esp, 8
  01C540  89 04 24                 mov     [esp+0Ch+var_C], eax
  01C543  31 d2                    xor     edx, edx
  01C545  89 e0                    mov     eax, esp
  01C547  89 54 24 04              mov     [esp+0Ch+var_8], edx
  01C54B  e8 58 ff ff ff           call    WAD_InitMultipleFiles_; P:\LIBMACT\wad.c
  01C550  83 c4 08                 add     esp, 8
  01C553  5a                       pop     edx
  01C554  c3                       retn
  01C555  8d 40 00                 lea     eax, [eax+0]

WAD_NumLumps_:  ; 1C558
  01C558  a1 b0 3f 0e 00           mov     eax, _numlumps; P:\LIBMACT\wad.c
  01C55D  c3                       retn
  01C55E  8b c0                    mov     eax, eax

WAD_CheckNumForName_:  ; 1C560
  01C560  53                       push    ebx
  01C561  51                       push    ecx
  01C562  52                       push    edx
  01C563  56                       push    esi
  01C564  83 ec 0c                 sub     esp, 0Ch
  01C567  89 c1                    mov     ecx, eax
  01C569  bb 09 00 00 00           mov     ebx, 9
  01C56E  89 e0                    mov     eax, esp
  01C570  31 d2                    xor     edx, edx
  01C572  e8 99 f6 ff ff           call    memset_; set386
  01C577  bb 08 00 00 00           mov     ebx, 8
  01C57C  89 e0                    mov     eax, esp
  01C57E  89 ca                    mov     edx, ecx
  01C580  e8 67 65 00 00           call    strncpy_; strncpy
  01C585  8a 24 24                 mov     ah, byte ptr [esp+1Ch+var_1C]
  01C588  31 d2                    xor     edx, edx
  01C58A  84 e4                    test    ah, ah
  01C58C  74 1b                    jz      short loc_1C5A9
  01C58E  83 fa 09                 cmp     edx, 9
  01C591  7d 16                    jge     short loc_1C5A9
  01C593  31 c0                    xor     eax, eax
  01C595  8a 04 14                 mov     al, byte ptr [esp+edx+1Ch+var_1C]
  01C598  e8 eb 65 00 00           call    _toupper_; toupper
  01C59D  88 04 14                 mov     byte ptr [esp+edx+1Ch+var_1C], al
  01C5A0  8a 5c 14 01              mov     bl, byte ptr [esp+edx+1Ch+var_1C+1]
  01C5A4  42                       inc     edx
  01C5A5  84 db                    test    bl, bl
  01C5A7  75 e5                    jnz     short loc_1C58E
  01C5A9  8b 15 b0 3f 0e 00        mov     edx, _numlumps; P:\LIBMACT\wad.c
  01C5AF  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C5B6  8b 0c 24                 mov     ecx, [esp+1Ch+var_1C]
  01C5B9  01 d0                    add     eax, edx
  01C5BB  8b 35 ac 3f 0e 00        mov     esi, _lumpinfo; P:\LIBMACT\wad.c
  01C5C1  c1 e0 02                 shl     eax, 2
  01C5C4  8b 5c 24 04              mov     ebx, [esp+1Ch+var_18]
  01C5C8  01 f0                    add     eax, esi
  01C5CA  89 f2                    mov     edx, esi
  01C5CC  39 c6                    cmp     esi, eax
  01C5CE  73 24                    jnb     short loc_1C5F4
  01C5D0  3b 0a                    cmp     ecx, [edx]
  01C5D2  75 19                    jnz     short loc_1C5ED
  01C5D4  3b 5a 04                 cmp     ebx, [edx+4]
  01C5D7  75 14                    jnz     short loc_1C5ED
  01C5D9  2b 15 ac 3f 0e 00        sub     edx, _lumpinfo; P:\LIBMACT\wad.c
  01C5DF  bb 14 00 00 00           mov     ebx, 14h
  01C5E4  89 d0                    mov     eax, edx
  01C5E6  c1 fa 1f                 sar     edx, 1Fh
  01C5E9  f7 fb                    idiv    ebx
  01C5EB  eb 0c                    jmp     short loc_1C5F9
  01C5ED  83 c2 14                 add     edx, 14h
  01C5F0  39 c2                    cmp     edx, eax
  01C5F2  72 dc                    jb      short loc_1C5D0
  01C5F4  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  01C5F9  83 c4 0c                 add     esp, 0Ch
  01C5FC  5e                       pop     esi
  01C5FD  5a                       pop     edx
  01C5FE  59                       pop     ecx
  01C5FF  5b                       pop     ebx
  01C600  c3                       retn
  01C601  8d 40 00                 lea     eax, [eax+0]

WAD_GetNumForName_:  ; 1C604
  01C604  53                       push    ebx
  01C605  52                       push    edx
  01C606  89 c2                    mov     edx, eax
  01C608  e8 53 ff ff ff           call    WAD_CheckNumForName_; P:\LIBMACT\wad.c
  01C60D  89 c3                    mov     ebx, eax
  01C60F  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01C612  75 0e                    jnz     short loc_1C622
  01C614  52                       push    edx
  01C615  68 a4 0b 04 00           push    (offset aCwadGetnumforn+1); "WAD_GetNumForName: %s not found!"
  01C61A  e8 15 f6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C61F  83 c4 08                 add     esp, 8
  01C622  89 d8                    mov     eax, ebx
  01C624  5a                       pop     edx
  01C625  5b                       pop     ebx
  01C626  c3                       retn
  01C627  90                       nop

WAD_LumpLength_:  ; 1C628
  01C628  52                       push    edx
  01C629  89 c2                    mov     edx, eax
  01C62B  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C631  7c 0e                    jl      short loc_1C641
  01C633  50                       push    eax
  01C634  68 c8 0b 04 00           push    (offset aTwadLumplength+1); "WAD_LumpLength: %ld >= numlumps"
  01C639  e8 f6 f5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C63E  83 c4 08                 add     esp, 8
  01C641  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C648  01 c2                    add     edx, eax
  01C64A  a1 ac 3f 0e 00           mov     eax, _lumpinfo; P:\LIBMACT\wad.c
  01C64F  c1 e2 02                 shl     edx, 2
  01C652  8b 44 02 10              mov     eax, [edx+eax+10h]
  01C656  5a                       pop     edx
  01C657  c3                       retn

WAD_GetNameForNum_:  ; 1C658
  01C658  52                       push    edx
  01C659  89 c2                    mov     edx, eax
  01C65B  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C661  7c 0e                    jl      short loc_1C671
  01C663  50                       push    eax
  01C664  68 e8 0b 04 00           push    offset aWadGetnameforn; "WAD_GetNameForNum: %ld >= numlumps"
  01C669  e8 c6 f5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C66E  83 c4 08                 add     esp, 8
  01C671  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C678  01 d0                    add     eax, edx
  01C67A  8b 15 ac 3f 0e 00        mov     edx, _lumpinfo; P:\LIBMACT\wad.c
  01C680  c1 e0 02                 shl     eax, 2
  01C683  01 d0                    add     eax, edx
  01C685  5a                       pop     edx
  01C686  c3                       retn
  01C687  90                       nop

WAD_GetTypeForNum_:  ; 1C688
  01C688  52                       push    edx
  01C689  89 c2                    mov     edx, eax
  01C68B  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C691  7c 0e                    jl      short loc_1C6A1
  01C693  50                       push    eax
  01C694  68 0c 0c 04 00           push    (offset aPwadGettypefor+1); "WAD_GetTypeForNum: %ld >= numlumps"
  01C699  e8 96 f5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C69E  83 c4 08                 add     esp, 8
  01C6A1  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C6A8  01 c2                    add     edx, eax
  01C6AA  a1 ac 3f 0e 00           mov     eax, _lumpinfo; P:\LIBMACT\wad.c
  01C6AF  c1 e2 02                 shl     edx, 2
  01C6B2  8b 44 02 08              mov     eax, [edx+eax+8]
  01C6B6  c1 f8 10                 sar     eax, 10h
  01C6B9  5a                       pop     edx
  01C6BA  c3                       retn
  01C6BB  90                       nop

WAD_GetTypeForName_:  ; 1C6BC
  01C6BC  52                       push    edx
  01C6BD  e8 42 ff ff ff           call    WAD_GetNumForName_; P:\LIBMACT\wad.c
  01C6C2  89 c2                    mov     edx, eax
  01C6C4  c1 e0 02                 shl     eax, 2
  01C6C7  01 d0                    add     eax, edx
  01C6C9  8b 15 ac 3f 0e 00        mov     edx, _lumpinfo; P:\LIBMACT\wad.c
  01C6CF  8b 44 82 08              mov     eax, [edx+eax*4+8]
  01C6D3  c1 f8 10                 sar     eax, 10h
  01C6D6  5a                       pop     edx
  01C6D7  c3                       retn

WAD_GetLumpNumsOfType_:  ; 1C6D8
  01C6D8  53                       push    ebx
  01C6D9  51                       push    ecx
  01C6DA  56                       push    esi
  01C6DB  57                       push    edi
  01C6DC  55                       push    ebp
  01C6DD  83 ec 04                 sub     esp, 4
  01C6E0  89 c6                    mov     esi, eax
  01C6E2  89 d5                    mov     ebp, edx
  01C6E4  8b 1d b0 3f 0e 00        mov     ebx, _numlumps; P:\LIBMACT\wad.c
  01C6EA  89 c7                    mov     edi, eax
  01C6EC  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  01C6F3  01 d8                    add     eax, ebx
  01C6F5  8b 1d ac 3f 0e 00        mov     ebx, _lumpinfo; P:\LIBMACT\wad.c
  01C6FB  c1 e0 02                 shl     eax, 2
  01C6FE  8d 0c 03                 lea     ecx, [ebx+eax]
  01C701  31 d2                    xor     edx, edx
  01C703  89 d8                    mov     eax, ebx
  01C705  39 cb                    cmp     ebx, ecx
  01C707  73 12                    jnb     short loc_1C71B
  01C709  8b 58 08                 mov     ebx, [eax+8]
  01C70C  c1 fb 10                 sar     ebx, 10h
  01C70F  39 fb                    cmp     ebx, edi
  01C711  75 01                    jnz     short loc_1C714
  01C713  42                       inc     edx
  01C714  83 c0 14                 add     eax, 14h
  01C717  39 c8                    cmp     eax, ecx
  01C719  72 ee                    jb      short loc_1C709
  01C71B  89 14 24                 mov     [esp+18h+var_18], edx
  01C71E  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01C725  83 c0 04                 add     eax, 4
  01C728  e8 27 f8 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01C72D  8b 0d b0 3f 0e 00        mov     ecx, _numlumps; P:\LIBMACT\wad.c
  01C733  89 c2                    mov     edx, eax
  01C735  89 45 00                 mov     [ebp+0], eax
  01C738  8d 04 8d 00 00 00 00     lea     eax, ds:0[ecx*4]
  01C73F  01 c8                    add     eax, ecx
  01C741  8b 0d ac 3f 0e 00        mov     ecx, _lumpinfo; P:\LIBMACT\wad.c
  01C747  c1 e0 02                 shl     eax, 2
  01C74A  8d 3c 01                 lea     edi, [ecx+eax]
  01C74D  31 db                    xor     ebx, ebx
  01C74F  89 c8                    mov     eax, ecx
  01C751  39 f9                    cmp     ecx, edi
  01C753  73 18                    jnb     short loc_1C76D
  01C755  8b 48 08                 mov     ecx, [eax+8]
  01C758  c1 f9 10                 sar     ecx, 10h
  01C75B  39 f1                    cmp     ecx, esi
  01C75D  75 06                    jnz     short loc_1C765
  01C75F  83 c2 04                 add     edx, 4
  01C762  89 5a fc                 mov     [edx-4], ebx
  01C765  83 c0 14                 add     eax, 14h
  01C768  43                       inc     ebx
  01C769  39 f8                    cmp     eax, edi
  01C76B  72 e8                    jb      short loc_1C755
  01C76D  8b 04 24                 mov     eax, [esp+18h+var_18]
  01C770  c7 02 ff ff ff ff        mov     dword ptr [edx], 0FFFFFFFFh
  01C776  83 c4 04                 add     esp, 4
  01C779  5d                       pop     ebp
  01C77A  5f                       pop     edi
  01C77B  5e                       pop     esi
  01C77C  59                       pop     ecx
  01C77D  5b                       pop     ebx
  01C77E  c3                       retn
  01C77F  90                       nop

WAD_CountType_:  ; 1C780
  01C780  53                       push    ebx
  01C781  51                       push    ecx
  01C782  52                       push    edx
  01C783  56                       push    esi
  01C784  89 c6                    mov     esi, eax
  01C786  8b 1d b0 3f 0e 00        mov     ebx, _numlumps; P:\LIBMACT\wad.c
  01C78C  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  01C793  01 d8                    add     eax, ebx
  01C795  8b 1d ac 3f 0e 00        mov     ebx, _lumpinfo; P:\LIBMACT\wad.c
  01C79B  c1 e0 02                 shl     eax, 2
  01C79E  8d 0c 03                 lea     ecx, [ebx+eax]
  01C7A1  31 d2                    xor     edx, edx
  01C7A3  89 d8                    mov     eax, ebx
  01C7A5  39 cb                    cmp     ebx, ecx
  01C7A7  73 12                    jnb     short loc_1C7BB
  01C7A9  8b 58 08                 mov     ebx, [eax+8]
  01C7AC  c1 fb 10                 sar     ebx, 10h
  01C7AF  39 f3                    cmp     ebx, esi
  01C7B1  75 01                    jnz     short loc_1C7B4
  01C7B3  42                       inc     edx
  01C7B4  83 c0 14                 add     eax, 14h
  01C7B7  39 c8                    cmp     eax, ecx
  01C7B9  72 ee                    jb      short loc_1C7A9
  01C7BB  89 d0                    mov     eax, edx
  01C7BD  5e                       pop     esi
  01C7BE  5a                       pop     edx
  01C7BF  59                       pop     ecx
  01C7C0  5b                       pop     ebx
  01C7C1  c3                       retn
  01C7C2  8b c0                    mov     eax, eax

WAD_ReadLump_:  ; 1C7C4
  01C7C4  53                       push    ebx; origin
  01C7C5  51                       push    ecx; offset
  01C7C6  56                       push    esi; handle
  01C7C7  89 c1                    mov     ecx, eax
  01C7C9  89 d6                    mov     esi, edx
  01C7CB  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C7D1  7c 0e                    jl      short loc_1C7E1
  01C7D3  50                       push    eax
  01C7D4  68 30 0c 04 00           push    (offset aDwadReadlumpLd+1); "WAD_ReadLump: %ld >= numlumps"
  01C7D9  e8 56 f4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C7DE  83 c4 08                 add     esp, 8
  01C7E1  8d 04 8d 00 00 00 00     lea     eax, ds:0[ecx*4]
  01C7E8  01 c8                    add     eax, ecx
  01C7EA  8b 0d ac 3f 0e 00        mov     ecx, _lumpinfo; P:\LIBMACT\wad.c
  01C7F0  c1 e0 02                 shl     eax, 2
  01C7F3  01 c1                    add     ecx, eax
  01C7F5  31 db                    xor     ebx, ebx
  01C7F7  8b 41 06                 mov     eax, [ecx+6]
  01C7FA  8b 51 0c                 mov     edx, [ecx+0Ch]
  01C7FD  c1 f8 10                 sar     eax, 10h
  01C800  e8 ac 5e 00 00           call    _lseek_; lseek
  01C805  89 f2                    mov     edx, esi
  01C807  8b 41 06                 mov     eax, [ecx+6]
  01C80A  8b 59 10                 mov     ebx, [ecx+10h]
  01C80D  c1 f8 10                 sar     eax, 10h
  01C810  e8 73 0f 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01C815  5e                       pop     esi
  01C816  59                       pop     ecx
  01C817  5b                       pop     ebx
  01C818  c3                       retn
  01C819  8d 40 00                 lea     eax, [eax+0]

WAD_WriteLump_:  ; 1C81C
  01C81C  53                       push    ebx; origin
  01C81D  51                       push    ecx; offset
  01C81E  56                       push    esi; handle
  01C81F  89 c1                    mov     ecx, eax
  01C821  89 d6                    mov     esi, edx
  01C823  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C829  7c 0e                    jl      short loc_1C839
  01C82B  50                       push    eax
  01C82C  68 50 0c 04 00           push    (offset aMpwadWritelump+2); "WAD_WriteLump: %ld >= numlumps"
  01C831  e8 fe f3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C836  83 c4 08                 add     esp, 8
  01C839  8d 04 8d 00 00 00 00     lea     eax, ds:0[ecx*4]
  01C840  01 c8                    add     eax, ecx
  01C842  8b 0d ac 3f 0e 00        mov     ecx, _lumpinfo; P:\LIBMACT\wad.c
  01C848  c1 e0 02                 shl     eax, 2
  01C84B  01 c1                    add     ecx, eax
  01C84D  31 db                    xor     ebx, ebx
  01C84F  8b 41 06                 mov     eax, [ecx+6]
  01C852  8b 51 0c                 mov     edx, [ecx+0Ch]
  01C855  c1 f8 10                 sar     eax, 10h
  01C858  e8 54 5e 00 00           call    _lseek_; lseek
  01C85D  89 f2                    mov     edx, esi
  01C85F  8b 41 06                 mov     eax, [ecx+6]
  01C862  8b 59 10                 mov     ebx, [ecx+10h]
  01C865  c1 f8 10                 sar     eax, 10h
  01C868  e8 8b 0f 00 00           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01C86D  5e                       pop     esi
  01C86E  59                       pop     ecx
  01C86F  5b                       pop     ebx
  01C870  c3                       retn
  01C871  89 d8                    mov     eax, ebx
  01C873  e8 d4 40 00 00           call    Z_ChangeTag_; P:\LIBMACT\zone.c
  01C878  a1 a0 3f 0e 00           mov     eax, _lumpcache; P:\LIBMACT\wad.c
  01C87D  8b 04 b0                 mov     eax, [eax+esi*4]
  01C880  83 c4 04                 add     esp, 4
  01C883  5d                       pop     ebp
  01C884  5f                       pop     edi
  01C885  5e                       pop     esi
  01C886  59                       pop     ecx
  01C887  c3                       retn

WAD_CacheLumpName_:  ; 1C888
  01C888  e8 77 fd ff ff           call    WAD_GetNumForName_; P:\LIBMACT\wad.c
  01C88D  8d 40 00                 lea     eax, [eax+0]

WAD_CacheLumpNum_:  ; 1C890
  01C890  51                       push    ecx
  01C891  56                       push    esi
  01C892  57                       push    edi
  01C893  55                       push    ebp
  01C894  83 ec 04                 sub     esp, 4
  01C897  89 c6                    mov     esi, eax
  01C899  89 d5                    mov     ebp, edx
  01C89B  89 da                    mov     edx, ebx
  01C89D  3b 05 b0 3f 0e 00        cmp     eax, _numlumps; P:\LIBMACT\wad.c
  01C8A3  7c 0e                    jl      short loc_1C8B3
  01C8A5  50                       push    eax
  01C8A6  68 70 0c 04 00           push    (offset aOwadCachelumpn+1); "WAD_CacheLumpNum: %ld >= numlumps"
  01C8AB  e8 84 f3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C8B0  83 c4 08                 add     esp, 8
  01C8B3  89 f0                    mov     eax, esi
  01C8B5  e8 6e fd ff ff           call    WAD_LumpLength_; P:\LIBMACT\wad.c
  01C8BA  89 c7                    mov     edi, eax
  01C8BC  8d 04 b5 00 00 00 00     lea     eax, ds:0[esi*4]
  01C8C3  89 04 24                 mov     [esp+14h+var_14], eax
  01C8C6  8b 0c 24                 mov     ecx, [esp+14h+var_14]
  01C8C9  a1 a0 3f 0e 00           mov     eax, _lumpcache; P:\LIBMACT\wad.c
  01C8CE  01 c8                    add     eax, ecx
  01C8D0  8b 18                    mov     ebx, [eax]
  01C8D2  85 db                    test    ebx, ebx
  01C8D4  75 9b                    jnz     short loc_1C871
  01C8D6  89 c1                    mov     ecx, eax
  01C8D8  89 eb                    mov     ebx, ebp
  01C8DA  89 f8                    mov     eax, edi
  01C8DC  e8 17 3e 00 00           call    Z_Malloc_; P:\LIBMACT\zone.c
  01C8E1  8b 0c 24                 mov     ecx, [esp+14h+var_14]
  01C8E4  a1 a0 3f 0e 00           mov     eax, _lumpcache; P:\LIBMACT\wad.c
  01C8E9  01 c8                    add     eax, ecx
  01C8EB  8b 10                    mov     edx, [eax]
  01C8ED  89 f0                    mov     eax, esi
  01C8EF  e8 d0 fe ff ff           call    WAD_ReadLump_; P:\LIBMACT\wad.c
  01C8F4  a1 a0 3f 0e 00           mov     eax, _lumpcache; P:\LIBMACT\wad.c
  01C8F9  8b 04 b0                 mov     eax, [eax+esi*4]
  01C8FC  83 c4 04                 add     esp, 4
  01C8FF  5d                       pop     ebp
  01C900  5f                       pop     edi
  01C901  5e                       pop     esi
  01C902  59                       pop     ecx
  01C903  c3                       retn

WAD_CacheLumpDec_:  ; 1C904
  01C904  56                       push    esi
  01C905  57                       push    edi
  01C906  55                       push    ebp
  01C907  83 ec 14                 sub     esp, 14h
  01C90A  89 d5                    mov     ebp, edx
  01C90C  89 da                    mov     edx, ebx
  01C90E  89 cb                    mov     ebx, ecx
  01C910  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01C914  89 c6                    mov     esi, eax
  01C916  57                       push    edi
  01C917  8a 06                    mov     al, [esi]
  01C919  88 07                    mov     [edi], al
  01C91B  3c 00                    cmp     al, 0
  01C91D  74 10                    jz      short loc_1C92F
  01C91F  8a 46 01                 mov     al, [esi+1]
  01C922  83 c6 02                 add     esi, 2
  01C925  88 47 01                 mov     [edi+1], al
  01C928  83 c7 02                 add     edi, 2
  01C92B  3c 00                    cmp     al, 0
  01C92D  75 e8                    jnz     short loc_1C917
  01C92F  5f                       pop     edi
  01C930  55                       push    ebp
  01C931  68 94 0c 04 00           push    (offset aNLd+2); "%ld"
  01C936  8d 44 24 08              lea     eax, [esp+28h+var_20]
  01C93A  50                       push    eax
  01C93B  e8 db 27 00 00           call    sprintf_; sprintf
  01C940  83 c4 0c                 add     esp, 0Ch
  01C943  89 e7                    mov     edi, esp
  01C945  29 c9                    sub     ecx, ecx
  01C947  49                       dec     ecx
  01C948  31 c0                    xor     eax, eax
  01C94A  f2 ae                    repne scasb
  01C94C  f7 d1                    not     ecx
  01C94E  49                       dec     ecx
  01C94F  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01C953  89 ce                    mov     esi, ecx
  01C955  29 c9                    sub     ecx, ecx
  01C957  49                       dec     ecx
  01C958  31 c0                    xor     eax, eax
  01C95A  f2 ae                    repne scasb
  01C95C  f7 d1                    not     ecx
  01C95E  49                       dec     ecx
  01C95F  01 f1                    add     ecx, esi
  01C961  83 f9 08                 cmp     ecx, 8
  01C964  76 19                    jbe     short loc_1C97F
  01C966  6a 08                    push    8
  01C968  8d 44 24 04              lea     eax, [esp+24h+var_20]
  01C96C  50                       push    eax
  01C96D  8d 44 24 14              lea     eax, [esp+28h+var_14]
  01C971  50                       push    eax
  01C972  68 98 0c 04 00           push    offset aWadCachelumpde; "WAD_CacheLumpDec : Combined length of '"...
  01C977  e8 b8 f2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01C97C  83 c4 10                 add     esp, 10h
  01C97F  89 e6                    mov     esi, esp
  01C981  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01C985  57                       push    edi
  01C986  2b c9                    sub     ecx, ecx
  01C988  49                       dec     ecx
  01C989  b0 00                    mov     al, 0
  01C98B  f2 ae                    repne scasb
  01C98D  4f                       dec     edi
  01C98E  8a 06                    mov     al, [esi]
  01C990  88 07                    mov     [edi], al
  01C992  3c 00                    cmp     al, 0
  01C994  74 10                    jz      short loc_1C9A6
  01C996  8a 46 01                 mov     al, [esi+1]
  01C999  83 c6 02                 add     esi, 2
  01C99C  88 47 01                 mov     [edi+1], al
  01C99F  83 c7 02                 add     edi, 2
  01C9A2  3c 00                    cmp     al, 0
  01C9A4  75 e8                    jnz     short loc_1C98E
  01C9A6  5f                       pop     edi
  01C9A7  8d 44 24 0c              lea     eax, [esp+20h+var_14]
  01C9AB  e8 54 fc ff ff           call    WAD_GetNumForName_; P:\LIBMACT\wad.c
  01C9B0  e8 db fe ff ff           call    WAD_CacheLumpNum_
  01C9B5  83 c4 14                 add     esp, 14h
  01C9B8  5d                       pop     ebp
  01C9B9  5f                       pop     edi
  01C9BA  5e                       pop     esi
  01C9BB  c3                       retn

WAD_CacheLumpHex_:  ; 1C9BC
  01C9BC  56                       push    esi
  01C9BD  57                       push    edi
  01C9BE  55                       push    ebp
  01C9BF  83 ec 14                 sub     esp, 14h
  01C9C2  89 d5                    mov     ebp, edx
  01C9C4  89 da                    mov     edx, ebx
  01C9C6  89 cb                    mov     ebx, ecx
  01C9C8  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01C9CC  89 c6                    mov     esi, eax
  01C9CE  57                       push    edi
  01C9CF  8a 06                    mov     al, [esi]
  01C9D1  88 07                    mov     [edi], al
  01C9D3  3c 00                    cmp     al, 0
  01C9D5  74 10                    jz      short loc_1C9E7
  01C9D7  8a 46 01                 mov     al, [esi+1]
  01C9DA  83 c6 02                 add     esi, 2
  01C9DD  88 47 01                 mov     [edi+1], al
  01C9E0  83 c7 02                 add     edi, 2
  01C9E3  3c 00                    cmp     al, 0
  01C9E5  75 e8                    jnz     short loc_1C9CF
  01C9E7  5f                       pop     edi
  01C9E8  55                       push    ebp
  01C9E9  68 d4 0c 04 00           push    (offset aLx+1); "%lx"
  01C9EE  8d 44 24 08              lea     eax, [esp+28h+var_20]
  01C9F2  50                       push    eax
  01C9F3  e8 23 27 00 00           call    sprintf_; sprintf
  01C9F8  83 c4 0c                 add     esp, 0Ch
  01C9FB  89 e7                    mov     edi, esp
  01C9FD  29 c9                    sub     ecx, ecx
  01C9FF  49                       dec     ecx
  01CA00  31 c0                    xor     eax, eax
  01CA02  f2 ae                    repne scasb
  01CA04  f7 d1                    not     ecx
  01CA06  49                       dec     ecx
  01CA07  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01CA0B  89 ce                    mov     esi, ecx
  01CA0D  29 c9                    sub     ecx, ecx
  01CA0F  49                       dec     ecx
  01CA10  31 c0                    xor     eax, eax
  01CA12  f2 ae                    repne scasb
  01CA14  f7 d1                    not     ecx
  01CA16  49                       dec     ecx
  01CA17  01 f1                    add     ecx, esi
  01CA19  83 f9 08                 cmp     ecx, 8
  01CA1C  76 19                    jbe     short loc_1CA37
  01CA1E  6a 08                    push    8
  01CA20  8d 44 24 04              lea     eax, [esp+24h+var_20]
  01CA24  50                       push    eax
  01CA25  8d 44 24 14              lea     eax, [esp+28h+var_14]
  01CA29  50                       push    eax
  01CA2A  68 d8 0c 04 00           push    offset aWadCachelumphe; "WAD_CacheLumpHex : Combined length of '"...
  01CA2F  e8 00 f2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01CA34  83 c4 10                 add     esp, 10h
  01CA37  89 e6                    mov     esi, esp
  01CA39  8d 7c 24 0c              lea     edi, [esp+20h+var_14]
  01CA3D  57                       push    edi
  01CA3E  2b c9                    sub     ecx, ecx
  01CA40  49                       dec     ecx
  01CA41  b0 00                    mov     al, 0
  01CA43  f2 ae                    repne scasb
  01CA45  4f                       dec     edi
  01CA46  8a 06                    mov     al, [esi]
  01CA48  88 07                    mov     [edi], al
  01CA4A  3c 00                    cmp     al, 0
  01CA4C  74 10                    jz      short loc_1CA5E
  01CA4E  8a 46 01                 mov     al, [esi+1]
  01CA51  83 c6 02                 add     esi, 2
  01CA54  88 47 01                 mov     [edi+1], al
  01CA57  83 c7 02                 add     edi, 2
  01CA5A  3c 00                    cmp     al, 0
  01CA5C  75 e8                    jnz     short loc_1CA46
  01CA5E  5f                       pop     edi
  01CA5F  8d 44 24 0c              lea     eax, [esp+20h+var_14]
  01CA63  e8 9c fb ff ff           call    WAD_GetNumForName_; P:\LIBMACT\wad.c
  01CA68  e8 23 fe ff ff           call    WAD_CacheLumpNum_
  01CA6D  83 c4 14                 add     esp, 14h
  01CA70  5d                       pop     ebp
  01CA71  5f                       pop     edi
  01CA72  5e                       pop     esi
  01CA73  c3                       retn

WAD_LumptypeToString_:  ; 1CA74
  01CA74  8b 04 85 30 27 04 00     mov     eax, _lumptypenames[eax*4]; P:\LIBMACT\wad.c
  01CA7B  c3                       retn

WAD_ShootWAD_:  ; 1CA7C
  01CA7C  53                       push    ebx
  01CA7D  51                       push    ecx
  01CA7E  56                       push    esi
  01CA7F  57                       push    edi
  01CA80  55                       push    ebp
  01CA81  81 ec 1c 04 00 00        sub     esp, 41Ch
  01CA87  89 94 24 18 04 00 00     mov     [esp+430h+var_18], edx
  01CA8E  89 e7                    mov     edi, esp
  01CA90  89 c6                    mov     esi, eax
  01CA92  8d 94 24 04 04 00 00     lea     edx, [esp+430h+var_2C]
  01CA99  57                       push    edi
  01CA9A  8a 06                    mov     al, [esi]
  01CA9C  88 07                    mov     [edi], al
  01CA9E  3c 00                    cmp     al, 0
  01CAA0  74 10                    jz      short loc_1CAB2
  01CAA2  8a 46 01                 mov     al, [esi+1]
  01CAA5  83 c6 02                 add     esi, 2
  01CAA8  88 47 01                 mov     [edi+1], al
  01CAAB  83 c7 02                 add     edi, 2
  01CAAE  3c 00                    cmp     al, 0
  01CAB0  75 e8                    jnz     short loc_1CA9A
  01CAB2  5f                       pop     edi
  01CAB3  be e8 0a 04 00           mov     esi, offset aWad; "wad"
  01CAB8  66 a1 14 0d 04 00        mov     ax, word_40D14
  01CABE  8d bc 24 04 04 00 00     lea     edi, [esp+430h+var_2C]
  01CAC5  66 89 84 24 04 04 00 00  mov     word ptr [esp+430h+var_2C], ax
  01CACD  57                       push    edi
  01CACE  2b c9                    sub     ecx, ecx
  01CAD0  49                       dec     ecx
  01CAD1  b0 00                    mov     al, 0
  01CAD3  f2 ae                    repne scasb
  01CAD5  4f                       dec     edi
  01CAD6  8a 06                    mov     al, [esi]
  01CAD8  88 07                    mov     [edi], al
  01CADA  3c 00                    cmp     al, 0
  01CADC  74 10                    jz      short loc_1CAEE
  01CADE  8a 46 01                 mov     al, [esi+1]
  01CAE1  83 c6 02                 add     esi, 2
  01CAE4  88 47 01                 mov     [edi+1], al
  01CAE7  83 c7 02                 add     edi, 2
  01CAEA  3c 00                    cmp     al, 0
  01CAEC  75 e8                    jnz     short loc_1CAD6
  01CAEE  5f                       pop     edi
  01CAEF  89 e0                    mov     eax, esp
  01CAF1  e8 8a 0e 00 00           call    DefaultExtension_; P:\LIBMACT\file_lib.c
  01CAF6  b8 00 00 04 00           mov     eax, offset __nullarea; cstrt386
  01CAFB  e8 54 f4 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01CB00  89 c7                    mov     edi, eax
  01CB02  89 e0                    mov     eax, esp
  01CB04  31 ed                    xor     ebp, ebp
  01CB06  e8 85 f7 ff ff           call    WAD_ReadHeader_; P:\LIBMACT\wad.c
  01CB0B  8b 50 04                 mov     edx, [eax+4]
  01CB0E  89 c6                    mov     esi, eax
  01CB10  85 d2                    test    edx, edx
  01CB12  7e 49                    jle     short loc_1CB5D
  01CB14  8b 56 08                 mov     edx, [esi+8]
  01CB17  8b 06                    mov     eax, [esi]
  01CB19  31 db                    xor     ebx, ebx
  01CB1B  8b 12                    mov     edx, [edx]
  01CB1D  e8 8f 5b 00 00           call    _lseek_; lseek
  01CB22  8b 5e 08                 mov     ebx, [esi+8]
  01CB25  89 fa                    mov     edx, edi
  01CB27  8b 06                    mov     eax, [esi]
  01CB29  8b 5b 04                 mov     ebx, [ebx+4]
  01CB2C  e8 57 0c 00 00           call    SafeRead_; P:\LIBMACT\file_lib.c
  01CB31  8b 9c 24 18 04 00 00     mov     ebx, [esp+430h+var_18]
  01CB38  8b 46 08                 mov     eax, [esi+8]
  01CB3B  53                       push    ebx
  01CB3C  8b 48 08                 mov     ecx, [eax+8]
  01CB3F  8d 58 0c                 lea     ebx, [eax+0Ch]
  01CB42  8b 50 04                 mov     edx, [eax+4]
  01CB45  89 f8                    mov     eax, edi
  01CB47  e8 6c 02 00 00           call    WAD_WriteWadLump_; P:\LIBMACT\wad.c
  01CB4C  8b 4e 08                 mov     ecx, [esi+8]
  01CB4F  45                       inc     ebp
  01CB50  83 c1 14                 add     ecx, 14h
  01CB53  8b 46 04                 mov     eax, [esi+4]
  01CB56  89 4e 08                 mov     [esi+8], ecx
  01CB59  39 c5                    cmp     ebp, eax
  01CB5B  7c b7                    jl      short loc_1CB14
  01CB5D  89 f0                    mov     eax, esi
  01CB5F  e8 38 f4 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01CB64  89 f8                    mov     eax, edi
  01CB66  e8 31 f4 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01CB6B  81 c4 1c 04 00 00        add     esp, 41Ch
  01CB71  5d                       pop     ebp
  01CB72  5f                       pop     edi
  01CB73  5e                       pop     esi
  01CB74  59                       pop     ecx
  01CB75  5b                       pop     ebx
  01CB76  c3                       retn
  01CB77  90                       nop

WAD_OpenWadFile_:  ; 1CB78
  01CB78  53                       push    ebx
  01CB79  51                       push    ecx
  01CB7A  56                       push    esi
  01CB7B  57                       push    edi
  01CB7C  55                       push    ebp
  01CB7D  81 ec 18 04 00 00        sub     esp, 418h
  01CB83  89 c6                    mov     esi, eax
  01CB85  89 d5                    mov     ebp, edx
  01CB87  83 3d 2c 27 04 00 00     cmp     _wadfileopened, 0; P:\LIBMACT\wad.c
  01CB8E  74 0d                    jz      short loc_1CB9D
  01CB90  68 18 0d 04 00           push    (offset aMpopenwadfileW+2); "OpenWadFile: Wad file already open\n"
  01CB95  e8 9a f0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01CB9A  83 c4 04                 add     esp, 4
  01CB9D  bb 01 00 00 00           mov     ebx, 1
  01CBA2  b8 00 40 01 00           mov     eax, 14000h
  01CBA7  89 e7                    mov     edi, esp
  01CBA9  8d 94 24 04 04 00 00     lea     edx, [esp+42Ch+var_28]
  01CBB0  89 1d 2c 27 04 00        mov     _wadfileopened, ebx; P:\LIBMACT\wad.c
  01CBB6  e8 64 5d 00 00           call    malloc_; nmalloc
  01CBBB  a3 a4 3f 0e 00           mov     _table_p, eax; P:\LIBMACT\wad.c
  01CBC0  a3 a8 3f 0e 00           mov     _table, eax; P:\LIBMACT\wad.c
  01CBC5  57                       push    edi
  01CBC6  8a 06                    mov     al, [esi]
  01CBC8  88 07                    mov     [edi], al
  01CBCA  3c 00                    cmp     al, 0
  01CBCC  74 10                    jz      short loc_1CBDE
  01CBCE  8a 46 01                 mov     al, [esi+1]
  01CBD1  83 c6 02                 add     esi, 2
  01CBD4  88 47 01                 mov     [edi+1], al
  01CBD7  83 c7 02                 add     edi, 2
  01CBDA  3c 00                    cmp     al, 0
  01CBDC  75 e8                    jnz     short loc_1CBC6
  01CBDE  5f                       pop     edi
  01CBDF  31 db                    xor     ebx, ebx
  01CBE1  be e8 0a 04 00           mov     esi, offset aWad; "wad"
  01CBE6  66 a1 14 0d 04 00        mov     ax, word_40D14
  01CBEC  8d bc 24 04 04 00 00     lea     edi, [esp+42Ch+var_28]
  01CBF3  66 89 84 24 04 04 00 00  mov     word ptr [esp+42Ch+var_28], ax
  01CBFB  57                       push    edi
  01CBFC  2b c9                    sub     ecx, ecx
  01CBFE  49                       dec     ecx
  01CBFF  b0 00                    mov     al, 0
  01CC01  f2 ae                    repne scasb
  01CC03  4f                       dec     edi
  01CC04  8a 06                    mov     al, [esi]
  01CC06  88 07                    mov     [edi], al
  01CC08  3c 00                    cmp     al, 0
  01CC0A  74 10                    jz      short loc_1CC1C
  01CC0C  8a 46 01                 mov     al, [esi+1]
  01CC0F  83 c6 02                 add     esi, 2
  01CC12  88 47 01                 mov     [edi+1], al
  01CC15  83 c7 02                 add     edi, 2
  01CC18  3c 00                    cmp     al, 0
  01CC1A  75 e8                    jnz     short loc_1CC04
  01CC1C  5f                       pop     edi
  01CC1D  89 e0                    mov     eax, esp
  01CC1F  89 e6                    mov     esi, esp
  01CC21  e8 5a 0d 00 00           call    DefaultExtension_; P:\LIBMACT\file_lib.c
  01CC26  89 e0                    mov     eax, esp
  01CC28  31 d2                    xor     edx, edx
  01CC2A  bf 20 3f 0e 00           mov     edi, offset _wadfilename; P:\LIBMACT\wad.c
  01CC2F  e8 4c 0a 00 00           call    SafeOpenWrite_; P:\LIBMACT\file_lib.c
  01CC34  ba 0c 00 00 00           mov     edx, 0Ch
  01CC39  a3 b4 3f 0e 00           mov     _wadhandle, eax; P:\LIBMACT\wad.c
  01CC3E  57                       push    edi
  01CC3F  8a 06                    mov     al, [esi]
  01CC41  88 07                    mov     [edi], al
  01CC43  3c 00                    cmp     al, 0
  01CC45  74 10                    jz      short loc_1CC57
  01CC47  8a 46 01                 mov     al, [esi+1]
  01CC4A  83 c6 02                 add     esi, 2
  01CC4D  88 47 01                 mov     [edi+1], al
  01CC50  83 c7 02                 add     edi, 2
  01CC53  3c 00                    cmp     al, 0
  01CC55  75 e8                    jnz     short loc_1CC3F
  01CC57  5f                       pop     edi
  01CC58  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CC5D  e8 4f 5a 00 00           call    _lseek_; lseek
  01CC62  85 ed                    test    ebp, ebp
  01CC64  0f 85 8c 00 00 00        jnz     loc_1CCF6
  01CC6A  68 3c 0d 04 00           push    offset asc_40D3C; "\n"
  01CC6F  e8 fb 02 00 00           call    printf_; printf
  01CC74  83 c4 04                 add     esp, 4
  01CC77  89 e0                    mov     eax, esp
  01CC79  50                       push    eax
  01CC7A  68 40 0d 04 00           push    (offset aLdwadFileS+2); "WAD file    : %s\n"
  01CC7F  e8 eb 02 00 00           call    printf_; printf
  01CC84  83 c4 08                 add     esp, 8
  01CC87  68 3c 0d 04 00           push    offset asc_40D3C; "\n"
  01CC8C  e8 de 02 00 00           call    printf_; printf
  01CC91  83 c4 04                 add     esp, 4
  01CC94  68 54 0d 04 00           push    offset aLumpName; "lump name"
  01CC99  31 d2                    xor     edx, edx
  01CC9B  e8 cf 02 00 00           call    printf_; printf
  01CCA0  83 c4 04                 add     esp, 4
  01CCA3  6a 20                    push    20h ; ' '
  01CCA5  68 60 0d 04 00           push    (offset aMpC+2); "%c"
  01CCAA  42                       inc     edx
  01CCAB  e8 bf 02 00 00           call    printf_; printf
  01CCB0  83 c4 08                 add     esp, 8
  01CCB3  83 fa 04                 cmp     edx, 4
  01CCB6  7c eb                    jl      short loc_1CCA3
  01CCB8  68 64 0d 04 00           push    (offset aSizeLumptype+1); " size   lumptype\n"
  01CCBD  e8 ad 02 00 00           call    printf_; printf
  01CCC2  83 c4 04                 add     esp, 4
  01CCC5  68 78 0d 04 00           push    (offset aOf+2); "---- "
  01CCCA  31 d2                    xor     edx, edx
  01CCCC  e8 9e 02 00 00           call    printf_; printf
  01CCD1  83 c4 04                 add     esp, 4
  01CCD4  6a 2d                    push    2Dh ; '-'
  01CCD6  68 60 0d 04 00           push    (offset aMpC+2); "%c"
  01CCDB  42                       inc     edx
  01CCDC  e8 8e 02 00 00           call    printf_; printf
  01CCE1  83 c4 08                 add     esp, 8
  01CCE4  83 fa 08                 cmp     edx, 8
  01CCE7  7c eb                    jl      short loc_1CCD4
  01CCE9  68 80 0d 04 00           push    (offset aAn+2); " ------ --------\n"
  01CCEE  e8 7c 02 00 00           call    printf_; printf
  01CCF3  83 c4 04                 add     esp, 4
  01CCF6  81 c4 18 04 00 00        add     esp, 418h
  01CCFC  5d                       pop     ebp
  01CCFD  5f                       pop     edi
  01CCFE  5e                       pop     esi
  01CCFF  59                       pop     ecx
  01CD00  5b                       pop     ebx
  01CD01  c3                       retn
  01CD02  8b c0                    mov     eax, eax

WAD_WriteWadTable_:  ; 1CD04
  01CD04  53                       push    ebx
  01CD05  51                       push    ecx
  01CD06  52                       push    edx
  01CD07  56                       push    esi
  01CD08  83 ec 0c                 sub     esp, 0Ch
  01CD0B  bb 01 00 00 00           mov     ebx, 1
  01CD10  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CD15  31 d2                    xor     edx, edx
  01CD17  e8 95 59 00 00           call    _lseek_; lseek
  01CD1C  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CD22  8b 1d a8 3f 0e 00        mov     ebx, _table; P:\LIBMACT\wad.c
  01CD28  be 14 00 00 00           mov     esi, 14h
  01CD2D  29 da                    sub     edx, ebx
  01CD2F  89 c1                    mov     ecx, eax
  01CD31  89 d0                    mov     eax, edx
  01CD33  c1 fa 1f                 sar     edx, 1Fh
  01CD36  f7 fe                    idiv    esi
  01CD38  8d 1c 85 00 00 00 00     lea     ebx, ds:0[eax*4]
  01CD3F  8b 15 a8 3f 0e 00        mov     edx, _table; P:\LIBMACT\wad.c
  01CD45  01 c3                    add     ebx, eax
  01CD47  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CD4C  c1 e3 02                 shl     ebx, 2
  01CD4F  e8 a4 0a 00 00           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01CD54  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CD59  31 db                    xor     ebx, ebx
  01CD5B  31 d2                    xor     edx, edx
  01CD5D  e8 4f 59 00 00           call    _lseek_; lseek
  01CD62  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CD68  2b 15 a8 3f 0e 00        sub     edx, _table; P:\LIBMACT\wad.c
  01CD6E  be 14 00 00 00           mov     esi, 14h
  01CD73  89 d0                    mov     eax, edx
  01CD75  c1 fa 1f                 sar     edx, 1Fh
  01CD78  f7 fe                    idiv    esi
  01CD7A  bb 04 00 00 00           mov     ebx, 4
  01CD7F  e8 9c f0 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01CD84  89 44 24 04              mov     [esp+1Ch+var_18], eax
  01CD88  89 c8                    mov     eax, ecx
  01CD8A  ba ec 0a 04 00           mov     edx, offset aIwad; "IWAD"
  01CD8F  e8 8c f0 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01CD94  89 44 24 08              mov     [esp+1Ch+var_14], eax
  01CD98  89 e0                    mov     eax, esp
  01CD9A  e8 4d 5d 00 00           call    strncpy_; strncpy
  01CD9F  bb 0c 00 00 00           mov     ebx, 0Ch
  01CDA4  89 e2                    mov     edx, esp
  01CDA6  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CDAB  e8 48 0a 00 00           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01CDB0  83 c4 0c                 add     esp, 0Ch
  01CDB3  5e                       pop     esi
  01CDB4  5a                       pop     edx
  01CDB5  59                       pop     ecx
  01CDB6  5b                       pop     ebx
  01CDB7  c3                       retn

WAD_WriteWadLump_:  ; 1CDB8
  01CDB8  56                       push    esi
  01CDB9  57                       push    edi
  01CDBA  55                       push    ebp
  01CDBB  83 ec 14                 sub     esp, 14h
  01CDBE  89 c5                    mov     ebp, eax
  01CDC0  89 d6                    mov     esi, edx
  01CDC2  89 df                    mov     edi, ebx
  01CDC4  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CDCA  2b 15 a8 3f 0e 00        sub     edx, _table; P:\LIBMACT\wad.c
  01CDD0  bb 14 00 00 00           mov     ebx, 14h
  01CDD5  89 d0                    mov     eax, edx
  01CDD7  c1 fa 1f                 sar     edx, 1Fh
  01CDDA  f7 fb                    idiv    ebx
  01CDDC  3d 00 10 00 00           cmp     eax, 1000h
  01CDE1  75 12                    jnz     short loc_1CDF5
  01CDE3  68 20 3f 0e 00           push    offset _wadfilename; P:\LIBMACT\wad.c
  01CDE8  68 94 0d 04 00           push    offset aTooManyLumpsGr; "Too many lumps grabbed for %s!"
  01CDED  e8 42 ee ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01CDF2  83 c4 08                 add     esp, 8
  01CDF5  bb 01 00 00 00           mov     ebx, 1
  01CDFA  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CDFF  31 d2                    xor     edx, edx
  01CE01  e8 ab 58 00 00           call    _lseek_; lseek
  01CE06  e8 15 f0 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01CE0B  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CE11  89 02                    mov     [edx], eax
  01CE13  89 f0                    mov     eax, esi
  01CE15  e8 06 f0 ff ff           call    IntelLong_; P:\LIBMACT\util_lib.c
  01CE1A  89 c2                    mov     edx, eax
  01CE1C  a1 a4 3f 0e 00           mov     eax, _table_p; P:\LIBMACT\wad.c
  01CE21  89 50 04                 mov     [eax+4], edx
  01CE24  bb 08 00 00 00           mov     ebx, 8
  01CE29  89 48 08                 mov     [eax+8], ecx
  01CE2C  83 c0 0c                 add     eax, 0Ch
  01CE2F  89 fa                    mov     edx, edi
  01CE31  8b 4c 24 24              mov     ecx, [esp+20h+arg_0]
  01CE35  e8 b2 5c 00 00           call    strncpy_; strncpy
  01CE3A  85 c9                    test    ecx, ecx
  01CE3C  75 75                    jnz     short loc_1CEB3
  01CE3E  bb 14 00 00 00           mov     ebx, 14h
  01CE43  89 e0                    mov     eax, esp
  01CE45  31 d2                    xor     edx, edx
  01CE47  e8 c4 ed ff ff           call    memset_; set386
  01CE4C  bb 08 00 00 00           mov     ebx, 8
  01CE51  30 e4                    xor     ah, ah
  01CE53  89 fa                    mov     edx, edi
  01CE55  88 64 24 08              mov     byte ptr [esp+20h+var_18], ah
  01CE59  89 e0                    mov     eax, esp
  01CE5B  e8 8c 5c 00 00           call    strncpy_; strncpy
  01CE60  b8 07 00 00 00           mov     eax, 7
  01CE65  b7 20                    mov     bh, 20h ; ' '
  01CE67  31 d2                    xor     edx, edx
  01CE69  3a 14 04                 cmp     dl, [esp+eax+20h+var_20]
  01CE6C  75 09                    jnz     short loc_1CE77
  01CE6E  48                       dec     eax
  01CE6F  88 7c 04 01              mov     [esp+eax+20h+var_1F], bh
  01CE73  85 c0                    test    eax, eax
  01CE75  7d f2                    jge     short loc_1CE69
  01CE77  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CE7D  8b 42 08                 mov     eax, [edx+8]
  01CE80  8b 3c 85 30 27 04 00     mov     edi, _lumptypenames[eax*4]; P:\LIBMACT\wad.c
  01CE87  57                       push    edi
  01CE88  8b 42 04                 mov     eax, [edx+4]
  01CE8B  8b 1d a8 3f 0e 00        mov     ebx, _table; P:\LIBMACT\wad.c
  01CE91  50                       push    eax
  01CE92  29 da                    sub     edx, ebx
  01CE94  8d 44 24 08              lea     eax, [esp+28h+var_20]
  01CE98  bb 14 00 00 00           mov     ebx, 14h
  01CE9D  50                       push    eax
  01CE9E  89 d0                    mov     eax, edx
  01CEA0  c1 fa 1f                 sar     edx, 1Fh
  01CEA3  f7 fb                    idiv    ebx
  01CEA5  50                       push    eax
  01CEA6  68 b4 0d 04 00           push    offset a4ldS6ldS; "%4ld %s %6ld %s\n"
  01CEAB  e8 bf 00 00 00           call    printf_; printf
  01CEB0  83 c4 14                 add     esp, 14h
  01CEB3  83 05 a4 3f 0e 00 14     add     _table_p, 14h; P:\LIBMACT\wad.c
  01CEBA  85 f6                    test    esi, esi
  01CEBC  7e 0e                    jle     short loc_1CECC
  01CEBE  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CEC3  89 f3                    mov     ebx, esi
  01CEC5  89 ea                    mov     edx, ebp
  01CEC7  e8 2c 09 00 00           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01CECC  83 c4 14                 add     esp, 14h
  01CECF  5d                       pop     ebp
  01CED0  5f                       pop     edi
  01CED1  5e                       pop     esi
  01CED2  c2 04 00                 retn    4
  01CED5  8d 40 00                 lea     eax, [eax+0]

WAD_CloseWadFile_:  ; 1CED8
  01CED8  53                       push    ebx
  01CED9  51                       push    ecx
  01CEDA  52                       push    edx
  01CEDB  57                       push    edi
  01CEDC  89 c2                    mov     edx, eax
  01CEDE  83 3d 2c 27 04 00 00     cmp     _wadfileopened, 0; P:\LIBMACT\wad.c
  01CEE5  75 0d                    jnz     short loc_1CEF4
  01CEE7  68 c8 0d 04 00           push    (offset aPenclosewadfil+3); "CloseWadFile: Wad file not open\n"
  01CEEC  e8 43 ed ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01CEF1  83 c4 04                 add     esp, 4
  01CEF4  31 c9                    xor     ecx, ecx
  01CEF6  89 0d 2c 27 04 00        mov     _wadfileopened, ecx; P:\LIBMACT\wad.c
  01CEFC  e8 03 fe ff ff           call    WAD_WriteWadTable_; P:\LIBMACT\wad.c
  01CF01  a1 b4 3f 0e 00           mov     eax, _wadhandle; P:\LIBMACT\wad.c
  01CF06  e8 dd 0d 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  01CF0B  a1 a8 3f 0e 00           mov     eax, _table; P:\LIBMACT\wad.c
  01CF10  e8 87 f0 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01CF15  85 d2                    test    edx, edx
  01CF17  75 26                    jnz     short loc_1CF3F
  01CF19  8b 15 a4 3f 0e 00        mov     edx, _table_p; P:\LIBMACT\wad.c
  01CF1F  2b 15 a8 3f 0e 00        sub     edx, _table; P:\LIBMACT\wad.c
  01CF25  bb 14 00 00 00           mov     ebx, 14h
  01CF2A  89 d0                    mov     eax, edx
  01CF2C  c1 fa 1f                 sar     edx, 1Fh
  01CF2F  f7 fb                    idiv    ebx
  01CF31  50                       push    eax
  01CF32  68 ec 0d 04 00           push    (offset aLdtotalLumpsIn+2); "Total Lumps in file: %ld\n"
  01CF37  e8 33 00 00 00           call    printf_; printf
  01CF3C  83 c4 08                 add     esp, 8
  01CF3F  31 ff                    xor     edi, edi
  01CF41  89 3d a4 3f 0e 00        mov     _table_p, edi; P:\LIBMACT\wad.c
  01CF47  89 3d a8 3f 0e 00        mov     _table, edi; P:\LIBMACT\wad.c
  01CF4D  5f                       pop     edi
  01CF4E  5a                       pop     edx
  01CF4F  59                       pop     ecx
  01CF50  5b                       pop     ebx
  01CF51  c3                       retn
