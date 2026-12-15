
SafeOpen_:  ; 1D5E0
  01D5E0  51                       push    ecx
  01D5E1  56                       push    esi
  01D5E2  57                       push    edi
  01D5E3  89 c6                    mov     esi, eax
  01D5E5  89 d8                    mov     eax, ebx
  01D5E7  f6 c2 20                 test    dl, 20h
  01D5EA  74 0d                    jz      short loc_1D5F9
  01D5EC  53                       push    ebx
  01D5ED  52                       push    edx
  01D5EE  56                       push    esi
  01D5EF  e8 0b 4b 00 00           call    open_; open
  01D5F4  83 c4 0c                 add     esp, 0Ch
  01D5F7  eb 0a                    jmp     short loc_1D603
  01D5F9  52                       push    edx
  01D5FA  56                       push    esi
  01D5FB  e8 ff 4a 00 00           call    open_; open
  01D600  83 c4 08                 add     esp, 8
  01D603  89 c2                    mov     edx, eax
  01D605  83 fa ff                 cmp     edx, 0FFFFFFFFh
  01D608  75 1b                    jnz     short loc_1D625
  01D60A  e8 8d 3a 00 00           call    __get_errno_ptr_; errno
  01D60F  8b 00                    mov     eax, [eax]
  01D611  e8 59 58 00 00           call    strerror_; strerror
  01D616  50                       push    eax
  01D617  56                       push    esi
  01D618  68 5c 10 04 00           push    offset aErrorOpeningSS; "Error opening %s: %s\n"
  01D61D  e8 12 e6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D622  83 c4 0c                 add     esp, 0Ch
  01D625  83 fa 14                 cmp     edx, 14h
  01D628  7d 4f                    jge     short loc_1D679
  01D62A  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01D631  8b 98 cc 2c 04 00        mov     ebx, _FileNames[eax]; P:\LIBMACT\file_lib.c
  01D637  85 db                    test    ebx, ebx
  01D639  74 07                    jz      short loc_1D642
  01D63B  89 d8                    mov     eax, ebx
  01D63D  e8 5a e9 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01D642  89 f7                    mov     edi, esi
  01D644  29 c9                    sub     ecx, ecx
  01D646  49                       dec     ecx
  01D647  31 c0                    xor     eax, eax
  01D649  f2 ae                    repne scasb
  01D64B  f7 d1                    not     ecx
  01D64D  49                       dec     ecx
  01D64E  8d 41 01                 lea     eax, [ecx+1]
  01D651  e8 fe e8 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01D656  89 c7                    mov     edi, eax
  01D658  89 04 95 cc 2c 04 00     mov     _FileNames[edx*4], eax; P:\LIBMACT\file_lib.c
  01D65F  57                       push    edi
  01D660  8a 06                    mov     al, [esi]
  01D662  88 07                    mov     [edi], al
  01D664  3c 00                    cmp     al, 0
  01D666  74 10                    jz      short loc_1D678
  01D668  8a 46 01                 mov     al, [esi+1]
  01D66B  83 c6 02                 add     esi, 2
  01D66E  88 47 01                 mov     [edi+1], al
  01D671  83 c7 02                 add     edi, 2
  01D674  3c 00                    cmp     al, 0
  01D676  75 e8                    jnz     short loc_1D660
  01D678  5f                       pop     edi
  01D679  89 d0                    mov     eax, edx
  01D67B  5f                       pop     edi
  01D67C  5e                       pop     esi
  01D67D  59                       pop     ecx
  01D67E  c3                       retn
  01D67F  90                       nop

SafeOpenWrite_:  ; 1D680
  01D680  53                       push    ebx
  01D681  85 d2                    test    edx, edx
  01D683  75 11                    jnz     short loc_1D696
  01D685  bb 80 01 00 00           mov     ebx, 180h
  01D68A  ba 62 02 00 00           mov     edx, 262h
  01D68F  e8 4c ff ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D694  5b                       pop     ebx
  01D695  c3                       retn
  01D696  83 fa 01                 cmp     edx, 1
  01D699  75 11                    jnz     short loc_1D6AC
  01D69B  bb 80 01 00 00           mov     ebx, 180h
  01D6A0  ba 62 01 00 00           mov     edx, 162h
  01D6A5  e8 36 ff ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D6AA  5b                       pop     ebx
  01D6AB  c3                       retn
  01D6AC  68 74 10 04 00           push    (offset aTsafeopenwrite+2); "SafeOpenWrite: Illegal filetype specifi"...
  01D6B1  e8 7e e5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D6B6  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  01D6BB  83 c4 04                 add     esp, 4
  01D6BE  5b                       pop     ebx
  01D6BF  c3                       retn

SafeOpenRead_:  ; 1D6C0
  01D6C0  53                       push    ebx
  01D6C1  85 d2                    test    edx, edx
  01D6C3  75 0e                    jnz     short loc_1D6D3
  01D6C5  ba 00 02 00 00           mov     edx, 200h
  01D6CA  31 db                    xor     ebx, ebx
  01D6CC  e8 0f ff ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D6D1  5b                       pop     ebx
  01D6D2  c3                       retn
  01D6D3  83 fa 01                 cmp     edx, 1
  01D6D6  75 0e                    jnz     short loc_1D6E6
  01D6D8  ba 00 01 00 00           mov     edx, 100h
  01D6DD  31 db                    xor     ebx, ebx
  01D6DF  e8 fc fe ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D6E4  5b                       pop     ebx
  01D6E5  c3                       retn
  01D6E6  68 a0 10 04 00           push    (offset aMssafeopenread+2); "SafeOpenRead: Illegal filetype specifie"...
  01D6EB  e8 44 e5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D6F0  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  01D6F5  83 c4 04                 add     esp, 4
  01D6F8  5b                       pop     ebx
  01D6F9  c3                       retn
  01D6FA  8b c0                    mov     eax, eax

SafeOpenAppend_:  ; 1D6FC
  01D6FC  53                       push    ebx
  01D6FD  85 d2                    test    edx, edx
  01D6FF  75 11                    jnz     short loc_1D712
  01D701  bb 80 01 00 00           mov     ebx, 180h
  01D706  ba 32 02 00 00           mov     edx, 232h
  01D70B  e8 d0 fe ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D710  5b                       pop     ebx
  01D711  c3                       retn
  01D712  83 fa 01                 cmp     edx, 1
  01D715  75 11                    jnz     short loc_1D728
  01D717  bb 80 01 00 00           mov     ebx, 180h
  01D71C  ba 32 01 00 00           mov     edx, 132h
  01D721  e8 ba fe ff ff           call    SafeOpen_; P:\LIBMACT\file_lib.c
  01D726  5b                       pop     ebx
  01D727  c3                       retn
  01D728  68 cc 10 04 00           push    (offset aSafeopenappend+3); "SafeOpenAppend: Illegal filetype specif"...
  01D72D  e8 02 e5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D732  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  01D737  83 c4 04                 add     esp, 4
  01D73A  5b                       pop     ebx
  01D73B  c3                       retn
  01D73C  68 14 11 04 00           push    offset aUnableToCloseF; "Unable to close file\n"
  01D741  e8 ee e4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D746  83 c4 04                 add     esp, 4
  01D749  5a                       pop     edx
  01D74A  59                       pop     ecx
  01D74B  5b                       pop     ebx
  01D74C  c3                       retn
  01D74D  83 fa 14                 cmp     edx, 14h
  01D750  7d 13                    jge     short loc_1D765
  01D752  8b 83 cc 2c 04 00        mov     eax, _FileNames[ebx]; P:\LIBMACT\file_lib.c
  01D758  31 d2                    xor     edx, edx
  01D75A  e8 3d e8 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01D75F  89 93 cc 2c 04 00        mov     _FileNames[ebx], edx; P:\LIBMACT\file_lib.c
  01D765  5a                       pop     edx
  01D766  59                       pop     ecx
  01D767  5b                       pop     ebx
  01D768  c3                       retn
  01D769  8d 40 00                 lea     eax, [eax+0]

SafeFileExists_:  ; 1D76C
  01D76C  52                       push    edx; path
  01D76D  31 d2                    xor     edx, edx
  01D76F  e8 12 57 00 00           call    _access_; accss
  01D774  85 c0                    test    eax, eax
  01D776  0f 94 c0                 setz    al
  01D779  25 ff 00 00 00           and     eax, 0FFh
  01D77E  5a                       pop     edx
  01D77F  c3                       retn

SafeFileLength_:  ; 1D780
  01D780  e9 3c 57 00 00           jmp     filelength_; filelen
  01D785  8d 40 00                 lea     eax, [eax+0]

SafeRead_:  ; 1D788
  01D788  51                       push    ecx
  01D789  56                       push    esi
  01D78A  57                       push    edi
  01D78B  55                       push    ebp
  01D78C  83 ec 08                 sub     esp, 8
  01D78F  89 44 24 04              mov     [esp+18h+var_14], eax
  01D793  89 d7                    mov     edi, edx
  01D795  89 d9                    mov     ecx, ebx
  01D797  85 db                    test    ebx, ebx
  01D799  74 55                    jz      short loc_1D7F0
  01D79B  c1 e0 02                 shl     eax, 2
  01D79E  89 04 24                 mov     [esp+18h+var_18], eax
  01D7A1  81 f9 ff 7f 00 00        cmp     ecx, 7FFFh
  01D7A7  7e 07                    jle     short loc_1D7B0
  01D7A9  be ff 7f 00 00           mov     esi, 7FFFh
  01D7AE  eb 02                    jmp     short loc_1D7B2
  01D7B0  89 ce                    mov     esi, ecx
  01D7B2  8b 44 24 04              mov     eax, [esp+18h+var_14]
  01D7B6  89 f3                    mov     ebx, esi
  01D7B8  89 fa                    mov     edx, edi
  01D7BA  89 f5                    mov     ebp, esi
  01D7BC  e8 3d 57 00 00           call    read_; read
  01D7C1  39 f0                    cmp     eax, esi
  01D7C3  74 25                    jz      short loc_1D7EA
  01D7C5  8b 04 24                 mov     eax, [esp+18h+var_18]
  01D7C8  8b 90 cc 2c 04 00        mov     edx, _FileNames[eax]; P:\LIBMACT\file_lib.c
  01D7CE  52                       push    edx
  01D7CF  51                       push    ecx
  01D7D0  e8 c7 38 00 00           call    __get_errno_ptr_; errno
  01D7D5  8b 00                    mov     eax, [eax]
  01D7D7  e8 93 56 00 00           call    strerror_; strerror
  01D7DC  50                       push    eax
  01D7DD  68 2c 11 04 00           push    (offset aTfileReadFailu+2); "File read failure %s reading %ld bytes "...
  01D7E2  e8 4d e4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D7E7  83 c4 10                 add     esp, 10h
  01D7EA  01 ef                    add     edi, ebp
  01D7EC  29 e9                    sub     ecx, ebp
  01D7EE  75 b1                    jnz     short loc_1D7A1
  01D7F0  83 c4 08                 add     esp, 8
  01D7F3  5d                       pop     ebp
  01D7F4  5f                       pop     edi
  01D7F5  5e                       pop     esi
  01D7F6  59                       pop     ecx
  01D7F7  c3                       retn

SafeWrite_:  ; 1D7F8
  01D7F8  51                       push    ecx
  01D7F9  56                       push    esi
  01D7FA  57                       push    edi
  01D7FB  55                       push    ebp
  01D7FC  83 ec 08                 sub     esp, 8
  01D7FF  89 44 24 04              mov     [esp+18h+var_14], eax
  01D803  89 d7                    mov     edi, edx
  01D805  89 d9                    mov     ecx, ebx
  01D807  85 db                    test    ebx, ebx
  01D809  74 55                    jz      short loc_1D860
  01D80B  c1 e0 02                 shl     eax, 2
  01D80E  89 04 24                 mov     [esp+18h+var_18], eax
  01D811  81 f9 ff 7f 00 00        cmp     ecx, 7FFFh
  01D817  7e 07                    jle     short loc_1D820
  01D819  be ff 7f 00 00           mov     esi, 7FFFh
  01D81E  eb 02                    jmp     short loc_1D822
  01D820  89 ce                    mov     esi, ecx
  01D822  8b 44 24 04              mov     eax, [esp+18h+var_14]
  01D826  89 f3                    mov     ebx, esi
  01D828  89 fa                    mov     edx, edi
  01D82A  89 f5                    mov     ebp, esi
  01D82C  e8 e0 57 00 00           call    write_; write
  01D831  39 f0                    cmp     eax, esi
  01D833  74 25                    jz      short loc_1D85A
  01D835  8b 04 24                 mov     eax, [esp+18h+var_18]
  01D838  8b 90 cc 2c 04 00        mov     edx, _FileNames[eax]; P:\LIBMACT\file_lib.c
  01D83E  52                       push    edx
  01D83F  51                       push    ecx
  01D840  e8 57 38 00 00           call    __get_errno_ptr_; errno
  01D845  8b 00                    mov     eax, [eax]
  01D847  e8 23 56 00 00           call    strerror_; strerror
  01D84C  50                       push    eax
  01D84D  68 60 11 04 00           push    offset aFileWriteFailu; "File write failure %s writing %ld bytes"...
  01D852  e8 dd e3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01D857  83 c4 10                 add     esp, 10h
  01D85A  01 ef                    add     edi, ebp
  01D85C  29 e9                    sub     ecx, ebp
  01D85E  75 b1                    jnz     short loc_1D811
  01D860  83 c4 08                 add     esp, 8
  01D863  5d                       pop     ebp
  01D864  5f                       pop     edi
  01D865  5e                       pop     esi
  01D866  59                       pop     ecx
  01D867  c3                       retn

LoadFile_:  ; 1D868
  01D868  53                       push    ebx
  01D869  51                       push    ecx
  01D86A  56                       push    esi
  01D86B  89 d3                    mov     ebx, edx
  01D86D  31 d2                    xor     edx, edx
  01D86F  e8 4c fe ff ff           call    SafeOpenRead_; P:\LIBMACT\file_lib.c
  01D874  89 c6                    mov     esi, eax
  01D876  e8 46 56 00 00           call    filelength_; filelen
  01D87B  89 c1                    mov     ecx, eax
  01D87D  e8 d2 e6 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01D882  89 c2                    mov     edx, eax
  01D884  89 03                    mov     [ebx], eax
  01D886  89 cb                    mov     ebx, ecx
  01D888  89 f0                    mov     eax, esi
  01D88A  e8 f9 fe ff ff           call    SafeRead_; P:\LIBMACT\file_lib.c
  01D88F  89 f0                    mov     eax, esi
  01D891  e8 52 04 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  01D896  89 c8                    mov     eax, ecx
  01D898  5e                       pop     esi
  01D899  59                       pop     ecx
  01D89A  5b                       pop     ebx
  01D89B  c3                       retn

SaveFile_:  ; 1D89C
  01D89C  51                       push    ecx
  01D89D  56                       push    esi
  01D89E  89 d6                    mov     esi, edx
  01D8A0  31 d2                    xor     edx, edx
  01D8A2  e8 d9 fd ff ff           call    SafeOpenWrite_; P:\LIBMACT\file_lib.c
  01D8A7  89 f2                    mov     edx, esi
  01D8A9  89 c1                    mov     ecx, eax
  01D8AB  e8 48 ff ff ff           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01D8B0  89 c8                    mov     eax, ecx
  01D8B2  e8 31 04 00 00           call    SafeClose_; P:\LIBMACT\file_lib.c
  01D8B7  5e                       pop     esi
  01D8B8  59                       pop     ecx
  01D8B9  c3                       retn
  01D8BA  8b c0                    mov     eax, eax

GetPathFromEnvironment_:  ; 1D8BC
  01D8BC  51                       push    ecx
  01D8BD  56                       push    esi
  01D8BE  57                       push    edi
  01D8BF  55                       push    ebp
  01D8C0  89 c5                    mov     ebp, eax
  01D8C2  89 d0                    mov     eax, edx
  01D8C4  e8 19 59 00 00           call    getenv_; getenv
  01D8C9  89 c6                    mov     esi, eax
  01D8CB  85 c0                    test    eax, eax
  01D8CD  0f 84 87 00 00 00        jz      loc_1D95A
  01D8D3  89 ef                    mov     edi, ebp
  01D8D5  57                       push    edi
  01D8D6  8a 06                    mov     al, [esi]
  01D8D8  88 07                    mov     [edi], al
  01D8DA  3c 00                    cmp     al, 0
  01D8DC  74 10                    jz      short loc_1D8EE
  01D8DE  8a 46 01                 mov     al, [esi+1]
  01D8E1  83 c6 02                 add     esi, 2
  01D8E4  88 47 01                 mov     [edi+1], al
  01D8E7  83 c7 02                 add     edi, 2
  01D8EA  3c 00                    cmp     al, 0
  01D8EC  75 e8                    jnz     short loc_1D8D6
  01D8EE  5f                       pop     edi
  01D8EF  29 c9                    sub     ecx, ecx
  01D8F1  49                       dec     ecx
  01D8F2  31 c0                    xor     eax, eax
  01D8F4  f2 ae                    repne scasb
  01D8F6  f7 d1                    not     ecx
  01D8F8  49                       dec     ecx
  01D8F9  8a 04 29                 mov     al, [ecx+ebp]
  01D8FC  25 ff 00 00 00           and     eax, 0FFh
  01D901  83 f8 5c                 cmp     eax, 5Ch ; '\'
  01D904  74 29                    jz      short loc_1D92F
  01D906  be 94 11 04 00           mov     esi, (offset asc_41193+1); "\\"
  01D90B  89 ef                    mov     edi, ebp
  01D90D  57                       push    edi
  01D90E  2b c9                    sub     ecx, ecx
  01D910  49                       dec     ecx
  01D911  b0 00                    mov     al, 0
  01D913  f2 ae                    repne scasb
  01D915  4f                       dec     edi
  01D916  8a 06                    mov     al, [esi]
  01D918  88 07                    mov     [edi], al
  01D91A  3c 00                    cmp     al, 0
  01D91C  74 10                    jz      short loc_1D92E
  01D91E  8a 46 01                 mov     al, [esi+1]
  01D921  83 c6 02                 add     esi, 2
  01D924  88 47 01                 mov     [edi+1], al
  01D927  83 c7 02                 add     edi, 2
  01D92A  3c 00                    cmp     al, 0
  01D92C  75 e8                    jnz     short loc_1D916
  01D92E  5f                       pop     edi
  01D92F  89 de                    mov     esi, ebx
  01D931  89 ef                    mov     edi, ebp
  01D933  57                       push    edi
  01D934  2b c9                    sub     ecx, ecx
  01D936  49                       dec     ecx
  01D937  b0 00                    mov     al, 0
  01D939  f2 ae                    repne scasb
  01D93B  4f                       dec     edi
  01D93C  8a 06                    mov     al, [esi]
  01D93E  88 07                    mov     [edi], al
  01D940  3c 00                    cmp     al, 0
  01D942  74 10                    jz      short loc_1D954
  01D944  8a 46 01                 mov     al, [esi+1]
  01D947  83 c6 02                 add     esi, 2
  01D94A  88 47 01                 mov     [edi+1], al
  01D94D  83 c7 02                 add     edi, 2
  01D950  3c 00                    cmp     al, 0
  01D952  75 e8                    jnz     short loc_1D93C
  01D954  5f                       pop     edi
  01D955  5d                       pop     ebp
  01D956  5f                       pop     edi
  01D957  5e                       pop     esi
  01D958  59                       pop     ecx
  01D959  c3                       retn
  01D95A  89 de                    mov     esi, ebx
  01D95C  89 ef                    mov     edi, ebp
  01D95E  57                       push    edi
  01D95F  8a 06                    mov     al, [esi]
  01D961  88 07                    mov     [edi], al
  01D963  3c 00                    cmp     al, 0
  01D965  74 10                    jz      short loc_1D977
  01D967  8a 46 01                 mov     al, [esi+1]
  01D96A  83 c6 02                 add     esi, 2
  01D96D  88 47 01                 mov     [edi+1], al
  01D970  83 c7 02                 add     edi, 2
  01D973  3c 00                    cmp     al, 0
  01D975  75 e8                    jnz     short loc_1D95F
  01D977  5f                       pop     edi
  01D978  5d                       pop     ebp
  01D979  5f                       pop     edi
  01D97A  5e                       pop     esi
  01D97B  59                       pop     ecx
  01D97C  c3                       retn
  01D97D  8d 40 00                 lea     eax, [eax+0]

DefaultExtension_:  ; 1D980
  01D980  53                       push    ebx
  01D981  51                       push    ecx
  01D982  56                       push    esi
  01D983  57                       push    edi
  01D984  89 c3                    mov     ebx, eax
  01D986  89 c7                    mov     edi, eax
  01D988  29 c9                    sub     ecx, ecx
  01D98A  49                       dec     ecx
  01D98B  31 c0                    xor     eax, eax
  01D98D  f2 ae                    repne scasb
  01D98F  f7 d1                    not     ecx
  01D991  49                       dec     ecx
  01D992  01 d9                    add     ecx, ebx
  01D994  8d 71 ff                 lea     esi, [ecx-1]
  01D997  0f b6 3e                 movzx   edi, byte ptr [esi]
  01D99A  83 ff 5c                 cmp     edi, 5Ch ; '\'
  01D99D  74 0c                    jz      short loc_1D9AB
  01D99F  39 de                    cmp     esi, ebx
  01D9A1  74 08                    jz      short loc_1D9AB
  01D9A3  83 ff 2e                 cmp     edi, 2Eh ; '.'
  01D9A6  74 29                    jz      short loc_1D9D1
  01D9A8  4e                       dec     esi
  01D9A9  eb ec                    jmp     short loc_1D997
  01D9AB  89 d6                    mov     esi, edx
  01D9AD  89 df                    mov     edi, ebx
  01D9AF  57                       push    edi
  01D9B0  2b c9                    sub     ecx, ecx
  01D9B2  49                       dec     ecx
  01D9B3  b0 00                    mov     al, 0
  01D9B5  f2 ae                    repne scasb
  01D9B7  4f                       dec     edi
  01D9B8  8a 06                    mov     al, [esi]
  01D9BA  88 07                    mov     [edi], al
  01D9BC  3c 00                    cmp     al, 0
  01D9BE  74 10                    jz      short loc_1D9D0
  01D9C0  8a 46 01                 mov     al, [esi+1]
  01D9C3  83 c6 02                 add     esi, 2
  01D9C6  88 47 01                 mov     [edi+1], al
  01D9C9  83 c7 02                 add     edi, 2
  01D9CC  3c 00                    cmp     al, 0
  01D9CE  75 e8                    jnz     short loc_1D9B8
  01D9D0  5f                       pop     edi
  01D9D1  5f                       pop     edi
  01D9D2  5e                       pop     esi
  01D9D3  59                       pop     ecx
  01D9D4  5b                       pop     ebx
  01D9D5  c3                       retn
  01D9D6  8b c0                    mov     eax, eax

DefaultPath_:  ; 1D9D8
  01D9D8  53                       push    ebx
  01D9D9  51                       push    ecx
  01D9DA  56                       push    esi
  01D9DB  57                       push    edi
  01D9DC  81 ec 80 00 00 00        sub     esp, 80h
  01D9E2  89 c3                    mov     ebx, eax
  01D9E4  0f b6 30                 movzx   esi, byte ptr [eax]
  01D9E7  83 fe 5c                 cmp     esi, 5Ch ; '\'
  01D9EA  74 60                    jz      short loc_1DA4C
  01D9EC  89 e7                    mov     edi, esp
  01D9EE  89 c6                    mov     esi, eax
  01D9F0  57                       push    edi
  01D9F1  8a 06                    mov     al, [esi]
  01D9F3  88 07                    mov     [edi], al
  01D9F5  3c 00                    cmp     al, 0
  01D9F7  74 10                    jz      short loc_1DA09
  01D9F9  8a 46 01                 mov     al, [esi+1]
  01D9FC  83 c6 02                 add     esi, 2
  01D9FF  88 47 01                 mov     [edi+1], al
  01DA02  83 c7 02                 add     edi, 2
  01DA05  3c 00                    cmp     al, 0
  01DA07  75 e8                    jnz     short loc_1D9F1
  01DA09  5f                       pop     edi
  01DA0A  89 d6                    mov     esi, edx
  01DA0C  89 df                    mov     edi, ebx
  01DA0E  57                       push    edi
  01DA0F  8a 06                    mov     al, [esi]
  01DA11  88 07                    mov     [edi], al
  01DA13  3c 00                    cmp     al, 0
  01DA15  74 10                    jz      short loc_1DA27
  01DA17  8a 46 01                 mov     al, [esi+1]
  01DA1A  83 c6 02                 add     esi, 2
  01DA1D  88 47 01                 mov     [edi+1], al
  01DA20  83 c7 02                 add     edi, 2
  01DA23  3c 00                    cmp     al, 0
  01DA25  75 e8                    jnz     short loc_1DA0F
  01DA27  5f                       pop     edi
  01DA28  89 e6                    mov     esi, esp
  01DA2A  57                       push    edi
  01DA2B  2b c9                    sub     ecx, ecx
  01DA2D  49                       dec     ecx
  01DA2E  b0 00                    mov     al, 0
  01DA30  f2 ae                    repne scasb
  01DA32  4f                       dec     edi
  01DA33  8a 06                    mov     al, [esi]
  01DA35  88 07                    mov     [edi], al
  01DA37  3c 00                    cmp     al, 0
  01DA39  74 10                    jz      short loc_1DA4B
  01DA3B  8a 46 01                 mov     al, [esi+1]
  01DA3E  83 c6 02                 add     esi, 2
  01DA41  88 47 01                 mov     [edi+1], al
  01DA44  83 c7 02                 add     edi, 2
  01DA47  3c 00                    cmp     al, 0
  01DA49  75 e8                    jnz     short loc_1DA33
  01DA4B  5f                       pop     edi
  01DA4C  81 c4 80 00 00 00        add     esp, 80h
  01DA52  5f                       pop     edi
  01DA53  5e                       pop     esi
  01DA54  59                       pop     ecx
  01DA55  5b                       pop     ebx
  01DA56  c3                       retn
  01DA57  90                       nop

ExtractFileBase_:  ; 1DA58
  01DA58  53                       push    ebx
  01DA59  51                       push    ecx
  01DA5A  56                       push    esi
  01DA5B  57                       push    edi
  01DA5C  55                       push    ebp; int
  01DA5D  89 c5                    mov     ebp, eax
  01DA5F  89 d6                    mov     esi, edx
  01DA61  89 c7                    mov     edi, eax
  01DA63  29 c9                    sub     ecx, ecx
  01DA65  49                       dec     ecx
  01DA66  31 c0                    xor     eax, eax
  01DA68  f2 ae                    repne scasb
  01DA6A  f7 d1                    not     ecx
  01DA6C  49                       dec     ecx
  01DA6D  01 e9                    add     ecx, ebp
  01DA6F  49                       dec     ecx
  01DA70  39 e9                    cmp     ecx, ebp
  01DA72  74 0f                    jz      short loc_1DA83
  01DA74  31 c0                    xor     eax, eax
  01DA76  8a 41 ff                 mov     al, [ecx-1]
  01DA79  83 f8 5c                 cmp     eax, 5Ch ; '\'
  01DA7C  74 05                    jz      short loc_1DA83
  01DA7E  49                       dec     ecx
  01DA7F  39 e9                    cmp     ecx, ebp
  01DA81  75 f1                    jnz     short loc_1DA74
  01DA83  bb 08 00 00 00           mov     ebx, 8
  01DA88  89 f0                    mov     eax, esi
  01DA8A  31 d2                    xor     edx, edx
  01DA8C  e8 7f e1 ff ff           call    memset_; set386
  01DA91  8a 21                    mov     ah, [ecx]
  01DA93  31 d2                    xor     edx, edx
  01DA95  84 e4                    test    ah, ah
  01DA97  74 30                    jz      short loc_1DAC9
  01DA99  31 c0                    xor     eax, eax
  01DA9B  8a 01                    mov     al, [ecx]
  01DA9D  83 f8 2e                 cmp     eax, 2Eh ; '.'
  01DAA0  74 27                    jz      short loc_1DAC9
  01DAA2  42                       inc     edx
  01DAA3  83 fa 09                 cmp     edx, 9
  01DAA6  75 0e                    jnz     short loc_1DAB6
  01DAA8  55                       push    ebp
  01DAA9  68 98 11 04 00           push    offset aFilenameBaseOf; "Filename base of %s > 8 chars"
  01DAAE  e8 81 e1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01DAB3  83 c4 08                 add     esp, 8
  01DAB6  31 c0                    xor     eax, eax
  01DAB8  8a 01                    mov     al, [ecx]
  01DABA  41                       inc     ecx
  01DABB  e8 f6 45 00 00           call    _tolower_; tolower
  01DAC0  88 06                    mov     [esi], al
  01DAC2  8a 19                    mov     bl, [ecx]
  01DAC4  46                       inc     esi
  01DAC5  84 db                    test    bl, bl
  01DAC7  75 d0                    jnz     short loc_1DA99
  01DAC9  5d                       pop     ebp
  01DACA  5f                       pop     edi
  01DACB  5e                       pop     esi
  01DACC  59                       pop     ecx
  01DACD  5b                       pop     ebx
  01DACE  c3                       retn
  01DACF  90                       nop

GetExtension_:  ; 1DAD0
  01DAD0  53                       push    ebx
  01DAD1  51                       push    ecx
  01DAD2  56                       push    esi
  01DAD3  57                       push    edi
  01DAD4  89 c3                    mov     ebx, eax
  01DAD6  89 c7                    mov     edi, eax
  01DAD8  29 c9                    sub     ecx, ecx
  01DADA  49                       dec     ecx
  01DADB  31 c0                    xor     eax, eax
  01DADD  f2 ae                    repne scasb
  01DADF  f7 d1                    not     ecx
  01DAE1  49                       dec     ecx
  01DAE2  01 d9                    add     ecx, ebx
  01DAE4  8d 71 ff                 lea     esi, [ecx-1]
  01DAE7  39 de                    cmp     esi, ebx
  01DAE9  74 0f                    jz      short loc_1DAFA
  01DAEB  31 c0                    xor     eax, eax
  01DAED  8a 46 ff                 mov     al, [esi-1]
  01DAF0  83 f8 2e                 cmp     eax, 2Eh ; '.'
  01DAF3  74 05                    jz      short loc_1DAFA
  01DAF5  4e                       dec     esi
  01DAF6  39 de                    cmp     esi, ebx
  01DAF8  75 f1                    jnz     short loc_1DAEB
  01DAFA  39 de                    cmp     esi, ebx
  01DAFC  75 07                    jnz     short loc_1DB05
  01DAFE  31 c0                    xor     eax, eax
  01DB00  5f                       pop     edi
  01DB01  5e                       pop     esi
  01DB02  59                       pop     ecx
  01DB03  5b                       pop     ebx
  01DB04  c3                       retn
  01DB05  89 d7                    mov     edi, edx
  01DB07  57                       push    edi
  01DB08  8a 06                    mov     al, [esi]
  01DB0A  88 07                    mov     [edi], al
  01DB0C  3c 00                    cmp     al, 0
  01DB0E  74 10                    jz      short loc_1DB20
  01DB10  8a 46 01                 mov     al, [esi+1]
  01DB13  83 c6 02                 add     esi, 2
  01DB16  88 47 01                 mov     [edi+1], al
  01DB19  83 c7 02                 add     edi, 2
  01DB1C  3c 00                    cmp     al, 0
  01DB1E  75 e8                    jnz     short loc_1DB08
  01DB20  5f                       pop     edi
  01DB21  b8 01 00 00 00           mov     eax, 1
  01DB26  5f                       pop     edi
  01DB27  5e                       pop     esi
  01DB28  59                       pop     ecx
  01DB29  5b                       pop     ebx
  01DB2A  c3                       retn
  01DB2B  90                       nop

SetExtension_:  ; 1DB2C
  01DB2C  53                       push    ebx
  01DB2D  51                       push    ecx
  01DB2E  56                       push    esi
  01DB2F  57                       push    edi
  01DB30  89 c3                    mov     ebx, eax
  01DB32  89 c7                    mov     edi, eax
  01DB34  29 c9                    sub     ecx, ecx
  01DB36  49                       dec     ecx
  01DB37  31 c0                    xor     eax, eax
  01DB39  f2 ae                    repne scasb
  01DB3B  f7 d1                    not     ecx
  01DB3D  49                       dec     ecx
  01DB3E  01 d9                    add     ecx, ebx
  01DB40  8d 79 ff                 lea     edi, [ecx-1]
  01DB43  39 df                    cmp     edi, ebx
  01DB45  74 0f                    jz      short loc_1DB56
  01DB47  31 c0                    xor     eax, eax
  01DB49  8a 47 ff                 mov     al, [edi-1]
  01DB4C  83 f8 2e                 cmp     eax, 2Eh ; '.'
  01DB4F  74 05                    jz      short loc_1DB56
  01DB51  4f                       dec     edi
  01DB52  39 df                    cmp     edi, ebx
  01DB54  75 f1                    jnz     short loc_1DB47
  01DB56  4f                       dec     edi
  01DB57  89 d6                    mov     esi, edx
  01DB59  c6 07 00                 mov     byte ptr [edi], 0
  01DB5C  57                       push    edi
  01DB5D  2b c9                    sub     ecx, ecx
  01DB5F  49                       dec     ecx
  01DB60  b0 00                    mov     al, 0
  01DB62  f2 ae                    repne scasb
  01DB64  4f                       dec     edi
  01DB65  8a 06                    mov     al, [esi]
  01DB67  88 07                    mov     [edi], al
  01DB69  3c 00                    cmp     al, 0
  01DB6B  74 10                    jz      short loc_1DB7D
  01DB6D  8a 46 01                 mov     al, [esi+1]
  01DB70  83 c6 02                 add     esi, 2
  01DB73  88 47 01                 mov     [edi+1], al
  01DB76  83 c7 02                 add     edi, 2
  01DB79  3c 00                    cmp     al, 0
  01DB7B  75 e8                    jnz     short loc_1DB65
  01DB7D  5f                       pop     edi
  01DB7E  5f                       pop     edi
  01DB7F  5e                       pop     esi
  01DB80  59                       pop     ecx
  01DB81  5b                       pop     ebx
  01DB82  c3                       retn
  01DB83  90                       nop

GetPath_:  ; 1DB84
  01DB84  53                       push    ebx
  01DB85  51                       push    ecx
  01DB86  56                       push    esi
  01DB87  89 c3                    mov     ebx, eax
  01DB89  31 c0                    xor     eax, eax
  01DB8B  31 f6                    xor     esi, esi
  01DB8D  8a 03                    mov     al, [ebx]
  01DB8F  31 c9                    xor     ecx, ecx
  01DB91  83 f8 5c                 cmp     eax, 5Ch ; '\'
  01DB94  75 01                    jnz     short loc_1DB97
  01DB96  43                       inc     ebx
  01DB97  85 f6                    test    esi, esi
  01DB99  75 2e                    jnz     short loc_1DBC9
  01DB9B  8a 03                    mov     al, [ebx]
  01DB9D  41                       inc     ecx
  01DB9E  88 02                    mov     [edx], al
  01DBA0  83 f9 08                 cmp     ecx, 8
  01DBA3  7e 0f                    jle     short loc_1DBB4
  01DBA5  6a 08                    push    8
  01DBA7  68 b8 11 04 00           push    (offset aTerrorDirector+2); "ERROR : Directory name can only be %d c"...
  01DBAC  e8 83 e0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01DBB1  83 c4 08                 add     esp, 8
  01DBB4  8a 63 01                 mov     ah, [ebx+1]
  01DBB7  43                       inc     ebx
  01DBB8  42                       inc     edx
  01DBB9  80 fc 5c                 cmp     ah, 5Ch ; '\'
  01DBBC  74 04                    jz      short loc_1DBC2
  01DBBE  84 e4                    test    ah, ah
  01DBC0  75 d5                    jnz     short loc_1DB97
  01DBC2  be 01 00 00 00           mov     esi, 1
  01DBC7  eb ce                    jmp     short loc_1DB97
  01DBC9  89 d8                    mov     eax, ebx
  01DBCB  c6 02 00                 mov     byte ptr [edx], 0
  01DBCE  5e                       pop     esi
  01DBCF  59                       pop     ecx
  01DBD0  5b                       pop     ebx
  01DBD1  c3                       retn
  01DBD2  8b c0                    mov     eax, eax

ChangeDirectory_:  ; 1DBD4
  01DBD4  53                       push    ebx
  01DBD5  51                       push    ecx
  01DBD6  52                       push    edx
  01DBD7  56                       push    esi
  01DBD8  83 ec 0c                 sub     esp, 0Ch
  01DBDB  89 c6                    mov     esi, eax
  01DBDD  bb 09 00 00 00           mov     ebx, 9
  01DBE2  89 c1                    mov     ecx, eax
  01DBE4  31 d2                    xor     edx, edx
  01DBE6  89 e0                    mov     eax, esp
  01DBE8  e8 23 e0 ff ff           call    memset_; set386
  01DBED  31 c0                    xor     eax, eax
  01DBEF  8a 46 01                 mov     al, [esi+1]
  01DBF2  83 f8 3a                 cmp     eax, 3Ah ; ':'
  01DBF5  75 21                    jnz     short loc_1DC18
  01DBF7  8a 06                    mov     al, [esi]
  01DBF9  88 04 24                 mov     [esp+1Ch+var_1C], al
  01DBFC  89 e0                    mov     eax, esp
  01DBFE  8d 4e 01                 lea     ecx, [esi+1]
  01DC01  8d 50 01                 lea     edx, [eax+1]
  01DC04  8a 01                    mov     al, [ecx]
  01DC06  88 02                    mov     [edx], al
  01DC08  89 e0                    mov     eax, esp
  01DC0A  41                       inc     ecx
  01DC0B  e8 54 00 00 00           call    ChangeDrive_; P:\LIBMACT\file_lib.c
  01DC10  85 c0                    test    eax, eax
  01DC12  75 04                    jnz     short loc_1DC18
  01DC14  31 d2                    xor     edx, edx
  01DC16  eb 3f                    jmp     short loc_1DC57
  01DC18  31 c0                    xor     eax, eax
  01DC1A  8a 01                    mov     al, [ecx]
  01DC1C  83 f8 5c                 cmp     eax, 5Ch ; '\'
  01DC1F  75 0b                    jnz     short loc_1DC2C
  01DC21  b8 f0 11 04 00           mov     eax, offset asc_411F0; "\\"
  01DC26  e8 11 56 00 00           call    chdir_; chdir
  01DC2B  41                       inc     ecx
  01DC2C  8a 21                    mov     ah, [ecx]
  01DC2E  89 e3                    mov     ebx, esp
  01DC30  84 e4                    test    ah, ah
  01DC32  74 1e                    jz      short loc_1DC52
  01DC34  89 da                    mov     edx, ebx
  01DC36  89 c8                    mov     eax, ecx
  01DC38  e8 47 ff ff ff           call    GetPath_; P:\LIBMACT\file_lib.c
  01DC3D  89 c2                    mov     edx, eax
  01DC3F  89 c1                    mov     ecx, eax
  01DC41  89 d8                    mov     eax, ebx
  01DC43  e8 f4 55 00 00           call    chdir_; chdir
  01DC48  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01DC4B  74 c7                    jz      short loc_1DC14
  01DC4D  80 3a 00                 cmp     byte ptr [edx], 0
  01DC50  75 e2                    jnz     short loc_1DC34
  01DC52  ba 01 00 00 00           mov     edx, 1
  01DC57  89 d0                    mov     eax, edx
  01DC59  83 c4 0c                 add     esp, 0Ch
  01DC5C  5e                       pop     esi
  01DC5D  5a                       pop     edx
  01DC5E  59                       pop     ecx
  01DC5F  5b                       pop     ebx
  01DC60  c3                       retn
  01DC61  8d 40 00                 lea     eax, [eax+0]

ChangeDrive_:  ; 1DC64
  01DC64  53                       push    ebx
  01DC65  52                       push    edx
  01DC66  83 ec 08                 sub     esp, 8
  01DC69  8a 00                    mov     al, [eax]
  01DC6B  25 ff 00 00 00           and     eax, 0FFh
  01DC70  e8 13 4f 00 00           call    _toupper_; toupper
  01DC75  8d 58 c0                 lea     ebx, [eax-40h]
  01DC78  8d 54 24 04              lea     edx, [esp+10h+var_C]
  01DC7C  89 d8                    mov     eax, ebx
  01DC7E  e8 ed 55 00 00           call    _dos_setdrive_; drive386
  01DC83  89 e0                    mov     eax, esp
  01DC85  e8 d2 55 00 00           call    _dos_getdrive_; drive386
  01DC8A  3b 1c 24                 cmp     ebx, [esp+10h+var_10]
  01DC8D  0f 94 c0                 setz    al
  01DC90  25 ff 00 00 00           and     eax, 0FFh
  01DC95  83 c4 08                 add     esp, 8
  01DC98  5a                       pop     edx
  01DC99  5b                       pop     ebx
  01DC9A  c3                       retn
  01DC9B  90                       nop

OpenSoftwareError_:  ; 1DC9C
  01DC9C  53                       push    ebx
  01DC9D  52                       push    edx
  01DC9E  83 3d 1c 2d 04 00 00     cmp     _SoftwareErrorStarted, 0; P:\LIBMACT\file_lib.c
  01DCA5  75 22                    jnz     short loc_1DCC9
  01DCA7  ba 01 00 00 00           mov     edx, 1
  01DCAC  b8 f4 11 04 00           mov     eax, (offset aAierrorTxt+2); "ERROR.TXT"
  01DCB1  bb 01 00 00 00           mov     ebx, 1
  01DCB6  e8 c5 f9 ff ff           call    SafeOpenWrite_; P:\LIBMACT\file_lib.c
  01DCBB  a3 20 2d 04 00           mov     _SoftwareErrorHandle, eax; P:\LIBMACT\file_lib.c
  01DCC0  89 1d 1c 2d 04 00        mov     _SoftwareErrorStarted, ebx; P:\LIBMACT\file_lib.c
  01DCC6  5a                       pop     edx
  01DCC7  5b                       pop     ebx
  01DCC8  c3                       retn
  01DCC9  ba 01 00 00 00           mov     edx, 1
  01DCCE  b8 f4 11 04 00           mov     eax, (offset aAierrorTxt+2); "ERROR.TXT"
  01DCD3  e8 24 fa ff ff           call    SafeOpenAppend_; P:\LIBMACT\file_lib.c
  01DCD8  a3 20 2d 04 00           mov     _SoftwareErrorHandle, eax; P:\LIBMACT\file_lib.c
  01DCDD  5a                       pop     edx
  01DCDE  5b                       pop     ebx
  01DCDF  c3                       retn

CloseSoftwareError_:  ; 1DCE0
  01DCE0  a1 20 2d 04 00           mov     eax, _SoftwareErrorHandle; P:\LIBMACT\file_lib.c
  01DCE5  8d 40 00                 lea     eax, [eax+0]

SafeClose_:  ; 1DCE8
  01DCE8  53                       push    ebx
  01DCE9  51                       push    ecx
  01DCEA  52                       push    edx
  01DCEB  89 c2                    mov     edx, eax
  01DCED  e8 92 55 00 00           call    close_; close
  01DCF2  8d 1c 95 00 00 00 00     lea     ebx, ds:0[edx*4]
  01DCF9  85 c0                    test    eax, eax
  01DCFB  0f 84 4c fa ff ff        jz      loc_1D74D
  01DD01  83 fa 14                 cmp     edx, 14h
  01DD04  0f 8d 32 fa ff ff        jge     loc_1D73C
  01DD0A  8b 8b cc 2c 04 00        mov     ecx, _FileNames[ebx]; P:\LIBMACT\file_lib.c
  01DD10  51                       push    ecx
  01DD11  68 f8 10 04 00           push    (offset aUnableToCloseF_0+1); "Unable to close file %s\n"
  01DD16  e8 19 df ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01DD1B  83 c4 08                 add     esp, 8
  01DD1E  5a                       pop     edx
  01DD1F  59                       pop     ecx
  01DD20  5b                       pop     ebx
  01DD21  c3                       retn
  01DD22  8b c0                    mov     eax, eax

SoftwareError_:  ; 1DD24
  01DD24  53                       push    ebx
  01DD25  51                       push    ecx
  01DD26  52                       push    edx
  01DD27  57                       push    edi
  01DD28  81 ec 94 01 00 00        sub     esp, 194h
  01DD2E  8d 84 24 ac 01 00 00     lea     eax, [esp+1A4h+arg_4]
  01DD35  8d 9c 24 90 01 00 00     lea     ebx, [esp+1A4h+var_14]
  01DD3C  8b 94 24 a8 01 00 00     mov     edx, [esp+1A4h+arg_0]
  01DD43  89 84 24 90 01 00 00     mov     [esp+1A4h+var_14], eax
  01DD4A  89 e0                    mov     eax, esp
  01DD4C  e8 62 42 00 00           call    vsprintf_; vsprintf
  01DD51  31 d2                    xor     edx, edx
  01DD53  89 e7                    mov     edi, esp
  01DD55  89 94 24 90 01 00 00     mov     [esp+1A4h+var_14], edx
  01DD5C  e8 3b ff ff ff           call    OpenSoftwareError_; P:\LIBMACT\file_lib.c
  01DD61  29 c9                    sub     ecx, ecx
  01DD63  49                       dec     ecx
  01DD64  31 c0                    xor     eax, eax
  01DD66  f2 ae                    repne scasb
  01DD68  f7 d1                    not     ecx
  01DD6A  49                       dec     ecx
  01DD6B  89 e2                    mov     edx, esp
  01DD6D  a1 20 2d 04 00           mov     eax, _SoftwareErrorHandle; P:\LIBMACT\file_lib.c
  01DD72  89 cb                    mov     ebx, ecx
  01DD74  e8 7f fa ff ff           call    SafeWrite_; P:\LIBMACT\file_lib.c
  01DD79  a1 20 2d 04 00           mov     eax, _SoftwareErrorHandle; P:\LIBMACT\file_lib.c
  01DD7E  e8 65 ff ff ff           call    SafeClose_; P:\LIBMACT\file_lib.c
  01DD83  81 c4 94 01 00 00        add     esp, 194h
  01DD89  5f                       pop     edi
  01DD8A  5a                       pop     edx
  01DD8B  59                       pop     ecx
  01DD8C  5b                       pop     ebx
  01DD8D  c3                       retn
  01DD8E  00 00                    align 10h
