
TOKEN_GetLineNumber_:  ; 1F870
  01F870  52                       push    edx
  01F871  89 c2                    mov     edx, eax
  01F873  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01F87B  75 0d                    jnz     short loc_1F88A
  01F87D  68 4c 14 04 00           push    offset aTokenGetlinenu; "TOKEN_GetLineNumber: not a valid tokenh"...
  01F882  e8 ad c3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F887  83 c4 04                 add     esp, 4
  01F88A  8b 04 95 e0 47 0e 00     mov     eax, _tokenfiles[edx*4]; P:\LIBMACT\tokenlib.c
  01F891  8b 80 8c 00 00 00        mov     eax, [eax+8Ch]
  01F897  5a                       pop     edx
  01F898  c3                       retn
  01F899  8d 40 00                 lea     eax, [eax+0]

TOKEN_Reset_:  ; 1F89C
  01F89C  53                       push    ebx
  01F89D  52                       push    edx
  01F89E  89 c2                    mov     edx, eax
  01F8A0  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01F8A8  75 0d                    jnz     short loc_1F8B7
  01F8AA  68 7c 14 04 00           push    (offset aTokenResetNotA+2); "TOKEN_Reset: not a valid tokenhandle\n"
  01F8AF  e8 80 c3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F8B4  83 c4 04                 add     esp, 4
  01F8B7  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01F8BE  8b 90 e0 47 0e 00        mov     edx, _tokenfiles[eax]; P:\LIBMACT\tokenlib.c
  01F8C4  8b 9a 80 00 00 00        mov     ebx, [edx+80h]
  01F8CA  89 9a 84 00 00 00        mov     [edx+84h], ebx
  01F8D0  8b 90 e0 47 0e 00        mov     edx, _tokenfiles[eax]; P:\LIBMACT\tokenlib.c
  01F8D6  c7 82 8c 00 00 00 01 00 00 00 mov     dword ptr [edx+8Ch], 1
  01F8E0  8b 80 e0 47 0e 00        mov     eax, _tokenfiles[eax]; P:\LIBMACT\tokenlib.c
  01F8E6  c7 80 90 00 00 00 00 00 00 00 mov     dword ptr [eax+90h], 0
  01F8F0  5a                       pop     edx
  01F8F1  5b                       pop     ebx
  01F8F2  c3                       retn
  01F8F3  90                       nop

SkipToEOL_:  ; 1F8F4
  01F8F4  53                       push    ebx
  01F8F5  51                       push    ecx
  01F8F6  89 c3                    mov     ebx, eax
  01F8F8  89 d1                    mov     ecx, edx
  01F8FA  8b 03                    mov     eax, [ebx]
  01F8FC  31 d2                    xor     edx, edx
  01F8FE  8a 10                    mov     dl, [eax]
  01F900  83 fa 0a                 cmp     edx, 0Ah
  01F903  74 11                    jz      short loc_1F916
  01F905  39 c8                    cmp     eax, ecx
  01F907  72 08                    jb      short loc_1F911
  01F909  b8 01 00 00 00           mov     eax, 1
  01F90E  59                       pop     ecx
  01F90F  5b                       pop     ebx
  01F910  c3                       retn
  01F911  40                       inc     eax
  01F912  89 03                    mov     [ebx], eax
  01F914  eb e4                    jmp     short loc_1F8FA
  01F916  31 c0                    xor     eax, eax
  01F918  59                       pop     ecx
  01F919  5b                       pop     ebx
  01F91A  c3                       retn
  01F91B  90                       nop

TOKEN_CheckOverflow_:  ; 1F91C
  01F91C  52                       push    edx
  01F91D  89 c2                    mov     edx, eax
  01F91F  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01F927  75 0d                    jnz     short loc_1F936
  01F929  68 a4 14 04 00           push    (offset aOntokenCheckov+2); "TOKEN_CheckOverflow: not a valid tokenh"...
  01F92E  e8 01 c3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F933  83 c4 04                 add     esp, 4
  01F936  8b 04 95 e0 47 0e 00     mov     eax, _tokenfiles[edx*4]; P:\LIBMACT\tokenlib.c
  01F93D  8b 90 84 00 00 00        mov     edx, [eax+84h]
  01F943  3b 90 88 00 00 00        cmp     edx, [eax+88h]
  01F949  72 0e                    jb      short loc_1F959
  01F94B  50                       push    eax
  01F94C  68 d4 14 04 00           push    (offset aEndOfTokenFile+2); "End of token file reached prematurely r"...
  01F951  e8 de c2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F956  83 c4 08                 add     esp, 8
  01F959  5a                       pop     edx
  01F95A  c3                       retn
  01F95B  90                       nop

TOKEN_SkipWhiteSpace_:  ; 1F95C
  01F95C  53                       push    ebx
  01F95D  51                       push    ecx
  01F95E  56                       push    esi
  01F95F  57                       push    edi
  01F960  89 c1                    mov     ecx, eax
  01F962  89 d7                    mov     edi, edx
  01F964  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01F96C  75 0d                    jnz     short loc_1F97B
  01F96E  68 08 15 04 00           push    offset aTokenSkipwhite; "TOKEN_SkipWhiteSpace: not a valid token"...
  01F973  e8 bc c2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F978  83 c4 04                 add     esp, 4
  01F97B  89 c8                    mov     eax, ecx
  01F97D  e8 9a ff ff ff           call    TOKEN_CheckOverflow_; P:\LIBMACT\tokenlib.c
  01F982  8d 14 8d 00 00 00 00     lea     edx, ds:0[ecx*4]
  01F989  8b 9a e0 47 0e 00        mov     ebx, _tokenfiles[edx]; P:\LIBMACT\tokenlib.c
  01F98F  8b 83 84 00 00 00        mov     eax, [ebx+84h]
  01F995  0f b6 30                 movzx   esi, byte ptr [eax]
  01F998  83 fe 20                 cmp     esi, 20h ; ' '
  01F99B  7f 49                    jg      short loc_1F9E6
  01F99D  8d 70 01                 lea     esi, [eax+1]
  01F9A0  89 b3 84 00 00 00        mov     [ebx+84h], esi
  01F9A6  8a 00                    mov     al, [eax]
  01F9A8  25 ff 00 00 00           and     eax, 0FFh
  01F9AD  83 f8 0a                 cmp     eax, 0Ah
  01F9B0  75 2b                    jnz     short loc_1F9DD
  01F9B2  85 ff                    test    edi, edi
  01F9B4  75 1b                    jnz     short loc_1F9D1
  01F9B6  8b 9a e0 47 0e 00        mov     ebx, _tokenfiles[edx]; P:\LIBMACT\tokenlib.c
  01F9BC  53                       push    ebx
  01F9BD  8b b3 8c 00 00 00        mov     esi, [ebx+8Ch]
  01F9C3  56                       push    esi
  01F9C4  68 38 15 04 00           push    (offset aLineIIsIncompl+1); "Line %i is incomplete\nin file %s\n"
  01F9C9  e8 66 c2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01F9CE  83 c4 0c                 add     esp, 0Ch
  01F9D1  8b 82 e0 47 0e 00        mov     eax, _tokenfiles[edx]; P:\LIBMACT\tokenlib.c
  01F9D7  ff 80 8c 00 00 00        inc     dword ptr [eax+8Ch]
  01F9DD  89 c8                    mov     eax, ecx
  01F9DF  e8 38 ff ff ff           call    TOKEN_CheckOverflow_; P:\LIBMACT\tokenlib.c
  01F9E4  eb a3                    jmp     short loc_1F989
  01F9E6  5f                       pop     edi
  01F9E7  5e                       pop     esi
  01F9E8  59                       pop     ecx
  01F9E9  5b                       pop     ebx
  01F9EA  c3                       retn
  01F9EB  90                       nop

TOKEN_SkipNonToken_:  ; 1F9EC
  01F9EC  53                       push    ebx
  01F9ED  51                       push    ecx
  01F9EE  56                       push    esi
  01F9EF  57                       push    edi
  01F9F0  55                       push    ebp
  01F9F1  89 c6                    mov     esi, eax
  01F9F3  89 d7                    mov     edi, edx
  01F9F5  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01F9FD  75 0d                    jnz     short loc_1FA0C
  01F9FF  68 5c 15 04 00           push    (offset aLetokenSkipnon+2); "TOKEN_SkipNonToken: not a valid tokenha"...
  01FA04  e8 2b c2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FA09  83 c4 04                 add     esp, 4
  01FA0C  8d 2c b5 00 00 00 00     lea     ebp, ds:0[esi*4]
  01FA13  89 fa                    mov     edx, edi
  01FA15  89 f0                    mov     eax, esi
  01FA17  e8 40 ff ff ff           call    TOKEN_SkipWhiteSpace_; P:\LIBMACT\tokenlib.c
  01FA1C  8b 85 e0 47 0e 00        mov     eax, ss:_tokenfiles[ebp]; P:\LIBMACT\tokenlib.c
  01FA22  8b 90 84 00 00 00        mov     edx, [eax+84h]
  01FA28  8a 12                    mov     dl, [edx]
  01FA2A  81 e2 ff 00 00 00        and     edx, 0FFh
  01FA30  83 fa 3b                 cmp     edx, 3Bh ; ';'
  01FA33  75 20                    jnz     short loc_1FA55
  01FA35  8d 90 84 00 00 00        lea     edx, [eax+84h]
  01FA3B  8b 88 88 00 00 00        mov     ecx, [eax+88h]
  01FA41  8b 02                    mov     eax, [edx]
  01FA43  31 db                    xor     ebx, ebx
  01FA45  8a 18                    mov     bl, [eax]
  01FA47  83 fb 0a                 cmp     ebx, 0Ah
  01FA4A  74 c7                    jz      short loc_1FA13
  01FA4C  39 c8                    cmp     eax, ecx
  01FA4E  73 c3                    jnb     short loc_1FA13
  01FA50  40                       inc     eax
  01FA51  89 02                    mov     [edx], eax
  01FA53  eb ec                    jmp     short loc_1FA41
  01FA55  5d                       pop     ebp
  01FA56  5f                       pop     edi
  01FA57  5e                       pop     esi
  01FA58  59                       pop     ecx
  01FA59  5b                       pop     ebx
  01FA5A  c3                       retn
  01FA5B  90                       nop

TOKEN_TokenAvailable_:  ; 1FA5C
  01FA5C  53                       push    ebx
  01FA5D  51                       push    ecx
  01FA5E  56                       push    esi
  01FA5F  57                       push    edi
  01FA60  55                       push    ebp
  01FA61  83 ec 04                 sub     esp, 4
  01FA64  89 c3                    mov     ebx, eax
  01FA66  89 d7                    mov     edi, edx
  01FA68  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FA70  75 0d                    jnz     short loc_1FA7F
  01FA72  68 8c 15 04 00           push    (offset aDletokenTokena+3); "TOKEN_TokenAvailable: not a valid token"...
  01FA77  e8 b8 c1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FA7C  83 c4 04                 add     esp, 4
  01FA7F  8d 14 9d 00 00 00 00     lea     edx, ds:0[ebx*4]
  01FA86  8b 9a e0 47 0e 00        mov     ebx, _tokenfiles[edx]; P:\LIBMACT\tokenlib.c
  01FA8C  8b 83 84 00 00 00        mov     eax, [ebx+84h]
  01FA92  89 04 24                 mov     dword ptr [esp+18h+var_18], eax
  01FA95  3b 83 88 00 00 00        cmp     eax, [ebx+88h]
  01FA9B  72 07                    jb      short loc_1FAA4
  01FA9D  31 c0                    xor     eax, eax
  01FA9F  e9 8c 00 00 00           jmp     loc_1FB30
  01FAA4  89 d6                    mov     esi, edx
  01FAA6  89 d5                    mov     ebp, edx
  01FAA8  8b 04 24                 mov     eax, dword ptr [esp+18h+var_18]
  01FAAB  8a 00                    mov     al, [eax]
  01FAAD  25 ff 00 00 00           and     eax, 0FFh
  01FAB2  83 f8 20                 cmp     eax, 20h ; ' '
  01FAB5  7f 34                    jg      short loc_1FAEB
  01FAB7  83 f8 0a                 cmp     eax, 0Ah
  01FABA  75 0f                    jnz     short loc_1FACB
  01FABC  85 ff                    test    edi, edi
  01FABE  75 0b                    jnz     short loc_1FACB
  01FAC0  31 c0                    xor     eax, eax
  01FAC2  83 c4 04                 add     esp, 4
  01FAC5  5d                       pop     ebp
  01FAC6  5f                       pop     edi
  01FAC7  5e                       pop     esi
  01FAC8  59                       pop     ecx
  01FAC9  5b                       pop     ebx
  01FACA  c3                       retn
  01FACB  8b 04 24                 mov     eax, dword ptr [esp+18h+var_18]
  01FACE  40                       inc     eax
  01FACF  8b 96 e0 47 0e 00        mov     edx, _tokenfiles[esi]; P:\LIBMACT\tokenlib.c
  01FAD5  89 04 24                 mov     dword ptr [esp+18h+var_18], eax
  01FAD8  3b 82 88 00 00 00        cmp     eax, [edx+88h]
  01FADE  72 c8                    jb      short loc_1FAA8
  01FAE0  31 c0                    xor     eax, eax
  01FAE2  83 c4 04                 add     esp, 4
  01FAE5  5d                       pop     ebp
  01FAE6  5f                       pop     edi
  01FAE7  5e                       pop     esi
  01FAE8  59                       pop     ecx
  01FAE9  5b                       pop     ebx
  01FAEA  c3                       retn
  01FAEB  83 f8 3b                 cmp     eax, 3Bh ; ';'
  01FAEE  75 3b                    jnz     short loc_1FB2B
  01FAF0  8b 85 e0 47 0e 00        mov     eax, ss:_tokenfiles[ebp]; P:\LIBMACT\tokenlib.c
  01FAF6  89 e2                    mov     edx, esp
  01FAF8  8b 88 88 00 00 00        mov     ecx, [eax+88h]
  01FAFE  8b 02                    mov     eax, [edx]
  01FB00  31 db                    xor     ebx, ebx
  01FB02  8a 18                    mov     bl, [eax]
  01FB04  83 fb 0a                 cmp     ebx, 0Ah
  01FB07  74 10                    jz      short loc_1FB19
  01FB09  39 c8                    cmp     eax, ecx
  01FB0B  72 07                    jb      short loc_1FB14
  01FB0D  b8 01 00 00 00           mov     eax, 1
  01FB12  eb 07                    jmp     short loc_1FB1B
  01FB14  40                       inc     eax
  01FB15  89 02                    mov     [edx], eax
  01FB17  eb e5                    jmp     short loc_1FAFE
  01FB19  31 c0                    xor     eax, eax
  01FB1B  83 f8 01                 cmp     eax, 1
  01FB1E  75 88                    jnz     short loc_1FAA8
  01FB20  31 c0                    xor     eax, eax
  01FB22  83 c4 04                 add     esp, 4
  01FB25  5d                       pop     ebp
  01FB26  5f                       pop     edi
  01FB27  5e                       pop     esi
  01FB28  59                       pop     ecx
  01FB29  5b                       pop     ebx
  01FB2A  c3                       retn
  01FB2B  b8 01 00 00 00           mov     eax, 1
  01FB30  83 c4 04                 add     esp, 4
  01FB33  5d                       pop     ebp
  01FB34  5f                       pop     edi
  01FB35  5e                       pop     esi
  01FB36  59                       pop     ecx
  01FB37  5b                       pop     ebx
  01FB38  c3                       retn
  01FB39  8d 40 00                 lea     eax, [eax+0]

TOKEN_CommentAvailable_:  ; 1FB3C
  01FB3C  53                       push    ebx
  01FB3D  51                       push    ecx
  01FB3E  89 c1                    mov     ecx, eax
  01FB40  89 d3                    mov     ebx, edx
  01FB42  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FB4A  75 0d                    jnz     short loc_1FB59
  01FB4C  68 bc 15 04 00           push    offset aTokenCommentav; "TOKEN_CommentAvailable: not a valid tok"...
  01FB51  e8 de c0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FB56  83 c4 04                 add     esp, 4
  01FB59  c1 e1 02                 shl     ecx, 2
  01FB5C  8b 91 e0 47 0e 00        mov     edx, _tokenfiles[ecx]; P:\LIBMACT\tokenlib.c
  01FB62  8b 82 84 00 00 00        mov     eax, [edx+84h]
  01FB68  3b 82 88 00 00 00        cmp     eax, [edx+88h]
  01FB6E  72 07                    jb      short loc_1FB77
  01FB70  31 d2                    xor     edx, edx
  01FB72  89 d0                    mov     eax, edx
  01FB74  59                       pop     ecx
  01FB75  5b                       pop     ebx
  01FB76  c3                       retn
  01FB77  31 d2                    xor     edx, edx
  01FB79  8a 10                    mov     dl, [eax]
  01FB7B  83 fa 20                 cmp     edx, 20h ; ' '
  01FB7E  7f 26                    jg      short loc_1FBA6
  01FB80  83 fa 0a                 cmp     edx, 0Ah
  01FB83  75 0b                    jnz     short loc_1FB90
  01FB85  85 db                    test    ebx, ebx
  01FB87  75 07                    jnz     short loc_1FB90
  01FB89  31 d2                    xor     edx, edx
  01FB8B  89 d0                    mov     eax, edx
  01FB8D  59                       pop     ecx
  01FB8E  5b                       pop     ebx
  01FB8F  c3                       retn
  01FB90  8b 91 e0 47 0e 00        mov     edx, _tokenfiles[ecx]; P:\LIBMACT\tokenlib.c
  01FB96  40                       inc     eax
  01FB97  3b 82 88 00 00 00        cmp     eax, [edx+88h]
  01FB9D  72 d8                    jb      short loc_1FB77
  01FB9F  31 d2                    xor     edx, edx
  01FBA1  89 d0                    mov     eax, edx
  01FBA3  59                       pop     ecx
  01FBA4  5b                       pop     ebx
  01FBA5  c3                       retn
  01FBA6  ba 01 00 00 00           mov     edx, 1
  01FBAB  89 d0                    mov     eax, edx
  01FBAD  59                       pop     ecx
  01FBAE  5b                       pop     ebx
  01FBAF  c3                       retn

TOKEN_UnGet_:  ; 1FBB0
  01FBB0  52                       push    edx
  01FBB1  89 c2                    mov     edx, eax
  01FBB3  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FBBB  75 0d                    jnz     short loc_1FBCA
  01FBBD  68 f0 15 04 00           push    (offset aInetokenUngetN+3); "TOKEN_UnGet: not a valid tokenhandle\n"
  01FBC2  e8 6d c0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FBC7  83 c4 04                 add     esp, 4
  01FBCA  8b 04 95 e0 47 0e 00     mov     eax, _tokenfiles[edx*4]; P:\LIBMACT\tokenlib.c
  01FBD1  c7 80 90 00 00 00 01 00 00 00 mov     dword ptr [eax+90h], 1
  01FBDB  5a                       pop     edx
  01FBDC  c3                       retn
  01FBDD  8d 40 00                 lea     eax, [eax+0]

TOKEN_Get_:  ; 1FBE0
  01FBE0  53                       push    ebx
  01FBE1  51                       push    ecx
  01FBE2  56                       push    esi
  01FBE3  55                       push    ebp
  01FBE4  89 c3                    mov     ebx, eax
  01FBE6  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FBEE  75 0d                    jnz     short loc_1FBFD
  01FBF0  68 18 16 04 00           push    (offset aSktokenGetNotA+2); "TOKEN_Get: not a valid tokenhandle\n"
  01FBF5  e8 3a c0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FBFA  83 c4 04                 add     esp, 4
  01FBFD  8d 34 9d 00 00 00 00     lea     esi, ds:0[ebx*4]
  01FC04  8b 86 e0 47 0e 00        mov     eax, _tokenfiles[esi]; P:\LIBMACT\tokenlib.c
  01FC0A  83 b8 90 00 00 00 00     cmp     dword ptr [eax+90h], 0
  01FC11  74 0f                    jz      short loc_1FC22
  01FC13  c7 80 90 00 00 00 00 00 00 00 mov     dword ptr [eax+90h], 0
  01FC1D  5d                       pop     ebp
  01FC1E  5e                       pop     esi
  01FC1F  59                       pop     ecx
  01FC20  5b                       pop     ebx
  01FC21  c3                       retn
  01FC22  89 d8                    mov     eax, ebx
  01FC24  e8 c3 fd ff ff           call    TOKEN_SkipNonToken_; P:\LIBMACT\tokenlib.c
  01FC29  ba 30 48 0e 00           mov     edx, offset _token; P:\LIBMACT\tokenlib.c
  01FC2E  8b 9e e0 47 0e 00        mov     ebx, _tokenfiles[esi]; P:\LIBMACT\tokenlib.c
  01FC34  8b 83 84 00 00 00        mov     eax, [ebx+84h]
  01FC3A  31 c9                    xor     ecx, ecx
  01FC3C  8a 08                    mov     cl, [eax]
  01FC3E  83 f9 20                 cmp     ecx, 20h ; ' '
  01FC41  7e 48                    jle     short loc_1FC8B
  01FC43  83 f9 3b                 cmp     ecx, 3Bh ; ';'
  01FC46  74 43                    jz      short loc_1FC8B
  01FC48  8d 48 01                 lea     ecx, [eax+1]
  01FC4B  89 8b 84 00 00 00        mov     [ebx+84h], ecx
  01FC51  8a 00                    mov     al, [eax]
  01FC53  88 02                    mov     [edx], al
  01FC55  8b 86 e0 47 0e 00        mov     eax, _tokenfiles[esi]; P:\LIBMACT\tokenlib.c
  01FC5B  8b 98 84 00 00 00        mov     ebx, [eax+84h]
  01FC61  8b a8 88 00 00 00        mov     ebp, [eax+88h]
  01FC67  42                       inc     edx
  01FC68  39 eb                    cmp     ebx, ebp
  01FC6A  74 1f                    jz      short loc_1FC8B
  01FC6C  81 fa b0 48 0e 00        cmp     edx, offset _MemInfo; P:\LIBMACT\zone.c
  01FC72  75 ba                    jnz     short loc_1FC2E
  01FC74  50                       push    eax
  01FC75  8b 98 8c 00 00 00        mov     ebx, [eax+8Ch]
  01FC7B  53                       push    ebx
  01FC7C  68 3c 16 04 00           push    offset aTokenTooLargeO; "Token too large on line %i\nin file %s"...
  01FC81  e8 ae bf ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FC86  83 c4 0c                 add     esp, 0Ch
  01FC89  eb a3                    jmp     short loc_1FC2E
  01FC8B  c6 02 00                 mov     byte ptr [edx], 0
  01FC8E  5d                       pop     ebp
  01FC8F  5e                       pop     esi
  01FC90  59                       pop     ecx
  01FC91  5b                       pop     ebx
  01FC92  c3                       retn
  01FC93  90                       nop

TOKEN_GetLine_:  ; 1FC94
  01FC94  53                       push    ebx
  01FC95  51                       push    ecx
  01FC96  56                       push    esi
  01FC97  57                       push    edi
  01FC98  89 c6                    mov     esi, eax
  01FC9A  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FCA2  75 0d                    jnz     short loc_1FCB1
  01FCA4  68 64 16 04 00           push    (offset aOtokenGetlineN+1); "TOKEN_GetLine: not a valid tokenhandle"...
  01FCA9  e8 86 bf ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FCAE  83 c4 04                 add     esp, 4
  01FCB1  8d 1c b5 00 00 00 00     lea     ebx, ds:0[esi*4]
  01FCB8  8b 83 e0 47 0e 00        mov     eax, _tokenfiles[ebx]; P:\LIBMACT\tokenlib.c
  01FCBE  83 b8 90 00 00 00 00     cmp     dword ptr [eax+90h], 0
  01FCC5  74 0f                    jz      short loc_1FCD6
  01FCC7  c7 80 90 00 00 00 00 00 00 00 mov     dword ptr [eax+90h], 0
  01FCD1  5f                       pop     edi
  01FCD2  5e                       pop     esi
  01FCD3  59                       pop     ecx
  01FCD4  5b                       pop     ebx
  01FCD5  c3                       retn
  01FCD6  89 f0                    mov     eax, esi
  01FCD8  e8 0f fd ff ff           call    TOKEN_SkipNonToken_; P:\LIBMACT\tokenlib.c
  01FCDD  8b 83 e0 47 0e 00        mov     eax, _tokenfiles[ebx]; P:\LIBMACT\tokenlib.c
  01FCE3  8d 90 84 00 00 00        lea     edx, [eax+84h]
  01FCE9  8b b8 84 00 00 00        mov     edi, [eax+84h]
  01FCEF  8b 88 88 00 00 00        mov     ecx, [eax+88h]
  01FCF5  8b 02                    mov     eax, [edx]
  01FCF7  31 db                    xor     ebx, ebx
  01FCF9  8a 18                    mov     bl, [eax]
  01FCFB  83 fb 0a                 cmp     ebx, 0Ah
  01FCFE  74 09                    jz      short loc_1FD09
  01FD00  39 c8                    cmp     eax, ecx
  01FD02  73 05                    jnb     short loc_1FD09
  01FD04  40                       inc     eax
  01FD05  89 02                    mov     [edx], eax
  01FD07  eb ec                    jmp     short loc_1FCF5
  01FD09  8b 04 b5 e0 47 0e 00     mov     eax, _tokenfiles[esi*4]; P:\LIBMACT\tokenlib.c
  01FD10  8b 90 84 00 00 00        mov     edx, [eax+84h]
  01FD16  29 fa                    sub     edx, edi
  01FD18  81 fa 80 00 00 00        cmp     edx, 80h
  01FD1E  7d 26                    jge     short loc_1FD46
  01FD20  89 d1                    mov     ecx, edx
  01FD22  89 fe                    mov     esi, edi
  01FD24  bf 30 48 0e 00           mov     edi, offset _token; P:\LIBMACT\tokenlib.c
  01FD29  57                       push    edi
  01FD2A  89 c8                    mov     eax, ecx
  01FD2C  c1 e9 02                 shr     ecx, 2
  01FD2F  f2 a5                    repne movsd
  01FD31  8a c8                    mov     cl, al
  01FD33  80 e1 03                 and     cl, 3
  01FD36  f2 a4                    repne movsb
  01FD38  5f                       pop     edi
  01FD39  30 e4                    xor     ah, ah
  01FD3B  88 a2 30 48 0e 00        mov     _token[edx], ah; P:\LIBMACT\tokenlib.c
  01FD41  5f                       pop     edi
  01FD42  5e                       pop     esi
  01FD43  59                       pop     ecx
  01FD44  5b                       pop     ebx
  01FD45  c3                       retn
  01FD46  50                       push    eax
  01FD47  8b b0 8c 00 00 00        mov     esi, [eax+8Ch]
  01FD4D  56                       push    esi
  01FD4E  68 8c 16 04 00           push    offset aTokenTooLargeO_1; "Token too large on line %i\nin file %s"...
  01FD53  e8 dc be ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FD58  83 c4 0c                 add     esp, 0Ch
  01FD5B  5f                       pop     edi
  01FD5C  5e                       pop     esi
  01FD5D  59                       pop     ecx
  01FD5E  5b                       pop     ebx
  01FD5F  c3                       retn

TOKEN_GetRaw_:  ; 1FD60
  01FD60  53                       push    ebx
  01FD61  51                       push    ecx
  01FD62  52                       push    edx
  01FD63  56                       push    esi
  01FD64  57                       push    edi
  01FD65  89 c6                    mov     esi, eax
  01FD67  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FD6F  75 0d                    jnz     short loc_1FD7E
  01FD71  68 b4 16 04 00           push    (offset aGtokenGetrawNo+1); "TOKEN_GetRaw: not a valid tokenhandle\n"
  01FD76  e8 b9 be ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FD7B  83 c4 04                 add     esp, 4
  01FD7E  ba 01 00 00 00           mov     edx, 1
  01FD83  89 f0                    mov     eax, esi
  01FD85  e8 d2 fb ff ff           call    TOKEN_SkipWhiteSpace_; P:\LIBMACT\tokenlib.c
  01FD8A  8b 04 b5 e0 47 0e 00     mov     eax, _tokenfiles[esi*4]; P:\LIBMACT\tokenlib.c
  01FD91  8d 90 84 00 00 00        lea     edx, [eax+84h]
  01FD97  8b b8 84 00 00 00        mov     edi, [eax+84h]
  01FD9D  8b 88 88 00 00 00        mov     ecx, [eax+88h]
  01FDA3  8b 02                    mov     eax, [edx]
  01FDA5  31 db                    xor     ebx, ebx
  01FDA7  8a 18                    mov     bl, [eax]
  01FDA9  83 fb 0a                 cmp     ebx, 0Ah
  01FDAC  74 09                    jz      short loc_1FDB7
  01FDAE  39 c8                    cmp     eax, ecx
  01FDB0  73 05                    jnb     short loc_1FDB7
  01FDB2  40                       inc     eax
  01FDB3  89 02                    mov     [edx], eax
  01FDB5  eb ec                    jmp     short loc_1FDA3
  01FDB7  8b 04 b5 e0 47 0e 00     mov     eax, _tokenfiles[esi*4]; P:\LIBMACT\tokenlib.c
  01FDBE  8b 88 84 00 00 00        mov     ecx, [eax+84h]
  01FDC4  29 f9                    sub     ecx, edi
  01FDC6  81 f9 80 00 00 00        cmp     ecx, 80h
  01FDCC  7d 2b                    jge     short loc_1FDF9
  01FDCE  bb 80 00 00 00           mov     ebx, 80h
  01FDD3  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01FDD8  41                       inc     ecx
  01FDD9  89 fe                    mov     esi, edi
  01FDDB  31 d2                    xor     edx, edx
  01FDDD  bf 30 48 0e 00           mov     edi, offset _token; P:\LIBMACT\tokenlib.c
  01FDE2  e8 29 be ff ff           call    memset_; set386
  01FDE7  57                       push    edi
  01FDE8  89 c8                    mov     eax, ecx
  01FDEA  c1 e9 02                 shr     ecx, 2
  01FDED  f2 a5                    repne movsd
  01FDEF  8a c8                    mov     cl, al
  01FDF1  80 e1 03                 and     cl, 3
  01FDF4  f2 a4                    repne movsb
  01FDF6  5f                       pop     edi
  01FDF7  eb 15                    jmp     short loc_1FE0E
  01FDF9  50                       push    eax
  01FDFA  8b 98 8c 00 00 00        mov     ebx, [eax+8Ch]
  01FE00  53                       push    ebx
  01FE01  68 dc 16 04 00           push    (offset aTtokenTooLarge+1); "Token too large on line %i\nin file %s"...
  01FE06  e8 29 be ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FE0B  83 c4 0c                 add     esp, 0Ch
  01FE0E  5f                       pop     edi
  01FE0F  5e                       pop     esi
  01FE10  5a                       pop     edx
  01FE11  59                       pop     ecx
  01FE12  5b                       pop     ebx
  01FE13  c3                       retn

TOKEN_GetSpecific_:  ; 1FE14
  01FE14  53                       push    ebx
  01FE15  51                       push    ecx
  01FE16  89 c3                    mov     ebx, eax
  01FE18  89 d1                    mov     ecx, edx
  01FE1A  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FE22  75 0d                    jnz     short loc_1FE31
  01FE24  68 04 17 04 00           push    (offset aRtokenGetspeci+1); "TOKEN_GetSpecific: not a valid tokenhan"...
  01FE29  e8 06 be ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FE2E  83 c4 04                 add     esp, 4
  01FE31  ba 01 00 00 00           mov     edx, 1
  01FE36  89 d8                    mov     eax, ebx
  01FE38  e8 a3 fd ff ff           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01FE3D  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01FE42  89 ca                    mov     edx, ecx
  01FE44  e8 27 04 00 00           call    strcmp_; cmp386
  01FE49  85 c0                    test    eax, eax
  01FE4B  75 e4                    jnz     short loc_1FE31
  01FE4D  59                       pop     ecx
  01FE4E  5b                       pop     ebx
  01FE4F  c3                       retn

TOKEN_GetInteger_:  ; 1FE50
  01FE50  51                       push    ecx
  01FE51  56                       push    esi
  01FE52  89 c1                    mov     ecx, eax
  01FE54  89 d6                    mov     esi, edx
  01FE56  89 da                    mov     edx, ebx
  01FE58  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FE60  75 0d                    jnz     short loc_1FE6F
  01FE62  68 30 17 04 00           push    offset aTokenGetintege; "TOKEN_GetInteger: not a valid tokenhand"...
  01FE67  e8 c8 bd ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FE6C  83 c4 04                 add     esp, 4
  01FE6F  89 c8                    mov     eax, ecx
  01FE71  e8 6a fd ff ff           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01FE76  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01FE7B  e8 91 04 00 00           call    atoi_; atoi
  01FE80  89 06                    mov     [esi], eax
  01FE82  5e                       pop     esi
  01FE83  59                       pop     ecx
  01FE84  c3                       retn
  01FE85  8d 40 00                 lea     eax, [eax+0]

TOKEN_GetDouble_:  ; 1FE88
  01FE88  51                       push    ecx
  01FE89  56                       push    esi
  01FE8A  89 c1                    mov     ecx, eax
  01FE8C  89 d6                    mov     esi, edx
  01FE8E  89 da                    mov     edx, ebx
  01FE90  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FE98  75 0d                    jnz     short loc_1FEA7
  01FE9A  68 5c 17 04 00           push    (offset aEtokenGetdoubl+1); "TOKEN_GetDouble: not a valid tokenhandl"...
  01FE9F  e8 90 bd ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FEA4  83 c4 04                 add     esp, 4
  01FEA7  89 c8                    mov     eax, ecx
  01FEA9  e8 32 fd ff ff           call    TOKEN_Get_; P:\LIBMACT\tokenlib.c
  01FEAE  b8 30 48 0e 00           mov     eax, offset _token; P:\LIBMACT\tokenlib.c
  01FEB3  31 d2                    xor     edx, edx
  01FEB5  e8 00 02 00 00           call    strtod_; strtod
  01FEBA  dd 1e                    fstp    qword ptr [esi]
  01FEBC  5e                       pop     esi
  01FEBD  59                       pop     ecx
  01FEBE  c3                       retn
  01FEBF  90                       nop

TOKEN_LinesInFile_:  ; 1FEC0
  01FEC0  53                       push    ebx
  01FEC1  51                       push    ecx
  01FEC2  52                       push    edx
  01FEC3  56                       push    esi
  01FEC4  57                       push    edi
  01FEC5  55                       push    ebp
  01FEC6  81 ec 94 00 00 00        sub     esp, 94h
  01FECC  89 c3                    mov     ebx, eax
  01FECE  83 3c 85 e0 47 0e 00 00  cmp     _tokenfiles[eax*4], 0; P:\LIBMACT\tokenlib.c
  01FED6  75 0d                    jnz     short loc_1FEE5
  01FED8  68 88 17 04 00           push    (offset aTtokenLinesinf+2); "TOKEN_LinesInFile: not a valid tokenhan"...
  01FEDD  e8 52 bd ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FEE2  83 c4 04                 add     esp, 4
  01FEE5  b9 94 00 00 00           mov     ecx, 94h
  01FEEA  89 e7                    mov     edi, esp
  01FEEC  8b 34 9d e0 47 0e 00     mov     esi, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  01FEF3  57                       push    edi
  01FEF4  89 c8                    mov     eax, ecx
  01FEF6  c1 e9 02                 shr     ecx, 2
  01FEF9  f2 a5                    repne movsd
  01FEFB  8a c8                    mov     cl, al
  01FEFD  80 e1 03                 and     cl, 3
  01FF00  f2 a4                    repne movsb
  01FF02  5f                       pop     edi
  01FF03  31 ed                    xor     ebp, ebp
  01FF05  89 d8                    mov     eax, ebx
  01FF07  be 01 00 00 00           mov     esi, 1
  01FF0C  e8 8b f9 ff ff           call    TOKEN_Reset_; P:\LIBMACT\tokenlib.c
  01FF11  89 f2                    mov     edx, esi
  01FF13  89 d8                    mov     eax, ebx
  01FF15  e8 42 fb ff ff           call    TOKEN_TokenAvailable_; P:\LIBMACT\tokenlib.c
  01FF1A  85 c0                    test    eax, eax
  01FF1C  74 0c                    jz      short loc_1FF2A
  01FF1E  89 f2                    mov     edx, esi
  01FF20  89 d8                    mov     eax, ebx
  01FF22  e8 6d fd ff ff           call    TOKEN_GetLine_; P:\LIBMACT\tokenlib.c
  01FF27  45                       inc     ebp
  01FF28  eb e7                    jmp     short loc_1FF11
  01FF2A  b9 94 00 00 00           mov     ecx, 94h
  01FF2F  89 e6                    mov     esi, esp
  01FF31  8b 3c 9d e0 47 0e 00     mov     edi, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  01FF38  57                       push    edi
  01FF39  89 c8                    mov     eax, ecx
  01FF3B  c1 e9 02                 shr     ecx, 2
  01FF3E  f2 a5                    repne movsd
  01FF40  8a c8                    mov     cl, al
  01FF42  80 e1 03                 and     cl, 3
  01FF45  f2 a4                    repne movsb
  01FF47  5f                       pop     edi
  01FF48  89 e8                    mov     eax, ebp
  01FF4A  81 c4 94 00 00 00        add     esp, 94h
  01FF50  5d                       pop     ebp
  01FF51  5f                       pop     edi
  01FF52  5e                       pop     esi
  01FF53  5a                       pop     edx
  01FF54  59                       pop     ecx
  01FF55  5b                       pop     ebx
  01FF56  c3                       retn
  01FF57  90                       nop

TOKEN_New_:  ; 1FF58
  01FF58  53                       push    ebx
  01FF59  52                       push    edx
  01FF5A  8b 15 3c 2d 04 00        mov     edx, _tokenlibrarycalled; P:\LIBMACT\tokenlib.c
  01FF60  85 d2                    test    edx, edx
  01FF62  75 1a                    jnz     short loc_1FF7E
  01FF64  bb 01 00 00 00           mov     ebx, 1
  01FF69  b8 e0 47 0e 00           mov     eax, offset _tokenfiles; P:\LIBMACT\tokenlib.c
  01FF6E  89 1d 3c 2d 04 00        mov     _tokenlibrarycalled, ebx; P:\LIBMACT\tokenlib.c
  01FF74  bb 50 00 00 00           mov     ebx, 50h ; 'P'
  01FF79  e8 92 bc ff ff           call    memset_; set386
  01FF7E  31 db                    xor     ebx, ebx
  01FF80  31 d2                    xor     edx, edx
  01FF82  83 ba e0 47 0e 00 00     cmp     _tokenfiles[edx], 0; P:\LIBMACT\tokenlib.c
  01FF89  75 15                    jnz     short loc_1FFA0
  01FF8B  b8 94 00 00 00           mov     eax, 94h
  01FF90  e8 bf bf ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01FF95  89 82 e0 47 0e 00        mov     _tokenfiles[edx], eax; P:\LIBMACT\tokenlib.c
  01FF9B  89 d8                    mov     eax, ebx
  01FF9D  5a                       pop     edx
  01FF9E  5b                       pop     ebx
  01FF9F  c3                       retn
  01FFA0  83 c2 04                 add     edx, 4
  01FFA3  43                       inc     ebx
  01FFA4  83 fa 50                 cmp     edx, 50h ; 'P'
  01FFA7  7c d9                    jl      short loc_1FF82
  01FFA9  68 b4 17 04 00           push    offset aTokenNewNoFree; "TOKEN_New: No free token file slots ava"...
  01FFAE  e8 81 bc ff ff           call    Error_; P:\LIBMACT\util_lib.c
  01FFB3  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  01FFB8  83 c4 04                 add     esp, 4
  01FFBB  5a                       pop     edx
  01FFBC  5b                       pop     ebx
  01FFBD  c3                       retn
  01FFBE  8b c0                    mov     eax, eax

TOKEN_Free_:  ; 1FFC0
  01FFC0  53                       push    ebx
  01FFC1  51                       push    ecx
  01FFC2  52                       push    edx
  01FFC3  56                       push    esi
  01FFC4  89 c2                    mov     edx, eax
  01FFC6  c1 e0 02                 shl     eax, 2
  01FFC9  8b 98 e0 47 0e 00        mov     ebx, _tokenfiles[eax]; P:\LIBMACT\tokenlib.c
  01FFCF  85 db                    test    ebx, ebx
  01FFD1  74 28                    jz      short loc_1FFFB
  01FFD3  8b 8b 80 00 00 00        mov     ecx, [ebx+80h]
  01FFD9  89 d8                    mov     eax, ebx
  01FFDB  85 c9                    test    ecx, ecx
  01FFDD  74 07                    jz      short loc_1FFE6
  01FFDF  89 c8                    mov     eax, ecx
  01FFE1  e8 b6 bf ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01FFE6  8b 04 95 e0 47 0e 00     mov     eax, _tokenfiles[edx*4]; P:\LIBMACT\tokenlib.c
  01FFED  31 f6                    xor     esi, esi
  01FFEF  e8 a8 bf ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  01FFF4  89 34 95 e0 47 0e 00     mov     _tokenfiles[edx*4], esi; P:\LIBMACT\tokenlib.c
  01FFFB  5e                       pop     esi
  01FFFC  5a                       pop     edx
  01FFFD  59                       pop     ecx
  01FFFE  5b                       pop     ebx
  01FFFF  c3                       retn

TOKEN_Parse_:  ; 20000
  020000  51                       push    ecx
  020001  56                       push    esi
  020002  57                       push    edi
  020003  83 ec 04                 sub     esp, 4
  020006  89 c6                    mov     esi, eax
  020008  89 1c 24                 mov     [esp+10h+var_10], ebx
  02000B  e8 48 ff ff ff           call    TOKEN_New_; P:\LIBMACT\tokenlib.c
  020010  89 c3                    mov     ebx, eax
  020012  89 d0                    mov     eax, edx
  020014  e8 3b bf ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  020019  8b 3c 9d e0 47 0e 00     mov     edi, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  020020  89 87 80 00 00 00        mov     [edi+80h], eax
  020026  8b 3c 9d e0 47 0e 00     mov     edi, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  02002D  89 d1                    mov     ecx, edx
  02002F  8b bf 80 00 00 00        mov     edi, [edi+80h]
  020035  57                       push    edi
  020036  89 c8                    mov     eax, ecx
  020038  c1 e9 02                 shr     ecx, 2
  02003B  f2 a5                    repne movsd
  02003D  8a c8                    mov     cl, al
  02003F  80 e1 03                 and     cl, 3
  020042  f2 a4                    repne movsb
  020044  5f                       pop     edi
  020045  89 d8                    mov     eax, ebx
  020047  e8 50 f8 ff ff           call    TOKEN_Reset_; P:\LIBMACT\tokenlib.c
  02004C  8b 04 9d e0 47 0e 00     mov     eax, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  020053  8b b0 84 00 00 00        mov     esi, [eax+84h]
  020059  01 f2                    add     edx, esi
  02005B  89 90 88 00 00 00        mov     [eax+88h], edx
  020061  8b 34 24                 mov     esi, [esp+10h+var_10]
  020064  8b 3c 9d e0 47 0e 00     mov     edi, _tokenfiles[ebx*4]; P:\LIBMACT\tokenlib.c
  02006B  57                       push    edi
  02006C  8a 06                    mov     al, [esi]
  02006E  88 07                    mov     [edi], al
  020070  3c 00                    cmp     al, 0
  020072  74 10                    jz      short loc_20084
  020074  8a 46 01                 mov     al, [esi+1]
  020077  83 c6 02                 add     esi, 2
  02007A  88 47 01                 mov     [edi+1], al
  02007D  83 c7 02                 add     edi, 2
  020080  3c 00                    cmp     al, 0
  020082  75 e8                    jnz     short loc_2006C
  020084  5f                       pop     edi
  020085  89 d8                    mov     eax, ebx
  020087  83 c4 04                 add     esp, 4
  02008A  5f                       pop     edi
  02008B  5e                       pop     esi
  02008C  59                       pop     ecx
  02008D  c3                       retn
  02008E  8b c0                    mov     eax, eax

TOKEN_Load_:  ; 20090
  020090  53                       push    ebx
  020091  52                       push    edx
  020092  83 ec 04                 sub     esp, 4
  020095  89 c3                    mov     ebx, eax
  020097  89 e2                    mov     edx, esp
  020099  e8 ca d7 ff ff           call    LoadFile_; P:\LIBMACT\file_lib.c
  02009E  89 c2                    mov     edx, eax
  0200A0  8b 04 24                 mov     eax, [esp+0Ch+var_C]
  0200A3  e8 58 ff ff ff           call    TOKEN_Parse_; P:\LIBMACT\tokenlib.c
  0200A8  89 c3                    mov     ebx, eax
  0200AA  8b 04 24                 mov     eax, [esp+0Ch+var_C]
  0200AD  e8 ea be ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0200B2  89 d8                    mov     eax, ebx
  0200B4  83 c4 04                 add     esp, 4
  0200B7  5a                       pop     edx
  0200B8  5b                       pop     ebx
  0200B9  c3                       retn
