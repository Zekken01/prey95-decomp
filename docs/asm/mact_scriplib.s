
SCRIPT_New_:  ; 210B0
  0210B0  53                       push    ebx
  0210B1  52                       push    edx
  0210B2  8b 15 80 2d 04 00        mov     edx, _scriptlibrarycalled; P:\LIBMACT\scriplib.c
  0210B8  85 d2                    test    edx, edx
  0210BA  75 1a                    jnz     short loc_210D6
  0210BC  bb 01 00 00 00           mov     ebx, 1
  0210C1  b8 50 49 0e 00           mov     eax, offset _scriptfiles; P:\LIBMACT\scriplib.c
  0210C6  89 1d 80 2d 04 00        mov     _scriptlibrarycalled, ebx; P:\LIBMACT\scriplib.c
  0210CC  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  0210D1  e8 3a ab ff ff           call    memset_; set386
  0210D6  31 db                    xor     ebx, ebx
  0210D8  31 d2                    xor     edx, edx
  0210DA  83 ba 50 49 0e 00 00     cmp     _scriptfiles[edx], 0; P:\LIBMACT\scriplib.c
  0210E1  75 15                    jnz     short loc_210F8
  0210E3  b8 8c 00 00 00           mov     eax, 8Ch
  0210E8  e8 67 ae ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0210ED  89 82 50 49 0e 00        mov     _scriptfiles[edx], eax; P:\LIBMACT\scriplib.c
  0210F3  89 d8                    mov     eax, ebx
  0210F5  5a                       pop     edx
  0210F6  5b                       pop     ebx
  0210F7  c3                       retn
  0210F8  83 c2 04                 add     edx, 4
  0210FB  43                       inc     ebx
  0210FC  83 fa 50                 cmp     edx, 50h ; 'P'
  0210FF  7c d9                    jl      short loc_210DA
  021101  68 9c 1c 04 00           push    offset aScriptNewNoFre; "SCRIPT_New: No free script file slots a"...
  021106  e8 29 ab ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02110B  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  021110  83 c4 04                 add     esp, 4
  021113  5a                       pop     edx
  021114  5b                       pop     ebx
  021115  c3                       retn
  021116  8b c0                    mov     eax, eax

SCRIPT_Delete_:  ; 21118
  021118  53                       push    ebx
  021119  51                       push    ecx
  02111A  52                       push    edx
  02111B  8d 14 85 00 00 00 00     lea     edx, ds:0[eax*4]
  021122  8b 9a 50 49 0e 00        mov     ebx, _scriptfiles[edx]; P:\LIBMACT\scriplib.c
  021128  85 db                    test    ebx, ebx
  02112A  74 0f                    jz      short loc_2113B
  02112C  89 d8                    mov     eax, ebx
  02112E  31 c9                    xor     ecx, ecx
  021130  e8 67 ae ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  021135  89 8a 50 49 0e 00        mov     _scriptfiles[edx], ecx; P:\LIBMACT\scriplib.c
  02113B  5a                       pop     edx
  02113C  59                       pop     ecx
  02113D  5b                       pop     ebx
  02113E  c3                       retn
  02113F  90                       nop

SCRIPT_Init_:  ; 21140
  021140  53                       push    ebx
  021141  56                       push    esi
  021142  57                       push    edi
  021143  89 c6                    mov     esi, eax
  021145  e8 66 ff ff ff           call    SCRIPT_New_; P:\LIBMACT\scriplib.c
  02114A  89 c3                    mov     ebx, eax
  02114C  b8 14 00 00 00           mov     eax, 14h
  021151  e8 fe ad ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021156  8b 3c 9d 50 49 0e 00     mov     edi, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  02115D  89 07                    mov     [edi], eax
  02115F  8b 04 9d 50 49 0e 00     mov     eax, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  021166  8b 00                    mov     eax, [eax]
  021168  89 40 10                 mov     [eax+10h], eax
  02116B  8b 04 9d 50 49 0e 00     mov     eax, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  021172  8b 00                    mov     eax, [eax]
  021174  89 40 0c                 mov     [eax+0Ch], eax
  021177  b8 10 00 00 00           mov     eax, 10h
  02117C  e8 d3 ad ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021181  8b 3c 9d 50 49 0e 00     mov     edi, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  021188  89 47 08                 mov     [edi+8], eax
  02118B  8b 04 9d 50 49 0e 00     mov     eax, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  021192  8b 40 08                 mov     eax, [eax+8]
  021195  89 40 0c                 mov     [eax+0Ch], eax
  021198  8b 04 9d 50 49 0e 00     mov     eax, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  02119F  8b 40 08                 mov     eax, [eax+8]
  0211A2  89 40 08                 mov     [eax+8], eax
  0211A5  8b 04 9d 50 49 0e 00     mov     eax, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  0211AC  c7 40 04 00 00 00 00     mov     dword ptr [eax+4], 0
  0211B3  8b 3c 9d 50 49 0e 00     mov     edi, _scriptfiles[ebx*4]; P:\LIBMACT\scriplib.c
  0211BA  83 c7 0c                 add     edi, 0Ch
  0211BD  57                       push    edi
  0211BE  8a 06                    mov     al, [esi]
  0211C0  88 07                    mov     [edi], al
  0211C2  3c 00                    cmp     al, 0
  0211C4  74 10                    jz      short loc_211D6
  0211C6  8a 46 01                 mov     al, [esi+1]
  0211C9  83 c6 02                 add     esi, 2
  0211CC  88 47 01                 mov     [edi+1], al
  0211CF  83 c7 02                 add     edi, 2
  0211D2  3c 00                    cmp     al, 0
  0211D4  75 e8                    jnz     short loc_211BE
  0211D6  5f                       pop     edi
  0211D7  89 d8                    mov     eax, ebx
  0211D9  5f                       pop     edi
  0211DA  5e                       pop     esi
  0211DB  5b                       pop     ebx
  0211DC  c3                       retn
  0211DD  8d 40 00                 lea     eax, [eax+0]

SCRIPT_FreeSection_:  ; 211E0
  0211E0  53                       push    ebx
  0211E1  51                       push    ecx
  0211E2  52                       push    edx
  0211E3  56                       push    esi
  0211E4  89 c6                    mov     esi, eax
  0211E6  8b 40 04                 mov     eax, [eax+4]
  0211E9  8b 58 08                 mov     ebx, [eax+8]
  0211EC  39 c3                    cmp     ebx, eax
  0211EE  74 37                    jz      short loc_21227
  0211F0  89 da                    mov     edx, ebx
  0211F2  8b 02                    mov     eax, [edx]
  0211F4  8b 5b 08                 mov     ebx, [ebx+8]
  0211F7  e8 a0 ad ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0211FC  8b 42 04                 mov     eax, [edx+4]
  0211FF  e8 98 ad ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  021204  8b 4a 0c                 mov     ecx, [edx+0Ch]
  021207  8b 42 08                 mov     eax, [edx+8]
  02120A  89 41 08                 mov     [ecx+8], eax
  02120D  89 c1                    mov     ecx, eax
  02120F  8b 42 0c                 mov     eax, [edx+0Ch]
  021212  89 41 0c                 mov     [ecx+0Ch], eax
  021215  89 52 08                 mov     [edx+8], edx
  021218  89 d0                    mov     eax, edx
  02121A  89 52 0c                 mov     [edx+0Ch], edx
  02121D  e8 7a ad ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  021222  3b 5e 04                 cmp     ebx, [esi+4]
  021225  75 c9                    jnz     short loc_211F0
  021227  8b 46 04                 mov     eax, [esi+4]
  02122A  e8 6d ad ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  02122F  8b 06                    mov     eax, [esi]
  021231  e8 66 ad ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  021236  c7 46 04 00 00 00 00     mov     dword ptr [esi+4], 0
  02123D  5e                       pop     esi
  02123E  5a                       pop     edx
  02123F  59                       pop     ecx
  021240  5b                       pop     ebx
  021241  c3                       retn
  021242  8b c0                    mov     eax, eax

SCRIPT_Free_:  ; 21244
  021244  53                       push    ebx
  021245  51                       push    ecx
  021246  52                       push    edx
  021247  56                       push    esi
  021248  57                       push    edi
  021249  55                       push    ebp
  02124A  89 c7                    mov     edi, eax
  02124C  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021254  75 0d                    jnz     short loc_21263
  021256  68 d0 1c 04 00           push    (offset aScriptFreeNotA+3); "SCRIPT_Free not a valid scripthandle\n"
  02125B  e8 d4 a9 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021260  83 c4 04                 add     esp, 4
  021263  8d 34 bd 00 00 00 00     lea     esi, ds:0[edi*4]
  02126A  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021270  8b 18                    mov     ebx, [eax]
  021272  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  021275  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  02127B  3b 18                    cmp     ebx, [eax]
  02127D  74 2c                    jz      short loc_212AB
  02127F  89 da                    mov     edx, ebx
  021281  89 d0                    mov     eax, edx
  021283  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  021286  e8 55 ff ff ff           call    SCRIPT_FreeSection_; P:\LIBMACT\scriplib.c
  02128B  8b 4a 10                 mov     ecx, [edx+10h]
  02128E  8b 42 0c                 mov     eax, [edx+0Ch]
  021291  89 41 0c                 mov     [ecx+0Ch], eax
  021294  89 c1                    mov     ecx, eax
  021296  8b 42 10                 mov     eax, [edx+10h]
  021299  89 41 10                 mov     [ecx+10h], eax
  02129C  89 52 0c                 mov     [edx+0Ch], edx
  02129F  89 d0                    mov     eax, edx
  0212A1  89 52 10                 mov     [edx+10h], edx
  0212A4  e8 f3 ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0212A9  eb ca                    jmp     short loc_21275
  0212AB  8b 58 08                 mov     ebx, [eax+8]
  0212AE  8d 34 bd 00 00 00 00     lea     esi, ds:0[edi*4]
  0212B5  8b 5b 08                 mov     ebx, [ebx+8]
  0212B8  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  0212BE  8b 78 08                 mov     edi, [eax+8]
  0212C1  39 fb                    cmp     ebx, edi
  0212C3  74 31                    jz      short loc_212F6
  0212C5  8b 0b                    mov     ecx, [ebx]
  0212C7  89 da                    mov     edx, ebx
  0212C9  85 c9                    test    ecx, ecx
  0212CB  75 08                    jnz     short loc_212D5
  0212CD  8b 43 04                 mov     eax, [ebx+4]
  0212D0  e8 c7 ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0212D5  8b 42 0c                 mov     eax, [edx+0Ch]
  0212D8  8b 4a 08                 mov     ecx, [edx+8]
  0212DB  8b 5b 08                 mov     ebx, [ebx+8]
  0212DE  89 48 08                 mov     [eax+8], ecx
  0212E1  8b 42 0c                 mov     eax, [edx+0Ch]
  0212E4  89 41 0c                 mov     [ecx+0Ch], eax
  0212E7  89 52 08                 mov     [edx+8], edx
  0212EA  89 d0                    mov     eax, edx
  0212EC  89 52 0c                 mov     [edx+0Ch], edx
  0212EF  e8 a8 ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0212F4  eb c2                    jmp     short loc_212B8
  0212F6  89 f8                    mov     eax, edi
  0212F8  e8 9f ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0212FD  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021303  8b 00                    mov     eax, [eax]
  021305  e8 92 ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  02130A  8b ae 50 49 0e 00        mov     ebp, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021310  85 ed                    test    ebp, ebp
  021312  74 0f                    jz      short loc_21323
  021314  89 e8                    mov     eax, ebp
  021316  e8 81 ac ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  02131B  31 c0                    xor     eax, eax
  02131D  89 86 50 49 0e 00        mov     _scriptfiles[esi], eax; P:\LIBMACT\scriplib.c
  021323  5d                       pop     ebp
  021324  5f                       pop     edi
  021325  5e                       pop     esi
  021326  5a                       pop     edx
  021327  59                       pop     ecx
  021328  5b                       pop     ebx
  021329  c3                       retn
  02132A  8b c0                    mov     eax, eax

SCRIPT_Parse_:  ; 2132C
  02132C  51                       push    ecx
  02132D  56                       push    esi
  02132E  89 d9                    mov     ecx, ebx
  021330  e8 cb ec ff ff           call    TOKEN_Parse_; P:\LIBMACT\tokenlib.c
  021335  89 c2                    mov     edx, eax
  021337  89 c3                    mov     ebx, eax
  021339  89 c8                    mov     eax, ecx
  02133B  e8 00 fe ff ff           call    SCRIPT_Init_; P:\LIBMACT\scriplib.c
  021340  89 c1                    mov     ecx, eax
  021342  89 d0                    mov     eax, edx
  021344  31 f6                    xor     esi, esi
  021346  e8 51 e5 ff ff           call    TOKEN_Reset_; P:\LIBMACT\tokenlib.c
  02134B  ba 01 00 00 00           mov     edx, 1
  021350  89 d8                    mov     eax, ebx
  021352  e8 e5 e7 ff ff           call    TOKEN_CommentAvailable_; P:\LIBMACT\tokenlib.c
  021357  85 c0                    test    eax, eax
  021359  75 07                    jnz     short loc_21362
  02135B  be 01 00 00 00           mov     esi, 1
  021360  eb 13                    jmp     short loc_21375
  021362  89 d8                    mov     eax, ebx
  021364  ba 30 48 0e 00           mov     edx, offset _token; P:\LIBMACT\tokenlib.c
  021369  e8 f2 e9 ff ff           call    TOKEN_GetRaw_; P:\LIBMACT\tokenlib.c
  02136E  89 c8                    mov     eax, ecx
  021370  e8 b7 04 00 00           call    SCRIPT_DecodeToken_; P:\LIBMACT\scriplib.c
  021375  85 f6                    test    esi, esi
  021377  74 d2                    jz      short loc_2134B
  021379  89 d8                    mov     eax, ebx
  02137B  e8 40 ec ff ff           call    TOKEN_Free_; P:\LIBMACT\tokenlib.c
  021380  89 c8                    mov     eax, ecx
  021382  5e                       pop     esi
  021383  59                       pop     ecx
  021384  c3                       retn
  021385  8d 40 00                 lea     eax, [eax+0]

SCRIPT_Load_:  ; 21388
  021388  53                       push    ebx
  021389  52                       push    edx
  02138A  83 ec 04                 sub     esp, 4
  02138D  89 c3                    mov     ebx, eax
  02138F  e8 d8 c3 ff ff           call    SafeFileExists_; P:\LIBMACT\file_lib.c
  021394  85 c0                    test    eax, eax
  021396  74 1f                    jz      short loc_213B7
  021398  89 e2                    mov     edx, esp
  02139A  89 d8                    mov     eax, ebx
  02139C  e8 c7 c4 ff ff           call    LoadFile_; P:\LIBMACT\file_lib.c
  0213A1  89 c2                    mov     edx, eax
  0213A3  8b 04 24                 mov     eax, [esp+0Ch+var_C]
  0213A6  e8 81 ff ff ff           call    SCRIPT_Parse_; P:\LIBMACT\scriplib.c
  0213AB  89 c2                    mov     edx, eax
  0213AD  8b 04 24                 mov     eax, [esp+0Ch+var_C]
  0213B0  e8 e7 ab ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0213B5  eb 09                    jmp     short loc_213C0
  0213B7  89 d8                    mov     eax, ebx
  0213B9  e8 82 fd ff ff           call    SCRIPT_Init_; P:\LIBMACT\scriplib.c
  0213BE  89 c2                    mov     edx, eax
  0213C0  89 d0                    mov     eax, edx
  0213C2  83 c4 04                 add     esp, 4
  0213C5  5a                       pop     edx
  0213C6  5b                       pop     ebx
  0213C7  c3                       retn

SafeWriteString_:  ; 213C8
  0213C8  53                       push    ebx
  0213C9  51                       push    ecx
  0213CA  56                       push    esi
  0213CB  57                       push    edi
  0213CC  89 c6                    mov     esi, eax
  0213CE  89 d7                    mov     edi, edx
  0213D0  29 c9                    sub     ecx, ecx
  0213D2  49                       dec     ecx
  0213D3  31 c0                    xor     eax, eax
  0213D5  f2 ae                    repne scasb
  0213D7  f7 d1                    not     ecx
  0213D9  49                       dec     ecx
  0213DA  89 cb                    mov     ebx, ecx
  0213DC  89 f0                    mov     eax, esi
  0213DE  e8 15 c4 ff ff           call    SafeWrite_; P:\LIBMACT\file_lib.c
  0213E3  5f                       pop     edi
  0213E4  5e                       pop     esi
  0213E5  59                       pop     ecx
  0213E6  5b                       pop     ebx
  0213E7  c3                       retn

SCRIPT_Save_:  ; 213E8
  0213E8  53                       push    ebx
  0213E9  51                       push    ecx
  0213EA  56                       push    esi
  0213EB  57                       push    edi
  0213EC  55                       push    ebp
  0213ED  81 ec a4 00 00 00        sub     esp, 0A4h
  0213F3  89 c3                    mov     ebx, eax
  0213F5  89 d6                    mov     esi, edx
  0213F7  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  0213FF  75 0d                    jnz     short loc_2140E
  021401  68 f8 1c 04 00           push    (offset aLiscriptSaveNo+2); "SCRIPT_Save not a valid scripthandle\n"
  021406  e8 29 a8 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02140B  83 c4 04                 add     esp, 4
  02140E  ba 01 00 00 00           mov     edx, 1
  021413  89 f0                    mov     eax, esi
  021415  e8 66 c2 ff ff           call    SafeOpenWrite_; P:\LIBMACT\file_lib.c
  02141A  c1 e3 02                 shl     ebx, 2
  02141D  89 c5                    mov     ebp, eax
  02141F  8b 83 50 49 0e 00        mov     eax, _scriptfiles[ebx]; P:\LIBMACT\scriplib.c
  021425  8b 70 08                 mov     esi, [eax+8]
  021428  89 9c 24 a0 00 00 00     mov     [esp+0B8h+var_18], ebx
  02142F  8b 76 08                 mov     esi, [esi+8]
  021432  8b 84 24 a0 00 00 00     mov     eax, [esp+0B8h+var_18]
  021439  8b 80 50 49 0e 00        mov     eax, _scriptfiles[eax]; P:\LIBMACT\scriplib.c
  02143F  3b 70 08                 cmp     esi, [eax+8]
  021442  0f 84 7f 00 00 00        jz      loc_214C7
  021448  8b 06                    mov     eax, [esi]
  02144A  83 f8 01                 cmp     eax, 1
  02144D  72 09                    jb      short loc_21458
  02144F  76 27                    jbe     short loc_21478
  021451  83 f8 02                 cmp     eax, 2
  021454  74 35                    jz      short loc_2148B
  021456  eb d7                    jmp     short loc_2142F
  021458  85 c0                    test    eax, eax
  02145A  75 d3                    jnz     short loc_2142F
  02145C  6a 0a                    push    0Ah
  02145E  8b 5e 04                 mov     ebx, [esi+4]
  021461  53                       push    ebx
  021462  6a 3b                    push    3Bh ; ';'
  021464  68 20 1d 04 00           push    (offset aEtCSC+2); "%c%s%c"
  021469  8d 44 24 10              lea     eax, [esp+0C8h+var_B8]
  02146D  50                       push    eax
  02146E  e8 a8 dc ff ff           call    sprintf_; sprintf
  021473  83 c4 14                 add     esp, 14h
  021476  eb 33                    jmp     short loc_214AB
  021478  6a 0a                    push    0Ah
  02147A  8b 46 04                 mov     eax, [esi+4]
  02147D  6a 5d                    push    5Dh ; ']'
  02147F  8b 10                    mov     edx, [eax]
  021481  52                       push    edx
  021482  6a 5b                    push    5Bh ; '['
  021484  68 28 1d 04 00           push    (offset aTCSCC+1); "%c%s%c%c"
  021489  eb 13                    jmp     short loc_2149E
  02148B  8b 46 04                 mov     eax, [esi+4]
  02148E  6a 0a                    push    0Ah
  021490  8b 48 04                 mov     ecx, [eax+4]
  021493  51                       push    ecx
  021494  6a 3d                    push    3Dh ; '='
  021496  8b 38                    mov     edi, [eax]
  021498  57                       push    edi
  021499  68 34 1d 04 00           push    (offset aAndSCSC+3); "%s %c %s%c"
  02149E  8d 44 24 14              lea     eax, [esp+0CCh+var_B8]
  0214A2  50                       push    eax
  0214A3  e8 73 dc ff ff           call    sprintf_; sprintf
  0214A8  83 c4 18                 add     esp, 18h
  0214AB  89 e7                    mov     edi, esp
  0214AD  89 e2                    mov     edx, esp
  0214AF  29 c9                    sub     ecx, ecx
  0214B1  49                       dec     ecx
  0214B2  31 c0                    xor     eax, eax
  0214B4  f2 ae                    repne scasb
  0214B6  f7 d1                    not     ecx
  0214B8  49                       dec     ecx
  0214B9  89 cb                    mov     ebx, ecx
  0214BB  89 e8                    mov     eax, ebp
  0214BD  e8 36 c3 ff ff           call    SafeWrite_; P:\LIBMACT\file_lib.c
  0214C2  e9 68 ff ff ff           jmp     loc_2142F
  0214C7  89 e8                    mov     eax, ebp
  0214C9  e8 1a c8 ff ff           call    SafeClose_; P:\LIBMACT\file_lib.c
  0214CE  81 c4 a4 00 00 00        add     esp, 0A4h
  0214D4  5d                       pop     ebp
  0214D5  5f                       pop     edi
  0214D6  5e                       pop     esi
  0214D7  59                       pop     ecx
  0214D8  5b                       pop     ebx
  0214D9  c3                       retn
  0214DA  8b c0                    mov     eax, eax

SCRIPT_AddLine_:  ; 214DC
  0214DC  51                       push    ecx
  0214DD  89 c1                    mov     ecx, eax
  0214DF  b8 10 00 00 00           mov     eax, 10h
  0214E4  e8 6b aa ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0214E9  89 10                    mov     [eax], edx
  0214EB  89 58 04                 mov     [eax+4], ebx
  0214EE  89 48 08                 mov     [eax+8], ecx
  0214F1  8b 51 0c                 mov     edx, [ecx+0Ch]
  0214F4  89 50 0c                 mov     [eax+0Ch], edx
  0214F7  89 42 08                 mov     [edx+8], eax
  0214FA  89 41 0c                 mov     [ecx+0Ch], eax
  0214FD  59                       pop     ecx
  0214FE  c3                       retn
  0214FF  90                       nop

SCRIPT_SectionExists_:  ; 21500
  021500  53                       push    ebx
  021501  51                       push    ecx; s2
  021502  56                       push    esi; s1
  021503  89 c3                    mov     ebx, eax
  021505  89 d1                    mov     ecx, edx
  021507  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  02150F  75 0d                    jnz     short loc_2151E
  021511  68 40 1d 04 00           push    (offset aScriptSectione+1); "SCRIPT_SectionExists not a valid script"...
  021516  e8 19 a7 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02151B  83 c4 04                 add     esp, 4
  02151E  8d 34 9d 00 00 00 00     lea     esi, ds:0[ebx*4]
  021525  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  02152B  8b 18                    mov     ebx, [eax]
  02152D  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  021530  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021536  3b 18                    cmp     ebx, [eax]
  021538  74 13                    jz      short loc_2154D
  02153A  89 c8                    mov     eax, ecx
  02153C  8b 13                    mov     edx, [ebx]
  02153E  e8 c3 0a 00 00           call    strcmpi_; stricmp
  021543  85 c0                    test    eax, eax
  021545  75 e6                    jnz     short loc_2152D
  021547  89 d8                    mov     eax, ebx
  021549  5e                       pop     esi
  02154A  59                       pop     ecx
  02154B  5b                       pop     ebx
  02154C  c3                       retn
  02154D  31 c0                    xor     eax, eax
  02154F  5e                       pop     esi
  021550  59                       pop     ecx
  021551  5b                       pop     ebx
  021552  c3                       retn
  021553  90                       nop

SCRIPT_AddSection_:  ; 21554

SCRIPT_PutSection_:  ; 21554
  021554  53                       push    ebx
  021555  51                       push    ecx
  021556  56                       push    esi
  021557  57                       push    edi
  021558  55                       push    ebp
  021559  83 ec 04                 sub     esp, 4
  02155C  89 c5                    mov     ebp, eax
  02155E  89 d3                    mov     ebx, edx
  021560  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021568  75 0d                    jnz     short loc_21577
  02156A  68 70 1d 04 00           push    (offset aPscriptAddsect+1); "SCRIPT_AddSection not a valid scripthan"...
  02156F  e8 c0 a6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021574  83 c4 04                 add     esp, 4
  021577  89 da                    mov     edx, ebx
  021579  89 e8                    mov     eax, ebp
  02157B  e8 80 ff ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021580  85 c0                    test    eax, eax
  021582  0f 85 bf 00 00 00        jnz     loc_21647
  021588  b8 14 00 00 00           mov     eax, 14h
  02158D  e8 c2 a9 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021592  89 c2                    mov     edx, eax
  021594  8d 04 ad 00 00 00 00     lea     eax, ds:0[ebp*4]
  02159B  89 04 24                 mov     [esp+18h+var_18], eax
  02159E  8b 80 50 49 0e 00        mov     eax, _scriptfiles[eax]; P:\LIBMACT\scriplib.c
  0215A4  8b 00                    mov     eax, [eax]
  0215A6  89 42 0c                 mov     [edx+0Ch], eax
  0215A9  8b 04 24                 mov     eax, [esp+18h+var_18]
  0215AC  8b 80 50 49 0e 00        mov     eax, _scriptfiles[eax]; P:\LIBMACT\scriplib.c
  0215B2  8b 00                    mov     eax, [eax]
  0215B4  8b 40 10                 mov     eax, [eax+10h]
  0215B7  89 42 10                 mov     [edx+10h], eax
  0215BA  8b 04 24                 mov     eax, [esp+18h+var_18]
  0215BD  8b 80 50 49 0e 00        mov     eax, _scriptfiles[eax]; P:\LIBMACT\scriplib.c
  0215C3  8b 00                    mov     eax, [eax]
  0215C5  8b 40 10                 mov     eax, [eax+10h]
  0215C8  89 50 0c                 mov     [eax+0Ch], edx
  0215CB  8b 04 24                 mov     eax, [esp+18h+var_18]
  0215CE  8b 80 50 49 0e 00        mov     eax, _scriptfiles[eax]; P:\LIBMACT\scriplib.c
  0215D4  8b 00                    mov     eax, [eax]
  0215D6  89 df                    mov     edi, ebx
  0215D8  89 50 10                 mov     [eax+10h], edx
  0215DB  29 c9                    sub     ecx, ecx
  0215DD  49                       dec     ecx
  0215DE  31 c0                    xor     eax, eax
  0215E0  f2 ae                    repne scasb
  0215E2  f7 d1                    not     ecx
  0215E4  49                       dec     ecx
  0215E5  41                       inc     ecx
  0215E6  89 c8                    mov     eax, ecx
  0215E8  89 de                    mov     esi, ebx
  0215EA  e8 65 a9 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0215EF  89 c7                    mov     edi, eax
  0215F1  89 02                    mov     [edx], eax
  0215F3  57                       push    edi
  0215F4  89 c8                    mov     eax, ecx
  0215F6  c1 e9 02                 shr     ecx, 2
  0215F9  f2 a5                    repne movsd
  0215FB  8a c8                    mov     cl, al
  0215FD  80 e1 03                 and     cl, 3
  021600  f2 a4                    repne movsb
  021602  5f                       pop     edi
  021603  8b 0c 24                 mov     ecx, [esp+18h+var_18]
  021606  8b 89 50 49 0e 00        mov     ecx, _scriptfiles[ecx]; P:\LIBMACT\scriplib.c
  02160C  b8 10 00 00 00           mov     eax, 10h
  021611  8b 49 08                 mov     ecx, [ecx+8]
  021614  e8 3b a9 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021619  c7 00 01 00 00 00        mov     dword ptr [eax], 1
  02161F  89 50 04                 mov     [eax+4], edx
  021622  89 48 08                 mov     [eax+8], ecx
  021625  8b 79 0c                 mov     edi, [ecx+0Ch]
  021628  89 78 0c                 mov     [eax+0Ch], edi
  02162B  89 47 08                 mov     [edi+8], eax
  02162E  89 41 0c                 mov     [ecx+0Ch], eax
  021631  89 42 08                 mov     [edx+8], eax
  021634  b8 10 00 00 00           mov     eax, 10h
  021639  e8 16 a9 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  02163E  89 42 04                 mov     [edx+4], eax
  021641  89 40 0c                 mov     [eax+0Ch], eax
  021644  89 40 08                 mov     [eax+8], eax
  021647  89 da                    mov     edx, ebx
  021649  89 e8                    mov     eax, ebp
  02164B  e8 b0 fe ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021650  8b 14 ad 50 49 0e 00     mov     edx, _scriptfiles[ebp*4]; P:\LIBMACT\scriplib.c
  021657  89 42 04                 mov     [edx+4], eax
  02165A  83 c4 04                 add     esp, 4
  02165D  5d                       pop     ebp
  02165E  5f                       pop     edi
  02165F  5e                       pop     esi
  021660  59                       pop     ecx
  021661  5b                       pop     ebx
  021662  c3                       retn
  021663  90                       nop

SCRIPT_EntryExists_:  ; 21664
  021664  53                       push    ebx
  021665  51                       push    ecx; s2
  021666  56                       push    esi; s1
  021667  89 c6                    mov     esi, eax
  021669  89 d1                    mov     ecx, edx
  02166B  8b 40 04                 mov     eax, [eax+4]
  02166E  8b 58 08                 mov     ebx, [eax+8]
  021671  39 c3                    cmp     ebx, eax
  021673  74 1b                    jz      short loc_21690
  021675  89 c8                    mov     eax, ecx
  021677  8b 13                    mov     edx, [ebx]
  021679  e8 88 09 00 00           call    strcmpi_; stricmp
  02167E  85 c0                    test    eax, eax
  021680  75 06                    jnz     short loc_21688
  021682  89 d8                    mov     eax, ebx
  021684  5e                       pop     esi
  021685  59                       pop     ecx
  021686  5b                       pop     ebx
  021687  c3                       retn
  021688  8b 5b 08                 mov     ebx, [ebx+8]
  02168B  3b 5e 04                 cmp     ebx, [esi+4]
  02168E  75 e5                    jnz     short loc_21675
  021690  31 c0                    xor     eax, eax
  021692  5e                       pop     esi
  021693  59                       pop     ecx
  021694  5b                       pop     ebx
  021695  c3                       retn
  021696  8b c0                    mov     eax, eax

SCRIPT_AddEntry_:  ; 21698

SCRIPT_PutRaw_:  ; 21698
  021698  56                       push    esi
  021699  57                       push    edi
  02169A  55                       push    ebp
  02169B  83 ec 0c                 sub     esp, 0Ch
  02169E  89 c6                    mov     esi, eax
  0216A0  89 d7                    mov     edi, edx
  0216A2  89 5c 24 08              mov     [esp+18h+var_10], ebx
  0216A6  89 4c 24 04              mov     [esp+18h+s2], ecx; s2
  0216AA  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  0216B2  75 0d                    jnz     short loc_216C1
  0216B4  68 9c 1d 04 00           push    offset aScriptAddentry; "SCRIPT_AddEntry not a valid scripthandl"...
  0216B9  e8 76 a5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0216BE  83 c4 04                 add     esp, 4
  0216C1  89 fa                    mov     edx, edi
  0216C3  89 f0                    mov     eax, esi
  0216C5  e8 36 fe ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  0216CA  89 c5                    mov     ebp, eax
  0216CC  85 c0                    test    eax, eax
  0216CE  75 14                    jnz     short loc_216E4
  0216D0  89 fa                    mov     edx, edi
  0216D2  89 f0                    mov     eax, esi
  0216D4  e8 7b fe ff ff           call    SCRIPT_PutSection_; P:\LIBMACT\scriplib.c
  0216D9  89 fa                    mov     edx, edi
  0216DB  89 f0                    mov     eax, esi
  0216DD  e8 1e fe ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  0216E2  89 c5                    mov     ebp, eax
  0216E4  8b 45 04                 mov     eax, [ebp+4]
  0216E7  8b 4c 24 08              mov     ecx, [esp+18h+var_10]
  0216EB  8b 58 08                 mov     ebx, [eax+8]
  0216EE  89 ee                    mov     esi, ebp
  0216F0  39 c3                    cmp     ebx, eax
  0216F2  74 19                    jz      short loc_2170D
  0216F4  89 c8                    mov     eax, ecx
  0216F6  8b 13                    mov     edx, [ebx]
  0216F8  e8 09 09 00 00           call    strcmpi_; stricmp
  0216FD  85 c0                    test    eax, eax
  0216FF  75 04                    jnz     short loc_21705
  021701  89 d8                    mov     eax, ebx
  021703  eb 0a                    jmp     short loc_2170F
  021705  8b 5b 08                 mov     ebx, [ebx+8]
  021708  3b 5e 04                 cmp     ebx, [esi+4]
  02170B  75 e7                    jnz     short loc_216F4
  02170D  31 c0                    xor     eax, eax
  02170F  85 c0                    test    eax, eax
  021711  0f 95 c0                 setnz   al
  021714  25 ff 00 00 00           and     eax, 0FFh
  021719  89 04 24                 mov     [esp+18h+s1], eax; s1
  02171C  75 36                    jnz     short loc_21754
  02171E  b8 10 00 00 00           mov     eax, 10h
  021723  e8 2c a8 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021728  8b 5d 04                 mov     ebx, [ebp+4]
  02172B  89 58 08                 mov     [eax+8], ebx
  02172E  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  021731  89 58 0c                 mov     [eax+0Ch], ebx
  021734  8b 5d 04                 mov     ebx, [ebp+4]
  021737  8b 5b 0c                 mov     ebx, [ebx+0Ch]
  02173A  89 43 08                 mov     [ebx+8], eax
  02173D  8b 5d 04                 mov     ebx, [ebp+4]
  021740  89 43 0c                 mov     [ebx+0Ch], eax
  021743  c7 00 00 00 00 00        mov     dword ptr [eax], 0
  021749  89 c2                    mov     edx, eax
  02174B  c7 40 04 00 00 00 00     mov     dword ptr [eax+4], 0
  021752  eb 2d                    jmp     short loc_21781
  021754  8b 45 04                 mov     eax, [ebp+4]
  021757  8b 4c 24 08              mov     ecx, [esp+18h+var_10]
  02175B  8b 58 08                 mov     ebx, [eax+8]
  02175E  89 ee                    mov     esi, ebp
  021760  39 c3                    cmp     ebx, eax
  021762  74 19                    jz      short loc_2177D
  021764  89 c8                    mov     eax, ecx
  021766  8b 13                    mov     edx, [ebx]
  021768  e8 99 08 00 00           call    strcmpi_; stricmp
  02176D  85 c0                    test    eax, eax
  02176F  75 04                    jnz     short loc_21775
  021771  89 d8                    mov     eax, ebx
  021773  eb 0a                    jmp     short loc_2177F
  021775  8b 5b 08                 mov     ebx, [ebx+8]
  021778  3b 5e 04                 cmp     ebx, [esi+4]
  02177B  75 e7                    jnz     short loc_21764
  02177D  31 c0                    xor     eax, eax
  02177F  89 c2                    mov     edx, eax
  021781  83 3a 00                 cmp     dword ptr [edx], 0
  021784  75 2e                    jnz     short loc_217B4
  021786  8b 7c 24 08              mov     edi, [esp+18h+var_10]
  02178A  29 c9                    sub     ecx, ecx
  02178C  49                       dec     ecx
  02178D  31 c0                    xor     eax, eax
  02178F  f2 ae                    repne scasb
  021791  f7 d1                    not     ecx
  021793  49                       dec     ecx
  021794  41                       inc     ecx
  021795  89 c8                    mov     eax, ecx
  021797  8b 74 24 08              mov     esi, [esp+18h+var_10]
  02179B  e8 b4 a7 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0217A0  89 c7                    mov     edi, eax
  0217A2  89 02                    mov     [edx], eax
  0217A4  57                       push    edi
  0217A5  89 c8                    mov     eax, ecx
  0217A7  c1 e9 02                 shr     ecx, 2
  0217AA  f2 a5                    repne movsd
  0217AC  8a c8                    mov     cl, al
  0217AE  80 e1 03                 and     cl, 3
  0217B1  f2 a4                    repne movsb
  0217B3  5f                       pop     edi
  0217B4  8b 4a 04                 mov     ecx, [edx+4]
  0217B7  85 c9                    test    ecx, ecx
  0217B9  74 07                    jz      short loc_217C2
  0217BB  89 c8                    mov     eax, ecx
  0217BD  e8 da a7 ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0217C2  8b 7c 24 04              mov     edi, [esp+18h+s2]
  0217C6  29 c9                    sub     ecx, ecx
  0217C8  49                       dec     ecx
  0217C9  31 c0                    xor     eax, eax
  0217CB  f2 ae                    repne scasb
  0217CD  f7 d1                    not     ecx
  0217CF  49                       dec     ecx
  0217D0  41                       inc     ecx
  0217D1  89 c8                    mov     eax, ecx
  0217D3  8b 74 24 04              mov     esi, [esp+18h+s2]
  0217D7  e8 78 a7 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0217DC  89 c7                    mov     edi, eax
  0217DE  89 42 04                 mov     [edx+4], eax
  0217E1  57                       push    edi
  0217E2  89 c8                    mov     eax, ecx
  0217E4  c1 e9 02                 shr     ecx, 2
  0217E7  f2 a5                    repne movsd
  0217E9  8a c8                    mov     cl, al
  0217EB  80 e1 03                 and     cl, 3
  0217EE  f2 a4                    repne movsb
  0217F0  5f                       pop     edi
  0217F1  83 3c 24 00              cmp     [esp+18h+s1], 0
  0217F5  75 2b                    jnz     short loc_21822
  0217F7  8b 5d 08                 mov     ebx, [ebp+8]
  0217FA  b8 10 00 00 00           mov     eax, 10h
  0217FF  8b 5b 08                 mov     ebx, [ebx+8]
  021802  e8 4d a7 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021807  c7 00 02 00 00 00        mov     dword ptr [eax], 2
  02180D  89 50 04                 mov     [eax+4], edx
  021810  89 58 08                 mov     [eax+8], ebx
  021813  8b 53 0c                 mov     edx, [ebx+0Ch]
  021816  89 50 0c                 mov     [eax+0Ch], edx
  021819  89 42 08                 mov     [edx+8], eax
  02181C  89 43 0c                 mov     [ebx+0Ch], eax
  02181F  89 45 08                 mov     [ebp+8], eax
  021822  83 c4 0c                 add     esp, 0Ch
  021825  5d                       pop     ebp
  021826  5f                       pop     edi
  021827  5e                       pop     esi
  021828  c3                       retn
  021829  8d 40 00                 lea     eax, [eax+0]

SCRIPT_DecodeToken_:  ; 2182C
  02182C  53                       push    ebx
  02182D  51                       push    ecx
  02182E  56                       push    esi
  02182F  57                       push    edi
  021830  55                       push    ebp
  021831  83 ec 04                 sub     esp, 4
  021834  89 c5                    mov     ebp, eax
  021836  31 c0                    xor     eax, eax
  021838  8a 02                    mov     al, [edx]
  02183A  8d 5a 01                 lea     ebx, [edx+1]
  02183D  83 f8 5b                 cmp     eax, 5Bh ; '['
  021840  75 42                    jnz     short loc_21884
  021842  89 da                    mov     edx, ebx
  021844  8d 0c ad 00 00 00 00     lea     ecx, ds:0[ebp*4]
  02184B  31 c0                    xor     eax, eax
  02184D  8a 02                    mov     al, [edx]
  02184F  83 f8 5d                 cmp     eax, 5Dh ; ']'
  021852  74 1f                    jz      short loc_21873
  021854  84 c0                    test    al, al
  021856  75 18                    jnz     short loc_21870
  021858  8b 81 50 49 0e 00        mov     eax, _scriptfiles[ecx]; P:\LIBMACT\scriplib.c
  02185E  83 c0 0c                 add     eax, 0Ch
  021861  50                       push    eax
  021862  53                       push    ebx
  021863  68 c8 1d 04 00           push    (offset aAlnoMatchingBr+2); "No matching bracket found for section %"...
  021868  e8 c7 a3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02186D  83 c4 0c                 add     esp, 0Ch
  021870  42                       inc     edx
  021871  eb d8                    jmp     short loc_2184B
  021873  89 e8                    mov     eax, ebp
  021875  c6 02 00                 mov     byte ptr [edx], 0
  021878  89 da                    mov     edx, ebx
  02187A  e8 d5 fc ff ff           call    SCRIPT_PutSection_; P:\LIBMACT\scriplib.c
  02187F  e9 26 01 00 00           jmp     loc_219AA
  021884  83 f8 3b                 cmp     eax, 3Bh ; ';'
  021887  0f 85 94 00 00 00        jnz     loc_21921
  02188D  89 d8                    mov     eax, ebx
  02188F  89 de                    mov     esi, ebx
  021891  31 d2                    xor     edx, edx
  021893  8a 10                    mov     dl, [eax]
  021895  83 fa 20                 cmp     edx, 20h ; ' '
  021898  7c 03                    jl      short loc_2189D
  02189A  40                       inc     eax
  02189B  eb f4                    jmp     short loc_21891
  02189D  29 f0                    sub     eax, esi
  02189F  8d 48 01                 lea     ecx, [eax+1]
  0218A2  89 c8                    mov     eax, ecx
  0218A4  31 d2                    xor     edx, edx
  0218A6  e8 a9 a6 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0218AB  89 cb                    mov     ebx, ecx
  0218AD  89 c7                    mov     edi, eax
  0218AF  89 04 24                 mov     [esp+18h+var_18], eax
  0218B2  e8 59 a3 ff ff           call    memset_; set386
  0218B7  83 f9 01                 cmp     ecx, 1
  0218BA  7e 11                    jle     short loc_218CD
  0218BC  49                       dec     ecx
  0218BD  57                       push    edi
  0218BE  89 c8                    mov     eax, ecx
  0218C0  c1 e9 02                 shr     ecx, 2
  0218C3  f2 a5                    repne movsd
  0218C5  8a c8                    mov     cl, al
  0218C7  80 e1 03                 and     cl, 3
  0218CA  f2 a4                    repne movsb
  0218CC  5f                       pop     edi
  0218CD  c1 e5 02                 shl     ebp, 2
  0218D0  8b 85 50 49 0e 00        mov     eax, ss:_scriptfiles[ebp]; P:\LIBMACT\scriplib.c
  0218D6  8b 70 04                 mov     esi, [eax+4]
  0218D9  85 f6                    test    esi, esi
  0218DB  0f 84 c9 00 00 00        jz      loc_219AA
  0218E1  8b 56 08                 mov     edx, [esi+8]
  0218E4  b8 10 00 00 00           mov     eax, 10h
  0218E9  8b 1c 24                 mov     ebx, [esp+18h+var_18]
  0218EC  8b 52 08                 mov     edx, [edx+8]
  0218EF  e8 60 a6 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  0218F4  c7 00 00 00 00 00        mov     dword ptr [eax], 0
  0218FA  89 58 04                 mov     [eax+4], ebx
  0218FD  89 50 08                 mov     [eax+8], edx
  021900  8b 5a 0c                 mov     ebx, [edx+0Ch]
  021903  89 58 0c                 mov     [eax+0Ch], ebx
  021906  89 43 08                 mov     [ebx+8], eax
  021909  89 42 0c                 mov     [edx+0Ch], eax
  02190C  8b 95 50 49 0e 00        mov     edx, ss:_scriptfiles[ebp]; P:\LIBMACT\scriplib.c
  021912  8b 52 04                 mov     edx, [edx+4]
  021915  89 42 08                 mov     [edx+8], eax
  021918  83 c4 04                 add     esp, 4
  02191B  5d                       pop     ebp
  02191C  5f                       pop     edi
  02191D  5e                       pop     esi
  02191E  59                       pop     ecx
  02191F  5b                       pop     ebx
  021920  c3                       retn
  021921  89 d3                    mov     ebx, edx
  021923  31 c0                    xor     eax, eax
  021925  8a 02                    mov     al, [edx]
  021927  83 f8 20                 cmp     eax, 20h ; ' '
  02192A  7e 08                    jle     short loc_21934
  02192C  83 f8 3d                 cmp     eax, 3Dh ; '='
  02192F  74 03                    jz      short loc_21934
  021931  42                       inc     edx
  021932  eb ef                    jmp     short loc_21923
  021934  31 c0                    xor     eax, eax
  021936  8a 02                    mov     al, [edx]
  021938  83 f8 3d                 cmp     eax, 3Dh ; '='
  02193B  75 0f                    jnz     short loc_2194C
  02193D  c6 02 00                 mov     byte ptr [edx], 0
  021940  31 c0                    xor     eax, eax
  021942  8a 02                    mov     al, [edx]
  021944  83 f8 20                 cmp     eax, 20h ; ' '
  021947  7f 3d                    jg      short loc_21986
  021949  42                       inc     edx
  02194A  eb f4                    jmp     short loc_21940
  02194C  c6 02 00                 mov     byte ptr [edx], 0
  02194F  42                       inc     edx
  021950  31 c0                    xor     eax, eax
  021952  8a 02                    mov     al, [edx]
  021954  83 f8 20                 cmp     eax, 20h ; ' '
  021957  7e f6                    jle     short loc_2194F
  021959  83 f8 3d                 cmp     eax, 3Dh ; '='
  02195C  74 1e                    jz      short loc_2197C
  02195E  8b 04 ad 50 49 0e 00     mov     eax, _scriptfiles[ebp*4]; P:\LIBMACT\scriplib.c
  021965  8d 48 0c                 lea     ecx, [eax+0Ch]
  021968  8b 40 04                 mov     eax, [eax+4]
  02196B  51                       push    ecx
  02196C  8b 08                    mov     ecx, [eax]
  02196E  51                       push    ecx
  02196F  68 00 1e 04 00           push    (offset aRipnoEntrySepa+3); "No entry separator found for %s in %s\n"
  021974  e8 bb a2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021979  83 c4 0c                 add     esp, 0Ch
  02197C  42                       inc     edx
  02197D  31 c0                    xor     eax, eax
  02197F  8a 02                    mov     al, [edx]
  021981  83 f8 20                 cmp     eax, 20h ; ' '
  021984  7e f6                    jle     short loc_2197C
  021986  89 d1                    mov     ecx, edx
  021988  31 c0                    xor     eax, eax
  02198A  8a 02                    mov     al, [edx]
  02198C  83 f8 20                 cmp     eax, 20h ; ' '
  02198F  7c 03                    jl      short loc_21994
  021991  42                       inc     edx
  021992  eb f4                    jmp     short loc_21988
  021994  c6 02 00                 mov     byte ptr [edx], 0
  021997  8b 04 ad 50 49 0e 00     mov     eax, _scriptfiles[ebp*4]; P:\LIBMACT\scriplib.c
  02199E  8b 50 04                 mov     edx, [eax+4]
  0219A1  89 e8                    mov     eax, ebp
  0219A3  8b 12                    mov     edx, [edx]
  0219A5  e8 ee fc ff ff           call    SCRIPT_PutRaw_; P:\LIBMACT\scriplib.c
  0219AA  83 c4 04                 add     esp, 4
  0219AD  5d                       pop     ebp
  0219AE  5f                       pop     edi
  0219AF  5e                       pop     esi
  0219B0  59                       pop     ecx
  0219B1  5b                       pop     ebx
  0219B2  c3                       retn
  0219B3  90                       nop

SCRIPT_NumberSections_:  ; 219B4
  0219B4  53                       push    ebx
  0219B5  51                       push    ecx
  0219B6  52                       push    edx
  0219B7  89 c2                    mov     edx, eax
  0219B9  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  0219C1  75 0d                    jnz     short loc_219D0
  0219C3  68 28 1e 04 00           push    (offset aEscriptNumbers+1); "SCRIPT_NumberSections not a valid scrip"...
  0219C8  e8 67 a2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0219CD  83 c4 04                 add     esp, 4
  0219D0  8d 0c 95 00 00 00 00     lea     ecx, ds:0[edx*4]
  0219D7  8b 81 50 49 0e 00        mov     eax, _scriptfiles[ecx]; P:\LIBMACT\scriplib.c
  0219DD  8b 00                    mov     eax, [eax]
  0219DF  31 d2                    xor     edx, edx
  0219E1  8b 40 0c                 mov     eax, [eax+0Ch]
  0219E4  8b 99 50 49 0e 00        mov     ebx, _scriptfiles[ecx]; P:\LIBMACT\scriplib.c
  0219EA  3b 03                    cmp     eax, [ebx]
  0219EC  74 03                    jz      short loc_219F1
  0219EE  42                       inc     edx
  0219EF  eb f0                    jmp     short loc_219E1
  0219F1  89 d0                    mov     eax, edx
  0219F3  5a                       pop     edx
  0219F4  59                       pop     ecx
  0219F5  5b                       pop     ebx
  0219F6  c3                       retn
  0219F7  90                       nop

SCRIPT_Section_:  ; 219F8
  0219F8  53                       push    ebx
  0219F9  51                       push    ecx
  0219FA  56                       push    esi
  0219FB  57                       push    edi
  0219FC  89 c7                    mov     edi, eax
  0219FE  89 d1                    mov     ecx, edx
  021A00  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021A08  75 0d                    jnz     short loc_21A17
  021A0A  68 58 1e 04 00           push    offset aScriptSectionN; "SCRIPT_Section not a valid scripthandle"...
  021A0F  e8 20 a2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021A14  83 c4 04                 add     esp, 4
  021A17  8d 34 bd 00 00 00 00     lea     esi, ds:0[edi*4]
  021A1E  8b 86 50 49 0e 00        mov     eax, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021A24  8b 10                    mov     edx, [eax]
  021A26  8b 52 0c                 mov     edx, [edx+0Ch]
  021A29  31 c0                    xor     eax, eax
  021A2B  8b 9e 50 49 0e 00        mov     ebx, _scriptfiles[esi]; P:\LIBMACT\scriplib.c
  021A31  3b 13                    cmp     edx, [ebx]
  021A33  74 0a                    jz      short loc_21A3F
  021A35  39 c8                    cmp     eax, ecx
  021A37  74 06                    jz      short loc_21A3F
  021A39  40                       inc     eax
  021A3A  8b 52 0c                 mov     edx, [edx+0Ch]
  021A3D  eb ec                    jmp     short loc_21A2B
  021A3F  8b 04 bd 50 49 0e 00     mov     eax, _scriptfiles[edi*4]; P:\LIBMACT\scriplib.c
  021A46  3b 10                    cmp     edx, [eax]
  021A48  75 16                    jnz     short loc_21A60
  021A4A  51                       push    ecx
  021A4B  89 f8                    mov     eax, edi
  021A4D  e8 62 ff ff ff           call    SCRIPT_NumberSections_; P:\LIBMACT\scriplib.c
  021A52  50                       push    eax
  021A53  68 84 1e 04 00           push    (offset aAlnthereAreOnl+3); "There are only %ld sections, section %l"...
  021A58  e8 d7 a1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021A5D  83 c4 0c                 add     esp, 0Ch
  021A60  8b 02                    mov     eax, [edx]
  021A62  5f                       pop     edi
  021A63  5e                       pop     esi
  021A64  59                       pop     ecx
  021A65  5b                       pop     ebx
  021A66  c3                       retn
  021A67  90                       nop

SCRIPT_NumberEntries_:  ; 21A68
  021A68  53                       push    ebx
  021A69  51                       push    ecx
  021A6A  89 c1                    mov     ecx, eax
  021A6C  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021A74  75 0d                    jnz     short loc_21A83
  021A76  68 c4 1e 04 00           push    offset aScriptNumberen; "SCRIPT_NumberEntries not a valid script"...
  021A7B  e8 b4 a1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021A80  83 c4 04                 add     esp, 4
  021A83  89 c8                    mov     eax, ecx
  021A85  e8 76 fa ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021A8A  31 db                    xor     ebx, ebx
  021A8C  89 c2                    mov     edx, eax
  021A8E  85 c0                    test    eax, eax
  021A90  74 15                    jz      short loc_21AA7
  021A92  8b 48 04                 mov     ecx, [eax+4]
  021A95  8b 41 08                 mov     eax, [ecx+8]
  021A98  39 c8                    cmp     eax, ecx
  021A9A  74 0b                    jz      short loc_21AA7
  021A9C  8b 40 08                 mov     eax, [eax+8]
  021A9F  8b 4a 04                 mov     ecx, [edx+4]
  021AA2  43                       inc     ebx
  021AA3  39 c8                    cmp     eax, ecx
  021AA5  75 f5                    jnz     short loc_21A9C
  021AA7  89 d8                    mov     eax, ebx
  021AA9  59                       pop     ecx
  021AAA  5b                       pop     ebx
  021AAB  c3                       retn

SCRIPT_Entry_:  ; 21AAC
  021AAC  51                       push    ecx
  021AAD  56                       push    esi
  021AAE  57                       push    edi
  021AAF  55                       push    ebp
  021AB0  89 c7                    mov     edi, eax
  021AB2  89 d5                    mov     ebp, edx
  021AB4  89 de                    mov     esi, ebx
  021AB6  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021ABE  75 0d                    jnz     short loc_21ACD
  021AC0  68 f4 1e 04 00           push    (offset aScriptEntryNot+1); "SCRIPT_Entry not a valid scripthandle\n"
  021AC5  e8 6a a1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021ACA  83 c4 04                 add     esp, 4
  021ACD  89 ea                    mov     edx, ebp
  021ACF  89 f8                    mov     eax, edi
  021AD1  e8 2a fa ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021AD6  8b 50 04                 mov     edx, [eax+4]
  021AD9  8b 5a 08                 mov     ebx, [edx+8]
  021ADC  31 c9                    xor     ecx, ecx
  021ADE  39 d3                    cmp     ebx, edx
  021AE0  74 0f                    jz      short loc_21AF1
  021AE2  39 f1                    cmp     ecx, esi
  021AE4  74 0b                    jz      short loc_21AF1
  021AE6  8b 5b 08                 mov     ebx, [ebx+8]
  021AE9  8b 50 04                 mov     edx, [eax+4]
  021AEC  41                       inc     ecx
  021AED  39 d3                    cmp     ebx, edx
  021AEF  75 f1                    jnz     short loc_21AE2
  021AF1  3b 58 04                 cmp     ebx, [eax+4]
  021AF4  75 19                    jnz     short loc_21B0F
  021AF6  56                       push    esi
  021AF7  55                       push    ebp
  021AF8  89 ea                    mov     edx, ebp
  021AFA  89 f8                    mov     eax, edi
  021AFC  e8 67 ff ff ff           call    SCRIPT_NumberEntries_; P:\LIBMACT\scriplib.c
  021B01  50                       push    eax
  021B02  68 1c 1f 04 00           push    (offset aTthereAreOnlyL+1); "There are only %ld entries in section %"...
  021B07  e8 28 a1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021B0C  83 c4 10                 add     esp, 10h
  021B0F  8b 03                    mov     eax, [ebx]
  021B11  5d                       pop     ebp
  021B12  5f                       pop     edi
  021B13  5e                       pop     esi
  021B14  59                       pop     ecx
  021B15  c3                       retn
  021B16  8b c0                    mov     eax, eax

SCRIPT_GetRaw_:  ; 21B18
  021B18  51                       push    ecx
  021B19  56                       push    esi; s2
  021B1A  57                       push    edi; s1
  021B1B  89 c1                    mov     ecx, eax
  021B1D  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021B25  75 0d                    jnz     short loc_21B34
  021B27  68 64 1f 04 00           push    offset aScriptGetrawNo; "SCRIPT_GetRaw not a valid scripthandle"...
  021B2C  e8 03 a1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021B31  83 c4 04                 add     esp, 4
  021B34  89 c8                    mov     eax, ecx
  021B36  e8 c5 f9 ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021B3B  31 ff                    xor     edi, edi
  021B3D  85 c0                    test    eax, eax
  021B3F  74 30                    jz      short loc_21B71
  021B41  89 c6                    mov     esi, eax
  021B43  8b 40 04                 mov     eax, [eax+4]
  021B46  89 d9                    mov     ecx, ebx
  021B48  8b 58 08                 mov     ebx, [eax+8]
  021B4B  39 c3                    cmp     ebx, eax
  021B4D  74 19                    jz      short loc_21B68
  021B4F  89 c8                    mov     eax, ecx
  021B51  8b 13                    mov     edx, [ebx]
  021B53  e8 ae 04 00 00           call    strcmpi_; stricmp
  021B58  85 c0                    test    eax, eax
  021B5A  75 04                    jnz     short loc_21B60
  021B5C  89 d8                    mov     eax, ebx
  021B5E  eb 0a                    jmp     short loc_21B6A
  021B60  8b 5b 08                 mov     ebx, [ebx+8]
  021B63  3b 5e 04                 cmp     ebx, [esi+4]
  021B66  75 e7                    jnz     short loc_21B4F
  021B68  31 c0                    xor     eax, eax
  021B6A  85 c0                    test    eax, eax
  021B6C  74 03                    jz      short loc_21B71
  021B6E  8b 78 04                 mov     edi, [eax+4]
  021B71  89 f8                    mov     eax, edi
  021B73  5f                       pop     edi
  021B74  5e                       pop     esi
  021B75  59                       pop     ecx
  021B76  c3                       retn
  021B77  90                       nop

SCRIPT_GetString_:  ; 21B78
  021B78  56                       push    esi
  021B79  57                       push    edi
  021B7A  55                       push    ebp
  021B7B  89 cd                    mov     ebp, ecx
  021B7D  e8 96 ff ff ff           call    SCRIPT_GetRaw_; P:\LIBMACT\scriplib.c
  021B82  85 c0                    test    eax, eax
  021B84  74 69                    jz      short loc_21BEF
  021B86  89 c1                    mov     ecx, eax
  021B88  8a 00                    mov     al, [eax]
  021B8A  25 ff 00 00 00           and     eax, 0FFh
  021B8F  83 f8 22                 cmp     eax, 22h ; '"'
  021B92  74 0f                    jz      short loc_21BA3
  021B94  6a 22                    push    22h ; '"'
  021B96  68 8c 1f 04 00           push    offset aScriptGetstrin; "SCRIPT_GetString: no %c found\n"
  021B9B  e8 94 a0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021BA0  83 c4 08                 add     esp, 8
  021BA3  41                       inc     ecx
  021BA4  89 c8                    mov     eax, ecx
  021BA6  f7 d8                    neg     eax
  021BA8  89 cf                    mov     edi, ecx
  021BAA  8d 34 01                 lea     esi, [ecx+eax]
  021BAD  ba 22 00 00 00           mov     edx, 22h ; '"'
  021BB2  31 c0                    xor     eax, eax
  021BB4  8a 01                    mov     al, [ecx]
  021BB6  83 f8 22                 cmp     eax, 22h ; '"'
  021BB9  74 18                    jz      short loc_21BD3
  021BBB  46                       inc     esi
  021BBC  41                       inc     ecx
  021BBD  83 fe 50                 cmp     esi, 50h ; 'P'
  021BC0  7e f0                    jle     short loc_21BB2
  021BC2  57                       push    edi
  021BC3  52                       push    edx
  021BC4  68 ac 1f 04 00           push    (offset aEscriptGetstri+1); "SCRIPT_GetString: no %c found at end of"...
  021BC9  e8 66 a0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021BCE  83 c4 0c                 add     esp, 0Ch
  021BD1  eb df                    jmp     short loc_21BB2
  021BD3  89 fe                    mov     esi, edi
  021BD5  29 f9                    sub     ecx, edi
  021BD7  89 ef                    mov     edi, ebp
  021BD9  89 ca                    mov     edx, ecx
  021BDB  57                       push    edi
  021BDC  89 c8                    mov     eax, ecx
  021BDE  c1 e9 02                 shr     ecx, 2
  021BE1  f2 a5                    repne movsd
  021BE3  8a c8                    mov     cl, al
  021BE5  80 e1 03                 and     cl, 3
  021BE8  f2 a4                    repne movsb
  021BEA  5f                       pop     edi
  021BEB  c6 04 2a 00              mov     byte ptr [edx+ebp], 0
  021BEF  5d                       pop     ebp
  021BF0  5f                       pop     edi
  021BF1  5e                       pop     esi
  021BF2  c3                       retn
  021BF3  90                       nop

SCRIPT_GetDoubleString_:  ; 21BF4
  021BF4  56                       push    esi
  021BF5  57                       push    edi
  021BF6  55                       push    ebp
  021BF7  83 ec 04                 sub     esp, 4
  021BFA  89 0c 24                 mov     [esp+10h+var_10], ecx
  021BFD  e8 16 ff ff ff           call    SCRIPT_GetRaw_; P:\LIBMACT\scriplib.c
  021C02  85 c0                    test    eax, eax
  021C04  0f 84 ea 00 00 00        jz      loc_21CF4
  021C0A  89 c1                    mov     ecx, eax
  021C0C  8a 00                    mov     al, [eax]
  021C0E  25 ff 00 00 00           and     eax, 0FFh
  021C13  83 f8 22                 cmp     eax, 22h ; '"'
  021C16  74 0f                    jz      short loc_21C27
  021C18  6a 22                    push    22h ; '"'
  021C1A  68 e0 1f 04 00           push    (offset aRescriptGetdou+2); "SCRIPT_GetDoubleString: no %c found\n"
  021C1F  e8 10 a0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021C24  83 c4 08                 add     esp, 8
  021C27  41                       inc     ecx
  021C28  89 ca                    mov     edx, ecx
  021C2A  f7 da                    neg     edx
  021C2C  89 cb                    mov     ebx, ecx
  021C2E  01 ca                    add     edx, ecx
  021C30  be 22 00 00 00           mov     esi, 22h ; '"'
  021C35  31 c0                    xor     eax, eax
  021C37  8a 01                    mov     al, [ecx]
  021C39  8d 69 01                 lea     ebp, [ecx+1]
  021C3C  83 f8 22                 cmp     eax, 22h ; '"'
  021C3F  74 19                    jz      short loc_21C5A
  021C41  42                       inc     edx
  021C42  89 e9                    mov     ecx, ebp
  021C44  83 fa 50                 cmp     edx, 50h ; 'P'
  021C47  7e ec                    jle     short loc_21C35
  021C49  53                       push    ebx
  021C4A  56                       push    esi
  021C4B  68 08 20 04 00           push    (offset aYScriptGetdoub+3); "SCRIPT_GetDoubleString: no %c found at "...
  021C50  e8 df 9f ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021C55  83 c4 0c                 add     esp, 0Ch
  021C58  eb db                    jmp     short loc_21C35
  021C5A  8b 3c 24                 mov     edi, [esp+10h+var_10]
  021C5D  29 d9                    sub     ecx, ebx
  021C5F  89 de                    mov     esi, ebx
  021C61  89 ca                    mov     edx, ecx
  021C63  57                       push    edi
  021C64  89 c8                    mov     eax, ecx
  021C66  c1 e9 02                 shr     ecx, 2
  021C69  f2 a5                    repne movsd
  021C6B  8a c8                    mov     cl, al
  021C6D  80 e1 03                 and     cl, 3
  021C70  f2 a4                    repne movsb
  021C72  5f                       pop     edi
  021C73  89 d8                    mov     eax, ebx
  021C75  01 fa                    add     edx, edi
  021C77  89 e9                    mov     ecx, ebp
  021C79  f7 d8                    neg     eax
  021C7B  c6 02 00                 mov     byte ptr [edx], 0
  021C7E  8d 14 28                 lea     edx, [eax+ebp]
  021C81  be 22 00 00 00           mov     esi, 22h ; '"'
  021C86  0f b6 29                 movzx   ebp, byte ptr [ecx]
  021C89  8d 41 01                 lea     eax, [ecx+1]
  021C8C  83 fd 22                 cmp     ebp, 22h ; '"'
  021C8F  74 19                    jz      short loc_21CAA
  021C91  42                       inc     edx
  021C92  89 c1                    mov     ecx, eax
  021C94  83 fa 50                 cmp     edx, 50h ; 'P'
  021C97  7e ed                    jle     short loc_21C86
  021C99  53                       push    ebx
  021C9A  56                       push    esi
  021C9B  68 40 20 04 00           push    offset aScriptGetdoubl_1; "SCRIPT_GetDoubleString: no %c found at "...
  021CA0  e8 8f 9f ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021CA5  83 c4 0c                 add     esp, 0Ch
  021CA8  eb dc                    jmp     short loc_21C86
  021CAA  89 c2                    mov     edx, eax
  021CAC  89 c1                    mov     ecx, eax
  021CAE  f7 da                    neg     edx
  021CB0  89 c6                    mov     esi, eax
  021CB2  01 c2                    add     edx, eax
  021CB4  89 eb                    mov     ebx, ebp
  021CB6  31 c0                    xor     eax, eax
  021CB8  8a 01                    mov     al, [ecx]
  021CBA  83 f8 22                 cmp     eax, 22h ; '"'
  021CBD  74 18                    jz      short loc_21CD7
  021CBF  42                       inc     edx
  021CC0  41                       inc     ecx
  021CC1  83 fa 50                 cmp     edx, 50h ; 'P'
  021CC4  7e f0                    jle     short loc_21CB6
  021CC6  56                       push    esi
  021CC7  53                       push    ebx
  021CC8  68 7c 20 04 00           push    (offset aScriptGetdoubl+1); "SCRIPT_GetDoubleString: no %c found at "...
  021CCD  e8 62 9f ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021CD2  83 c4 0c                 add     esp, 0Ch
  021CD5  eb df                    jmp     short loc_21CB6
  021CD7  29 f1                    sub     ecx, esi
  021CD9  8b 7c 24 14              mov     edi, [esp+10h+arg_0]
  021CDD  89 ca                    mov     edx, ecx
  021CDF  01 fa                    add     edx, edi
  021CE1  57                       push    edi
  021CE2  89 c8                    mov     eax, ecx
  021CE4  c1 e9 02                 shr     ecx, 2
  021CE7  f2 a5                    repne movsd
  021CE9  8a c8                    mov     cl, al
  021CEB  80 e1 03                 and     cl, 3
  021CEE  f2 a4                    repne movsb
  021CF0  5f                       pop     edi
  021CF1  c6 02 00                 mov     byte ptr [edx], 0
  021CF4  83 c4 04                 add     esp, 4
  021CF7  5d                       pop     ebp
  021CF8  5f                       pop     edi
  021CF9  5e                       pop     esi
  021CFA  c2 04 00                 retn    4
  021CFD  8d 40 00                 lea     eax, [eax+0]

SCRIPT_GetNumber_:  ; 21D00
  021D00  e8 13 fe ff ff           call    SCRIPT_GetRaw_; P:\LIBMACT\scriplib.c
  021D05  89 c3                    mov     ebx, eax
  021D07  85 c0                    test    eax, eax
  021D09  74 39                    jz      short loc_21D44
  021D0B  31 d2                    xor     edx, edx
  021D0D  8a 10                    mov     dl, [eax]
  021D0F  83 fa 7e                 cmp     edx, 7Eh ; '~'
  021D12  75 06                    jnz     short loc_21D1A
  021D14  b8 01 00 00 00           mov     eax, 1
  021D19  c3                       retn
  021D1A  83 fa 30                 cmp     edx, 30h ; '0'
  021D1D  75 16                    jnz     short loc_21D35
  021D1F  31 d2                    xor     edx, edx
  021D21  8a 50 01                 mov     dl, [eax+1]
  021D24  83 fa 78                 cmp     edx, 78h ; 'x'
  021D27  75 0c                    jnz     short loc_21D35
  021D29  51                       push    ecx
  021D2A  68 b8 20 04 00           push    (offset aCLx+3); "%lx"
  021D2F  83 c0 02                 add     eax, 2
  021D32  50                       push    eax
  021D33  eb 07                    jmp     short loc_21D3C
  021D35  51                       push    ecx
  021D36  68 bc 20 04 00           push    offset aLd_1; "%ld"
  021D3B  53                       push    ebx
  021D3C  e8 52 03 00 00           call    sscanf_; sscanf
  021D41  83 c4 0c                 add     esp, 0Ch
  021D44  31 c0                    xor     eax, eax
  021D46  c3                       retn
  021D47  90                       nop

SCRIPT_GetDouble_:  ; 21D48
  021D48  e8 cb fd ff ff           call    SCRIPT_GetRaw_; P:\LIBMACT\scriplib.c
  021D4D  85 c0                    test    eax, eax
  021D4F  74 18                    jz      short locret_21D69
  021D51  31 d2                    xor     edx, edx
  021D53  8a 10                    mov     dl, [eax]
  021D55  83 fa 7e                 cmp     edx, 7Eh ; '~'
  021D58  74 0f                    jz      short locret_21D69
  021D5A  51                       push    ecx
  021D5B  68 c0 20 04 00           push    offset aLf; "%lf"
  021D60  50                       push    eax
  021D61  e8 2d 03 00 00           call    sscanf_; sscanf
  021D66  83 c4 0c                 add     esp, 0Ch
  021D69  c3                       retn
  021D6A  8b c0                    mov     eax, eax

SCRIPT_PutComment_:  ; 21D6C
  021D6C  51                       push    ecx
  021D6D  56                       push    esi
  021D6E  57                       push    edi
  021D6F  89 c1                    mov     ecx, eax
  021D71  89 d6                    mov     esi, edx
  021D73  83 3c 85 50 49 0e 00 00  cmp     _scriptfiles[eax*4], 0; P:\LIBMACT\scriplib.c
  021D7B  75 0d                    jnz     short loc_21D8A
  021D7D  68 c4 20 04 00           push    offset aScriptNotAVali; "SCRIPT_ not a valid scripthandle\n"
  021D82  e8 ad 9e ff ff           call    Error_; P:\LIBMACT\util_lib.c
  021D87  83 c4 04                 add     esp, 4
  021D8A  89 f2                    mov     edx, esi
  021D8C  89 c8                    mov     eax, ecx
  021D8E  e8 6d f7 ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021D93  89 c2                    mov     edx, eax
  021D95  85 c0                    test    eax, eax
  021D97  75 14                    jnz     short loc_21DAD
  021D99  89 f2                    mov     edx, esi
  021D9B  89 c8                    mov     eax, ecx
  021D9D  e8 b2 f7 ff ff           call    SCRIPT_PutSection_; P:\LIBMACT\scriplib.c
  021DA2  89 f2                    mov     edx, esi
  021DA4  89 c8                    mov     eax, ecx
  021DA6  e8 55 f7 ff ff           call    SCRIPT_SectionExists_; P:\LIBMACT\scriplib.c
  021DAB  89 c2                    mov     edx, eax
  021DAD  89 df                    mov     edi, ebx
  021DAF  29 c9                    sub     ecx, ecx
  021DB1  49                       dec     ecx
  021DB2  31 c0                    xor     eax, eax
  021DB4  f2 ae                    repne scasb
  021DB6  f7 d1                    not     ecx
  021DB8  49                       dec     ecx
  021DB9  8d 41 01                 lea     eax, [ecx+1]
  021DBC  89 de                    mov     esi, ebx
  021DBE  e8 91 a1 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021DC3  89 c7                    mov     edi, eax
  021DC5  89 c1                    mov     ecx, eax
  021DC7  57                       push    edi
  021DC8  8a 06                    mov     al, [esi]
  021DCA  88 07                    mov     [edi], al
  021DCC  3c 00                    cmp     al, 0
  021DCE  74 10                    jz      short loc_21DE0
  021DD0  8a 46 01                 mov     al, [esi+1]
  021DD3  83 c6 02                 add     esi, 2
  021DD6  88 47 01                 mov     [edi+1], al
  021DD9  83 c7 02                 add     edi, 2
  021DDC  3c 00                    cmp     al, 0
  021DDE  75 e8                    jnz     short loc_21DC8
  021DE0  5f                       pop     edi
  021DE1  8b 5a 08                 mov     ebx, [edx+8]
  021DE4  b8 10 00 00 00           mov     eax, 10h
  021DE9  8b 5b 08                 mov     ebx, [ebx+8]
  021DEC  e8 63 a1 ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  021DF1  c7 00 00 00 00 00        mov     dword ptr [eax], 0
  021DF7  89 48 04                 mov     [eax+4], ecx
  021DFA  89 58 08                 mov     [eax+8], ebx
  021DFD  8b 4b 0c                 mov     ecx, [ebx+0Ch]
  021E00  89 48 0c                 mov     [eax+0Ch], ecx
  021E03  89 41 08                 mov     [ecx+8], eax
  021E06  89 43 0c                 mov     [ebx+0Ch], eax
  021E09  89 42 08                 mov     [edx+8], eax
  021E0C  5f                       pop     edi
  021E0D  5e                       pop     esi
  021E0E  59                       pop     ecx
  021E0F  c3                       retn

SCRIPT_PutEOL_:  ; 21E10
  021E10  53                       push    ebx
  021E11  bb e8 20 04 00           mov     ebx, offset asc_420E8; " "
  021E16  e8 51 ff ff ff           call    SCRIPT_PutComment_; P:\LIBMACT\scriplib.c
  021E1B  5b                       pop     ebx
  021E1C  c3                       retn
  021E1D  8d 40 00                 lea     eax, [eax+0]

SCRIPT_PutMultiComment_:  ; 21E20
  021E20  53                       push    ebx
  021E21  52                       push    edx
  021E22  81 ec cc 00 00 00        sub     esp, 0CCh
  021E28  8d 84 24 e4 00 00 00     lea     eax, [esp+0D4h+arg_C]
  021E2F  8d 9c 24 c8 00 00 00     lea     ebx, [esp+0D4h+var_C]
  021E36  8b 94 24 e0 00 00 00     mov     edx, [esp+0D4h+arg_8]
  021E3D  89 84 24 c8 00 00 00     mov     [esp+0D4h+var_C], eax
  021E44  89 e0                    mov     eax, esp
  021E46  e8 68 01 00 00           call    vsprintf_; vsprintf
  021E4B  89 e3                    mov     ebx, esp
  021E4D  31 d2                    xor     edx, edx
  021E4F  8b 84 24 d8 00 00 00     mov     eax, [esp+0D4h+arg_0]
  021E56  89 94 24 c8 00 00 00     mov     [esp+0D4h+var_C], edx
  021E5D  8b 94 24 dc 00 00 00     mov     edx, [esp+0D4h+arg_4]
  021E64  e8 03 ff ff ff           call    SCRIPT_PutComment_; P:\LIBMACT\scriplib.c
  021E69  81 c4 cc 00 00 00        add     esp, 0CCh
  021E6F  5a                       pop     edx
  021E70  5b                       pop     ebx
  021E71  c3                       retn
  021E72  8b c0                    mov     eax, eax

SCRIPT_PutString_:  ; 21E74
  021E74  56                       push    esi
  021E75  83 ec 50                 sub     esp, 50h
  021E78  89 c6                    mov     esi, eax
  021E7A  6a 22                    push    22h ; '"'
  021E7C  51                       push    ecx
  021E7D  6a 22                    push    22h ; '"'
  021E7F  68 20 1d 04 00           push    (offset aEtCSC+2); "%c%s%c"
  021E84  8d 4c 24 10              lea     ecx, [esp+64h+var_54]
  021E88  51                       push    ecx
  021E89  e8 8d d2 ff ff           call    sprintf_; sprintf
  021E8E  83 c4 14                 add     esp, 14h
  021E91  89 e1                    mov     ecx, esp
  021E93  89 f0                    mov     eax, esi
  021E95  e8 fe f7 ff ff           call    SCRIPT_PutRaw_; P:\LIBMACT\scriplib.c
  021E9A  83 c4 50                 add     esp, 50h
  021E9D  5e                       pop     esi
  021E9E  c3                       retn
  021E9F  90                       nop

SCRIPT_PutDoubleString_:  ; 21EA0
  021EA0  56                       push    esi
  021EA1  57                       push    edi
  021EA2  83 ec 50                 sub     esp, 50h
  021EA5  89 c6                    mov     esi, eax
  021EA7  6a 22                    push    22h ; '"'
  021EA9  8b 7c 24 60              mov     edi, [esp+5Ch+arg_0]
  021EAD  57                       push    edi
  021EAE  6a 22                    push    22h ; '"'
  021EB0  6a 22                    push    22h ; '"'
  021EB2  51                       push    ecx
  021EB3  6a 22                    push    22h ; '"'
  021EB5  68 ec 20 04 00           push    (offset aCSCCSC+2); "%c%s%c %c%s%c"
  021EBA  8d 4c 24 1c              lea     ecx, [esp+74h+var_58]
  021EBE  51                       push    ecx
  021EBF  e8 57 d2 ff ff           call    sprintf_; sprintf
  021EC4  83 c4 20                 add     esp, 20h
  021EC7  89 e1                    mov     ecx, esp
  021EC9  89 f0                    mov     eax, esi
  021ECB  e8 c8 f7 ff ff           call    SCRIPT_PutRaw_; P:\LIBMACT\scriplib.c
  021ED0  83 c4 50                 add     esp, 50h
  021ED3  5f                       pop     edi
  021ED4  5e                       pop     esi
  021ED5  c2 04 00                 retn    4

SCRIPT_PutNumber_:  ; 21ED8
  021ED8  56                       push    esi
  021ED9  83 ec 50                 sub     esp, 50h
  021EDC  89 c6                    mov     esi, eax
  021EDE  83 7c 24 5c 00           cmp     [esp+54h+arg_4], 0
  021EE3  74 09                    jz      short loc_21EEE
  021EE5  6a 7e                    push    7Eh ; '~'
  021EE7  68 fc 20 04 00           push    (offset aUbC+2); "%c"
  021EEC  eb 26                    jmp     short loc_21F14
  021EEE  83 7c 24 58 00           cmp     [esp+54h+arg_0], 0
  021EF3  74 19                    jz      short loc_21F0E
  021EF5  51                       push    ecx
  021EF6  6a 78                    push    78h ; 'x'
  021EF8  6a 30                    push    30h ; '0'
  021EFA  68 00 21 04 00           push    (offset aTCCLx+1); "%c%c%lx"
  021EFF  8d 4c 24 10              lea     ecx, [esp+64h+var_54]
  021F03  51                       push    ecx
  021F04  e8 12 d2 ff ff           call    sprintf_; sprintf
  021F09  83 c4 14                 add     esp, 14h
  021F0C  eb 13                    jmp     short loc_21F21
  021F0E  51                       push    ecx
  021F0F  68 bc 20 04 00           push    offset aLd_1; "%ld"
  021F14  8d 4c 24 08              lea     ecx, [esp+5Ch+var_54]
  021F18  51                       push    ecx
  021F19  e8 fd d1 ff ff           call    sprintf_; sprintf
  021F1E  83 c4 0c                 add     esp, 0Ch
  021F21  89 e1                    mov     ecx, esp
  021F23  89 f0                    mov     eax, esi
  021F25  e8 6e f7 ff ff           call    SCRIPT_PutRaw_; P:\LIBMACT\scriplib.c
  021F2A  83 c4 50                 add     esp, 50h
  021F2D  5e                       pop     esi
  021F2E  c2 08 00                 retn    8
  021F31  8d 40 00                 lea     eax, [eax+0]

SCRIPT_PutDouble_:  ; 21F34
  021F34  51                       push    ecx
  021F35  56                       push    esi
  021F36  57                       push    edi
  021F37  55                       push    ebp
  021F38  83 ec 50                 sub     esp, 50h
  021F3B  89 c6                    mov     esi, eax
  021F3D  83 7c 24 6c 00           cmp     [esp+60h+arg_8], 0
  021F42  74 16                    jz      short loc_21F5A
  021F44  6a 7e                    push    7Eh ; '~'
  021F46  68 fc 20 04 00           push    (offset aUbC+2); "%c"
  021F4B  8d 4c 24 08              lea     ecx, [esp+68h+var_60]
  021F4F  51                       push    ecx
  021F50  e8 c6 d1 ff ff           call    sprintf_; sprintf
  021F55  83 c4 0c                 add     esp, 0Ch
  021F58  eb 1c                    jmp     short loc_21F76
  021F5A  8b 7c 24 68              mov     edi, dword ptr [esp+60h+arg_0+4]
  021F5E  57                       push    edi
  021F5F  8b 6c 24 68              mov     ebp, dword ptr [esp+64h+arg_0]
  021F63  55                       push    ebp
  021F64  68 08 21 04 00           push    offset asc_42108; "%f"
  021F69  8d 4c 24 0c              lea     ecx, [esp+6Ch+var_60]
  021F6D  51                       push    ecx
  021F6E  e8 a8 d1 ff ff           call    sprintf_; sprintf
  021F73  83 c4 10                 add     esp, 10h
  021F76  89 e1                    mov     ecx, esp
  021F78  89 f0                    mov     eax, esi
  021F7A  e8 19 f7 ff ff           call    SCRIPT_PutRaw_; P:\LIBMACT\scriplib.c
  021F7F  83 c4 50                 add     esp, 50h
  021F82  5d                       pop     ebp
  021F83  5f                       pop     edi
  021F84  5e                       pop     esi
  021F85  59                       pop     ecx
  021F86  c2 0c 00                 retn    0Ch
