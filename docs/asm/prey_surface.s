
SURFACE_PreCalculateBlock_:  ; 15A60
  015A60  56                       push    esi
  015A61  57                       push    edi
  015A62  55                       push    ebp
  015A63  83 ec 14                 sub     esp, 14h
  015A66  89 44 24 10              mov     [esp+20h+var_10], eax
  015A6A  31 c0                    xor     eax, eax
  015A6C  88 c8                    mov     al, cl
  015A6E  0f b6 fa                 movzx   edi, dl
  015A71  89 c2                    mov     edx, eax
  015A73  29 fa                    sub     edx, edi
  015A75  31 c9                    xor     ecx, ecx
  015A77  c1 e2 10                 shl     edx, 10h
  015A7A  8a 4c 24 2c              mov     cl, [esp+20h+arg_8]
  015A7E  89 d0                    mov     eax, edx
  015A80  c1 fa 1f                 sar     edx, 1Fh
  015A83  f7 f9                    idiv    ecx
  015A85  89 44 24 04              mov     [esp+20h+var_1C], eax
  015A89  31 c0                    xor     eax, eax
  015A8B  8a 44 24 24              mov     al, [esp+20h+arg_0]
  015A8F  0f b6 eb                 movzx   ebp, bl
  015A92  89 c2                    mov     edx, eax
  015A94  29 ea                    sub     edx, ebp
  015A96  c1 e2 10                 shl     edx, 10h
  015A99  89 d0                    mov     eax, edx
  015A9B  c1 fa 1f                 sar     edx, 1Fh
  015A9E  f7 f9                    idiv    ecx
  015AA0  89 44 24 08              mov     [esp+20h+var_18], eax
  015AA4  8b 44 24 04              mov     eax, [esp+20h+var_1C]
  015AA8  c1 e7 10                 shl     edi, 10h
  015AAB  d1 f8                    sar     eax, 1
  015AAD  c1 e5 10                 shl     ebp, 10h
  015AB0  01 c7                    add     edi, eax
  015AB2  8b 44 24 08              mov     eax, [esp+20h+var_18]
  015AB6  31 d2                    xor     edx, edx
  015AB8  d1 f8                    sar     eax, 1
  015ABA  89 54 24 0c              mov     [esp+20h+var_14], edx
  015ABE  01 c5                    add     ebp, eax
  015AC0  eb 62                    jmp     short loc_15B24
  015AC2  89 ea                    mov     edx, ebp
  015AC4  31 c9                    xor     ecx, ecx
  015AC6  29 fa                    sub     edx, edi
  015AC8  8a 4c 24 28              mov     cl, [esp+20h+arg_4]
  015ACC  89 d0                    mov     eax, edx
  015ACE  c1 fa 1f                 sar     edx, 1Fh
  015AD1  f7 f9                    idiv    ecx
  015AD3  8b 5c 24 10              mov     ebx, [esp+20h+var_10]
  015AD7  89 c2                    mov     edx, eax
  015AD9  89 c6                    mov     esi, eax
  015ADB  d1 fa                    sar     edx, 1
  015ADD  31 c0                    xor     eax, eax
  015ADF  01 fa                    add     edx, edi
  015AE1  eb 12                    jmp     short loc_15AF5
  015AE3  89 d1                    mov     ecx, edx
  015AE5  c1 f9 10                 sar     ecx, 10h
  015AE8  43                       inc     ebx
  015AE9  89 0c 24                 mov     [esp+20h+var_20], ecx
  015AEC  40                       inc     eax
  015AED  8a 0c 24                 mov     cl, byte ptr [esp+20h+var_20]
  015AF0  01 f2                    add     edx, esi
  015AF2  88 4b ff                 mov     [ebx-1], cl
  015AF5  31 c9                    xor     ecx, ecx
  015AF7  8a 4c 24 28              mov     cl, [esp+20h+arg_4]
  015AFB  39 c8                    cmp     eax, ecx
  015AFD  7c e4                    jl      short loc_15AE3
  015AFF  8b 74 24 08              mov     esi, [esp+20h+var_18]
  015B03  8b 5c 24 0c              mov     ebx, [esp+20h+var_14]
  015B07  8b 4c 24 04              mov     ecx, [esp+20h+var_1C]
  015B0B  31 c0                    xor     eax, eax
  015B0D  8b 54 24 10              mov     edx, [esp+20h+var_10]
  015B11  8a 44 24 28              mov     al, [esp+20h+arg_4]
  015B15  43                       inc     ebx
  015B16  01 f5                    add     ebp, esi
  015B18  01 cf                    add     edi, ecx
  015B1A  01 c2                    add     edx, eax
  015B1C  89 5c 24 0c              mov     [esp+20h+var_14], ebx
  015B20  89 54 24 10              mov     [esp+20h+var_10], edx
  015B24  31 c0                    xor     eax, eax
  015B26  8b 5c 24 0c              mov     ebx, [esp+20h+var_14]
  015B2A  8a 44 24 2c              mov     al, [esp+20h+arg_8]
  015B2E  39 d8                    cmp     eax, ebx
  015B30  7f 90                    jg      short loc_15AC2
  015B32  83 c4 14                 add     esp, 14h
  015B35  5d                       pop     ebp
  015B36  5f                       pop     edi
  015B37  5e                       pop     esi
  015B38  c2 0c 00                 retn    0Ch
  015B3B  90                       nop

SURFACE_CalculateBlock_:  ; 15B3C
  015B3C  56                       push    esi
  015B3D  57                       push    edi
  015B3E  55                       push    ebp
  015B3F  83 ec 1c                 sub     esp, 1Ch
  015B42  89 44 24 04              mov     [esp+28h+var_24], eax
  015B46  89 54 24 08              mov     [esp+28h+var_20], edx
  015B4A  89 5c 24 0c              mov     [esp+28h+var_1C], ebx
  015B4E  89 cd                    mov     ebp, ecx
  015B50  31 c0                    xor     eax, eax
  015B52  66 8b 44 24 30           mov     ax, [esp+28h+arg_4]
  015B57  8b 35 20 26 04 00        mov     esi, _prelitmap; D:\SOURCE\PREY\surface.c
  015B5D  c1 e0 08                 shl     eax, 8
  015B60  01 c6                    add     esi, eax
  015B62  31 c0                    xor     eax, eax
  015B64  8a 44 24 34              mov     al, [esp+28h+arg_8]
  015B68  8b 54 24 04              mov     edx, [esp+28h+var_24]
  015B6C  01 c0                    add     eax, eax
  015B6E  01 d0                    add     eax, edx
  015B70  8b 40 02                 mov     eax, [eax+2]
  015B73  c1 f8 10                 sar     eax, 10h
  015B76  01 c2                    add     edx, eax
  015B78  8b 44 24 04              mov     eax, [esp+28h+var_24]
  015B7C  89 54 24 14              mov     [esp+28h+var_14], edx
  015B80  31 d2                    xor     edx, edx
  015B82  8a 50 01                 mov     dl, [eax+1]
  015B85  8a 44 24 34              mov     al, [esp+28h+arg_8]
  015B89  88 c1                    mov     cl, al
  015B8B  d3 fa                    sar     edx, cl
  015B8D  8b 4c 24 04              mov     ecx, [esp+28h+var_24]
  015B91  31 db                    xor     ebx, ebx
  015B93  8a 19                    mov     bl, [ecx]
  015B95  88 c1                    mov     cl, al
  015B97  89 d8                    mov     eax, ebx
  015B99  d3 f8                    sar     eax, cl
  015B9B  0f af c2                 imul    eax, edx
  015B9E  31 db                    xor     ebx, ebx
  015BA0  8b 4c 24 2c              mov     ecx, [esp+28h+arg_0]
  015BA4  48                       dec     eax
  015BA5  89 1c 24                 mov     [esp+28h+var_28], ebx
  015BA8  89 44 24 10              mov     [esp+28h+var_18], eax
  015BAC  85 c9                    test    ecx, ecx
  015BAE  0f 8e 7a 00 00 00        jle     loc_15C2E
  015BB4  8b 54 24 08              mov     edx, [esp+28h+var_20]
  015BB8  8b 5c 24 0c              mov     ebx, [esp+28h+var_1C]
  015BBC  31 c0                    xor     eax, eax
  015BBE  85 ed                    test    ebp, ebp
  015BC0  7e 37                    jle     short loc_15BF9
  015BC2  8b 4c 24 10              mov     ecx, [esp+28h+var_18]
  015BC6  8b 7c 24 14              mov     edi, [esp+28h+var_14]
  015BCA  21 d9                    and     ecx, ebx
  015BCC  8a 0c 39                 mov     cl, [ecx+edi]
  015BCF  88 4c 24 18              mov     [esp+28h+var_10], cl
  015BD3  31 c9                    xor     ecx, ecx
  015BD5  8a 0e                    mov     cl, [esi]
  015BD7  c1 f9 03                 sar     ecx, 3
  015BDA  8b 3d 38 33 0d 00        mov     edi, _colormap; D:\SOURCE\PREY\surface.c
  015BE0  c1 e1 08                 shl     ecx, 8
  015BE3  01 cf                    add     edi, ecx
  015BE5  31 c9                    xor     ecx, ecx
  015BE7  46                       inc     esi
  015BE8  8a 4c 24 18              mov     cl, [esp+28h+var_10]
  015BEC  42                       inc     edx
  015BED  40                       inc     eax
  015BEE  8a 0c 39                 mov     cl, [ecx+edi]
  015BF1  43                       inc     ebx
  015BF2  88 4a ff                 mov     [edx-1], cl
  015BF5  39 e8                    cmp     eax, ebp
  015BF7  7c c9                    jl      short loc_15BC2
  015BF9  8b 54 24 04              mov     edx, [esp+28h+var_24]
  015BFD  8a 4c 24 34              mov     cl, [esp+28h+arg_8]
  015C01  8b 7c 24 0c              mov     edi, [esp+28h+var_1C]
  015C05  8b 1c 24                 mov     ebx, [esp+28h+var_28]
  015C08  31 c0                    xor     eax, eax
  015C0A  43                       inc     ebx
  015C0B  8a 02                    mov     al, [edx]
  015C0D  8b 54 24 08              mov     edx, [esp+28h+var_20]
  015C11  d3 f8                    sar     eax, cl
  015C13  89 1c 24                 mov     [esp+28h+var_28], ebx
  015C16  01 c7                    add     edi, eax
  015C18  8b 44 24 38              mov     eax, [esp+28h+arg_C]
  015C1C  8b 4c 24 2c              mov     ecx, [esp+28h+arg_0]
  015C20  01 c2                    add     edx, eax
  015C22  89 7c 24 0c              mov     [esp+28h+var_1C], edi
  015C26  89 54 24 08              mov     [esp+28h+var_20], edx
  015C2A  39 cb                    cmp     ebx, ecx
  015C2C  7c 86                    jl      short loc_15BB4
  015C2E  83 c4 1c                 add     esp, 1Ch
  015C31  5d                       pop     ebp
  015C32  5f                       pop     edi
  015C33  5e                       pop     esi
  015C34  c2 10 00                 retn    10h
  015C37  90                       nop

SURFACE_CalculateShadeBlock_:  ; 15C38
  015C38  56                       push    esi
  015C39  57                       push    edi
  015C3A  55                       push    ebp
  015C3B  83 ec 0c                 sub     esp, 0Ch
  015C3E  89 c5                    mov     ebp, eax
  015C40  31 c0                    xor     eax, eax
  015C42  8a 44 24 1c              mov     al, [esp+18h+arg_0]
  015C46  8b 7c 45 02              mov     edi, [ebp+eax*2+2]
  015C4A  31 c0                    xor     eax, eax
  015C4C  88 c8                    mov     al, cl
  015C4E  8b 0d 38 33 0d 00        mov     ecx, _colormap; D:\SOURCE\PREY\surface.c
  015C54  c1 e0 08                 shl     eax, 8
  015C57  01 c1                    add     ecx, eax
  015C59  be 10 00 00 00           mov     esi, 10h
  015C5E  89 4c 24 08              mov     [esp+18h+var_10], ecx
  015C62  8a 4c 24 1c              mov     cl, [esp+18h+arg_0]
  015C66  c1 ff 10                 sar     edi, 10h
  015C69  d3 fe                    sar     esi, cl
  015C6B  31 c9                    xor     ecx, ecx
  015C6D  01 ef                    add     edi, ebp
  015C6F  89 0c 24                 mov     [esp+18h+var_18], ecx
  015C72  85 f6                    test    esi, esi
  015C74  7e 4f                    jle     short loc_15CC5
  015C76  8b 44 24 20              mov     eax, [esp+18h+arg_4]
  015C7A  29 f0                    sub     eax, esi
  015C7C  89 44 24 04              mov     [esp+18h+var_14], eax
  015C80  31 c0                    xor     eax, eax
  015C82  85 f6                    test    esi, esi
  015C84  7e 1f                    jle     short loc_15CA5
  015C86  8b 4c 24 24              mov     ecx, [esp+18h+arg_8]
  015C8A  21 d9                    and     ecx, ebx
  015C8C  43                       inc     ebx
  015C8D  8a 0c 39                 mov     cl, [ecx+edi]
  015C90  81 e1 ff 00 00 00        and     ecx, 0FFh
  015C96  03 4c 24 08              add     ecx, [esp+18h+var_10]
  015C9A  42                       inc     edx
  015C9B  8a 09                    mov     cl, [ecx]
  015C9D  40                       inc     eax
  015C9E  88 4a ff                 mov     [edx-1], cl
  015CA1  39 f0                    cmp     eax, esi
  015CA3  7c e1                    jl      short loc_15C86
  015CA5  31 c0                    xor     eax, eax
  015CA7  8a 4c 24 1c              mov     cl, [esp+18h+arg_0]
  015CAB  8a 45 00                 mov     al, [ebp+0]
  015CAE  d3 f8                    sar     eax, cl
  015CB0  8b 0c 24                 mov     ecx, [esp+18h+var_18]
  015CB3  29 f0                    sub     eax, esi
  015CB5  41                       inc     ecx
  015CB6  01 c3                    add     ebx, eax
  015CB8  8b 44 24 04              mov     eax, [esp+18h+var_14]
  015CBC  89 0c 24                 mov     [esp+18h+var_18], ecx
  015CBF  01 c2                    add     edx, eax
  015CC1  39 ce                    cmp     esi, ecx
  015CC3  7f bb                    jg      short loc_15C80
  015CC5  83 c4 0c                 add     esp, 0Ch
  015CC8  5d                       pop     ebp
  015CC9  5f                       pop     edi
  015CCA  5e                       pop     esi
  015CCB  c2 0c 00                 retn    0Ch
  015CCE  8b c0                    mov     eax, eax

SURFACE_Create_:  ; 15CD0
  015CD0  51                       push    ecx
  015CD1  56                       push    esi
  015CD2  57                       push    edi
  015CD3  55                       push    ebp
  015CD4  83 ec 3c                 sub     esp, 3Ch
  015CD7  89 44 24 1c              mov     [esp+4Ch+var_30], eax
  015CDB  89 d6                    mov     esi, edx
  015CDD  89 df                    mov     edi, ebx
  015CDF  83 7c 24 60 04           cmp     [esp+4Ch+arg_10], 4
  015CE4  7e 0d                    jle     short loc_15CF3
  015CE6  68 84 03 04 00           push    offset aSurfaceCreateM; "SURFACE_Create: miplevel above BLOCKSHI"...
  015CEB  e8 44 5f 00 00           call    Error_; P:\LIBMACT\util_lib.c
  015CF0  83 c4 04                 add     esp, 4
  015CF3  8a 4c 24 60              mov     cl, byte ptr [esp+4Ch+arg_10]
  015CF7  31 c0                    xor     eax, eax
  015CF9  31 db                    xor     ebx, ebx
  015CFB  8a 07                    mov     al, [edi]
  015CFD  8a 5f 01                 mov     bl, [edi+1]
  015D00  89 c5                    mov     ebp, eax
  015D02  d3 fb                    sar     ebx, cl
  015D04  d3 fd                    sar     ebp, cl
  015D06  0f af dd                 imul    ebx, ebp
  015D09  d9 44 24 54              fld     [esp+4Ch+arg_4]
  015D0D  d9 c0                    fld     st
  015D0F  e8 3e 72 00 00           call    __CHP; fchop
  015D14  4b                       dec     ebx
  015D15  db 1c 24                 fistp   [esp+4Ch+var_4C]
  015D18  89 5c 24 20              mov     [esp+4Ch+var_2C], ebx
  015D1C  8b 1c 24                 mov     ebx, [esp+4Ch+var_4C]
  015D1F  0f af d8                 imul    ebx, eax
  015D22  d9 44 24 50              fld     [esp+4Ch+arg_0]
  015D26  d9 c0                    fld     st
  015D28  d9 44 24 58              fld     [esp+4Ch+arg_8]
  015D2C  d9 44 24 5c              fld     [esp+4Ch+arg_C]
  015D30  d9 ca                    fxch    st(2)
  015D32  e8 1b 72 00 00           call    __CHP; fchop
  015D37  db 1c 24                 fistp   [esp+4Ch+var_4C]
  015D3A  de e2                    fsubrp  st(2), st
  015D3C  8b 4c 24 60              mov     ecx, [esp+4Ch+arg_10]
  015D40  de e2                    fsubrp  st(2), st
  015D42  01 c9                    add     ecx, ecx
  015D44  8b 04 24                 mov     eax, [esp+4Ch+var_4C]
  015D47  d3 fb                    sar     ebx, cl
  015D49  8a 4c 24 60              mov     cl, byte ptr [esp+4Ch+arg_10]
  015D4D  e8 00 72 00 00           call    __CHP; fchop
  015D52  d3 f8                    sar     eax, cl
  015D54  db 5c 24 28              fistp   [esp+4Ch+var_24]
  015D58  01 c3                    add     ebx, eax
  015D5A  8b 44 24 20              mov     eax, [esp+4Ch+var_2C]
  015D5E  89 d9                    mov     ecx, ebx
  015D60  89 5c 24 2c              mov     [esp+4Ch+var_20], ebx
  015D64  21 c1                    and     ecx, eax
  015D66  8b 44 24 28              mov     eax, [esp+4Ch+var_24]
  015D6A  89 4c 24 2c              mov     [esp+4Ch+var_20], ecx
  015D6E  c1 f8 04                 sar     eax, 4
  015D71  8a 4c 24 60              mov     cl, byte ptr [esp+4Ch+arg_10]
  015D75  89 44 24 08              mov     [esp+4Ch+var_44], eax
  015D79  8b 44 24 28              mov     eax, [esp+4Ch+var_24]
  015D7D  e8 d0 71 00 00           call    __CHP; fchop
  015D82  d3 f8                    sar     eax, cl
  015D84  db 5c 24 10              fistp   [esp+4Ch+var_3C]
  015D88  89 44 24 24              mov     [esp+4Ch+var_28], eax
  015D8C  8b 44 24 10              mov     eax, [esp+4Ch+var_3C]
  015D90  8b 6c 24 24              mov     ebp, [esp+4Ch+var_28]
  015D94  d3 f8                    sar     eax, cl
  015D96  83 fd 01                 cmp     ebp, 1
  015D99  7d 08                    jge     short loc_15DA3
  015D9B  c7 44 24 24 01 00 00 00  mov     [esp+4Ch+var_28], 1
  015DA3  83 f8 01                 cmp     eax, 1
  015DA6  7d 05                    jge     short loc_15DAD
  015DA8  b8 01 00 00 00           mov     eax, 1
  015DAD  0f af 44 24 24           imul    eax, [esp+4Ch+var_28]
  015DB2  ba 68 00 00 00           mov     edx, 68h ; 'h'
  015DB7  89 f1                    mov     ecx, esi
  015DB9  8b 1d 34 33 0d 00        mov     ebx, _surfacezone; D:\SOURCE\PREY\surface.c
  015DBF  e8 34 a9 00 00           call    Z_Malloc_; P:\LIBMACT\zone.c
  015DC4  8b 4c 24 60              mov     ecx, [esp+4Ch+arg_10]
  015DC8  89 44 24 18              mov     [esp+4Ch+var_34], eax
  015DCC  89 06                    mov     [esi], eax
  015DCE  b8 04 00 00 00           mov     eax, 4
  015DD3  8b 6c 24 10              mov     ebp, [esp+4Ch+var_3C]
  015DD7  29 c8                    sub     eax, ecx
  015DD9  8b 5c 24 24              mov     ebx, [esp+4Ch+var_28]
  015DDD  88 c1                    mov     cl, al
  015DDF  31 f6                    xor     esi, esi
  015DE1  d3 e3                    shl     ebx, cl
  015DE3  89 74 24 14              mov     [esp+4Ch+var_38], esi
  015DE7  89 5c 24 0c              mov     [esp+4Ch+var_40], ebx
  015DEB  85 ed                    test    ebp, ebp
  015DED  0f 8e d5 00 00 00        jle     loc_15EC8
  015DF3  8a 4c 24 60              mov     cl, byte ptr [esp+4Ch+arg_10]
  015DF7  bb 10 00 00 00           mov     ebx, 10h
  015DFC  d3 fb                    sar     ebx, cl
  015DFE  89 44 24 04              mov     [esp+4Ch+var_48], eax
  015E02  89 5c 24 30              mov     [esp+4Ch+var_1C], ebx
  015E06  8b 44 24 1c              mov     eax, [esp+4Ch+var_30]
  015E0A  8b 74 24 18              mov     esi, [esp+4Ch+var_34]
  015E0E  8b 54 24 28              mov     edx, [esp+4Ch+var_24]
  015E12  31 ed                    xor     ebp, ebp
  015E14  89 44 24 38              mov     [esp+4Ch+var_14], eax
  015E18  89 6c 24 34              mov     [esp+4Ch+var_18], ebp
  015E1C  85 d2                    test    edx, edx
  015E1E  7e 5b                    jle     short loc_15E7B
  015E20  8b 5c 24 20              mov     ebx, [esp+4Ch+var_2C]
  015E24  53                       push    ebx
  015E25  8b 4c 24 28              mov     ecx, [esp+50h+var_28]
  015E29  31 c0                    xor     eax, eax
  015E2B  51                       push    ecx
  015E2C  8a 44 24 68              mov     al, byte ptr [esp+54h+arg_10]
  015E30  8b 5c 24 40              mov     ebx, [esp+54h+var_14]
  015E34  50                       push    eax
  015E35  31 c0                    xor     eax, eax
  015E37  8a 03                    mov     al, [ebx]
  015E39  31 db                    xor     ebx, ebx
  015E3B  8a 4c 24 6c              mov     cl, byte ptr [esp+58h+arg_10]
  015E3F  8a 1f                    mov     bl, [edi]
  015E41  d3 fb                    sar     ebx, cl
  015E43  8b 54 24 38              mov     edx, [esp+58h+var_20]
  015E47  4b                       dec     ebx
  015E48  89 c1                    mov     ecx, eax
  015E4A  21 eb                    and     ebx, ebp
  015E4C  89 f8                    mov     eax, edi
  015E4E  01 d3                    add     ebx, edx
  015E50  89 f2                    mov     edx, esi
  015E52  e8 e1 fd ff ff           call    SURFACE_CalculateShadeBlock_; D:\SOURCE\PREY\surface.c
  015E57  8b 5c 24 30              mov     ebx, [esp+4Ch+var_1C]
  015E5B  8b 4c 24 38              mov     ecx, [esp+4Ch+var_14]
  015E5F  8b 54 24 34              mov     edx, [esp+4Ch+var_18]
  015E63  41                       inc     ecx
  015E64  83 c2 10                 add     edx, 10h
  015E67  01 dd                    add     ebp, ebx
  015E69  01 de                    add     esi, ebx
  015E6B  8b 5c 24 28              mov     ebx, [esp+4Ch+var_24]
  015E6F  89 4c 24 38              mov     [esp+4Ch+var_14], ecx
  015E73  89 54 24 34              mov     [esp+4Ch+var_18], edx
  015E77  39 da                    cmp     edx, ebx
  015E79  7c a5                    jl      short loc_15E20
  015E7B  8a 4c 24 60              mov     cl, byte ptr [esp+4Ch+arg_10]
  015E7F  8b 54 24 2c              mov     edx, [esp+4Ch+var_20]
  015E83  8b 5c 24 1c              mov     ebx, [esp+4Ch+var_30]
  015E87  31 c0                    xor     eax, eax
  015E89  8b 74 24 14              mov     esi, [esp+4Ch+var_38]
  015E8D  8a 07                    mov     al, [edi]
  015E8F  8b 6c 24 10              mov     ebp, [esp+4Ch+var_3C]
  015E93  d3 f8                    sar     eax, cl
  015E95  8a 4c 24 04              mov     cl, byte ptr [esp+4Ch+var_48]
  015E99  83 c6 10                 add     esi, 10h
  015E9C  d3 e0                    shl     eax, cl
  015E9E  89 74 24 14              mov     [esp+4Ch+var_38], esi
  015EA2  01 c2                    add     edx, eax
  015EA4  8b 44 24 08              mov     eax, [esp+4Ch+var_44]
  015EA8  8b 4c 24 18              mov     ecx, [esp+4Ch+var_34]
  015EAC  01 c3                    add     ebx, eax
  015EAE  8b 44 24 0c              mov     eax, [esp+4Ch+var_40]
  015EB2  89 54 24 2c              mov     [esp+4Ch+var_20], edx
  015EB6  01 c1                    add     ecx, eax
  015EB8  89 5c 24 1c              mov     [esp+4Ch+var_30], ebx
  015EBC  89 4c 24 18              mov     [esp+4Ch+var_34], ecx
  015EC0  39 ee                    cmp     esi, ebp
  015EC2  0f 8c 3e ff ff ff        jl      loc_15E06
  015EC8  83 c4 3c                 add     esp, 3Ch
  015ECB  5d                       pop     ebp
  015ECC  5f                       pop     edi
  015ECD  5e                       pop     esi
  015ECE  59                       pop     ecx
  015ECF  c2 14 00                 retn    14h
  015ED2  8b c0                    mov     eax, eax

SURFACE_InitMapList_:  ; 15ED4
  015ED4  52                       push    edx
  015ED5  31 d2                    xor     edx, edx
  015ED7  b8 60 ea 00 00           mov     eax, 0EA60h
  015EDC  89 15 30 33 0d 00        mov     _shademapsize, edx; D:\SOURCE\PREY\surface.c
  015EE2  89 15 2c 26 04 00        mov     _numshademaps, edx; D:\SOURCE\PREY\surface.c
  015EE8  e8 67 60 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  015EED  a3 28 26 04 00           mov     _shademapsused, eax; D:\SOURCE\PREY\surface.c
  015EF2  5a                       pop     edx
  015EF3  c3                       retn

SURFACE_FreeMapList_:  ; 15EF4
  015EF4  a1 28 26 04 00           mov     eax, _shademapsused; D:\SOURCE\PREY\surface.c
  015EF9  e8 9e 60 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  015EFE  68 b8 03 04 00           push    (offset aSurfaceCleanin+3); "SURFACE: Cleaning Up\n"
  015F03  e8 64 1a 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  015F08  83 c4 04                 add     esp, 4
  015F0B  c3                       retn

SURFACE_InMapList_:  ; 15F0C
  015F0C  53                       push    ebx
  015F0D  51                       push    ecx
  015F0E  52                       push    edx
  015F0F  56                       push    esi
  015F10  57                       push    edi
  015F11  8b 3d 28 26 04 00        mov     edi, _shademapsused; D:\SOURCE\PREY\surface.c
  015F17  89 c6                    mov     esi, eax
  015F19  8b 1d 2c 26 04 00        mov     ebx, _numshademaps; D:\SOURCE\PREY\surface.c
  015F1F  31 d2                    xor     edx, edx
  015F21  85 db                    test    ebx, ebx
  015F23  7e 1c                    jle     short loc_15F41
  015F25  8d 0c 9d 00 00 00 00     lea     ecx, ds:0[ebx*4]
  015F2C  31 c0                    xor     eax, eax
  015F2E  89 fb                    mov     ebx, edi
  015F30  3b 34 03                 cmp     esi, [ebx+eax]
  015F33  75 04                    jnz     short loc_15F39
  015F35  89 d0                    mov     eax, edx
  015F37  eb 0d                    jmp     short loc_15F46
  015F39  83 c0 04                 add     eax, 4
  015F3C  42                       inc     edx
  015F3D  39 c8                    cmp     eax, ecx
  015F3F  7c ef                    jl      short loc_15F30
  015F41  b8 ff ff ff ff           mov     eax, 0FFFFFFFFh
  015F46  89 3d 28 26 04 00        mov     _shademapsused, edi; D:\SOURCE\PREY\surface.c
  015F4C  5f                       pop     edi
  015F4D  5e                       pop     esi
  015F4E  5a                       pop     edx
  015F4F  59                       pop     ecx
  015F50  5b                       pop     ebx
  015F51  c3                       retn
  015F52  8b c0                    mov     eax, eax

SURFACE_AddMapToList_:  ; 15F54
  015F54  53                       push    ebx
  015F55  51                       push    ecx
  015F56  52                       push    edx
  015F57  56                       push    esi
  015F58  57                       push    edi
  015F59  83 ec 04                 sub     esp, 4
  015F5C  8b 3d 28 26 04 00        mov     edi, _shademapsused; D:\SOURCE\PREY\surface.c
  015F62  89 04 24                 mov     [esp+18h+var_18], eax
  015F65  8b 1d 2c 26 04 00        mov     ebx, _numshademaps; D:\SOURCE\PREY\surface.c
  015F6B  89 c6                    mov     esi, eax
  015F6D  31 d2                    xor     edx, edx
  015F6F  85 db                    test    ebx, ebx
  015F71  7e 1c                    jle     short loc_15F8F
  015F73  8d 0c 9d 00 00 00 00     lea     ecx, ds:0[ebx*4]
  015F7A  31 c0                    xor     eax, eax
  015F7C  89 fb                    mov     ebx, edi
  015F7E  3b 34 03                 cmp     esi, [ebx+eax]
  015F81  75 04                    jnz     short loc_15F87
  015F83  89 d1                    mov     ecx, edx
  015F85  eb 0d                    jmp     short loc_15F94
  015F87  83 c0 04                 add     eax, 4
  015F8A  42                       inc     edx
  015F8B  39 c8                    cmp     eax, ecx
  015F8D  7c ef                    jl      short loc_15F7E
  015F8F  b9 ff ff ff ff           mov     ecx, 0FFFFFFFFh
  015F94  89 ca                    mov     edx, ecx
  015F96  89 3d 28 26 04 00        mov     _shademapsused, edi; D:\SOURCE\PREY\surface.c
  015F9C  85 c9                    test    ecx, ecx
  015F9E  7d 32                    jge     short loc_15FD2
  015FA0  8b 15 2c 26 04 00        mov     edx, _numshademaps; D:\SOURCE\PREY\surface.c
  015FA6  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  015FAD  8d 4a 01                 lea     ecx, [edx+1]
  015FB0  01 f8                    add     eax, edi
  015FB2  8b 1c 24                 mov     ebx, [esp+18h+var_18]
  015FB5  89 0d 2c 26 04 00        mov     _numshademaps, ecx; D:\SOURCE\PREY\surface.c
  015FBB  89 18                    mov     [eax], ebx
  015FBD  81 f9 98 3a 00 00        cmp     ecx, 3A98h
  015FC3  75 0d                    jnz     short loc_15FD2
  015FC5  68 d0 03 04 00           push    (offset aLtooManyUnique+2); "Too many unique shademaps\n"
  015FCA  e8 65 5c 00 00           call    Error_; P:\LIBMACT\util_lib.c
  015FCF  83 c4 04                 add     esp, 4
  015FD2  8b 3d 28 26 04 00        mov     edi, _shademapsused; D:\SOURCE\PREY\surface.c
  015FD8  89 d0                    mov     eax, edx
  015FDA  83 c4 04                 add     esp, 4
  015FDD  5f                       pop     edi
  015FDE  5e                       pop     esi
  015FDF  5a                       pop     edx
  015FE0  59                       pop     ecx
  015FE1  5b                       pop     ebx
  015FE2  c3                       retn
  015FE3  90                       nop

SURFACE_MungeShadeMap_:  ; 15FE4
  015FE4  56                       push    esi
  015FE5  57                       push    edi
  015FE6  55                       push    ebp
  015FE7  83 ec 28                 sub     esp, 28h
  015FEA  89 44 24 24              mov     [esp+34h+var_10], eax
  015FEE  89 54 24 0c              mov     [esp+34h+var_28], edx
  015FF2  8b 44 24 0c              mov     eax, [esp+34h+var_28]
  015FF6  48                       dec     eax
  015FF7  89 44 24 20              mov     [esp+34h+var_14], eax
  015FFB  8b 44 24 0c              mov     eax, [esp+34h+var_28]
  015FFF  31 d2                    xor     edx, edx
  016001  89 44 24 04              mov     [esp+34h+var_30], eax
  016005  0f af c2                 imul    eax, edx
  016008  4b                       dec     ebx
  016009  89 5c 24 08              mov     [esp+34h+var_2C], ebx
  01600D  89 54 24 14              mov     [esp+34h+var_20], edx
  016011  89 44 24 10              mov     [esp+34h+var_24], eax
  016015  85 db                    test    ebx, ebx
  016017  0f 8e d6 00 00 00        jle     loc_160F3
  01601D  8b 44 24 14              mov     eax, [esp+34h+var_20]
  016021  8b 74 24 20              mov     esi, [esp+34h+var_14]
  016025  31 db                    xor     ebx, ebx
  016027  40                       inc     eax
  016028  85 f6                    test    esi, esi
  01602A  0f 8e a0 00 00 00        jle     loc_160D0
  016030  8b 54 24 24              mov     edx, [esp+34h+var_10]
  016034  8b 6c 24 10              mov     ebp, [esp+34h+var_24]
  016038  01 ea                    add     edx, ebp
  01603A  89 54 24 1c              mov     [esp+34h+var_18], edx
  01603E  8b 54 24 0c              mov     edx, [esp+34h+var_28]
  016042  0f af d0                 imul    edx, eax
  016045  89 54 24 18              mov     [esp+34h+var_1C], edx
  016049  8b 7c 24 24              mov     edi, [esp+34h+var_10]
  01604D  8b 44 24 18              mov     eax, [esp+34h+var_1C]
  016051  8b 74 24 1c              mov     esi, [esp+34h+var_18]
  016055  8b 15 88 26 04 00        mov     edx, _blockshading; D:\SOURCE\PREY\cli.c
  01605B  8d 69 01                 lea     ebp, [ecx+1]
  01605E  01 c7                    add     edi, eax
  016060  01 de                    add     esi, ebx
  016062  01 df                    add     edi, ebx
  016064  85 d2                    test    edx, edx
  016066  74 1f                    jz      short loc_16087
  016068  31 d2                    xor     edx, edx
  01606A  8a 16                    mov     dl, [esi]
  01606C  89 d0                    mov     eax, edx
  01606E  31 d2                    xor     edx, edx
  016070  8a 56 01                 mov     dl, [esi+1]
  016073  01 d0                    add     eax, edx
  016075  31 d2                    xor     edx, edx
  016077  8a 17                    mov     dl, [edi]
  016079  01 d0                    add     eax, edx
  01607B  31 d2                    xor     edx, edx
  01607D  8a 57 01                 mov     dl, [edi+1]
  016080  01 d0                    add     eax, edx
  016082  c1 e8 05                 shr     eax, 5
  016085  eb 38                    jmp     short loc_160BF
  016087  31 c0                    xor     eax, eax
  016089  8a 06                    mov     al, [esi]
  01608B  c1 f8 04                 sar     eax, 4
  01608E  c1 e0 0c                 shl     eax, 0Ch
  016091  89 04 24                 mov     [esp+34h+var_34], eax
  016094  31 c0                    xor     eax, eax
  016096  8a 46 01                 mov     al, [esi+1]
  016099  c1 f8 04                 sar     eax, 4
  01609C  8b 14 24                 mov     edx, [esp+34h+var_34]
  01609F  c1 e0 08                 shl     eax, 8
  0160A2  01 c2                    add     edx, eax
  0160A4  31 c0                    xor     eax, eax
  0160A6  8a 07                    mov     al, [edi]
  0160A8  c1 f8 04                 sar     eax, 4
  0160AB  c1 e0 04                 shl     eax, 4
  0160AE  01 c2                    add     edx, eax
  0160B0  31 c0                    xor     eax, eax
  0160B2  8a 47 01                 mov     al, [edi+1]
  0160B5  c1 f8 04                 sar     eax, 4
  0160B8  01 d0                    add     eax, edx
  0160BA  e8 95 fe ff ff           call    SURFACE_AddMapToList_; D:\SOURCE\PREY\surface.c
  0160BF  88 01                    mov     [ecx], al
  0160C1  89 e9                    mov     ecx, ebp
  0160C3  8b 7c 24 20              mov     edi, [esp+34h+var_14]
  0160C7  43                       inc     ebx
  0160C8  39 fb                    cmp     ebx, edi
  0160CA  0f 8c 79 ff ff ff        jl      loc_16049
  0160D0  8b 44 24 04              mov     eax, [esp+34h+var_30]
  0160D4  8b 7c 24 10              mov     edi, [esp+34h+var_24]
  0160D8  8b 6c 24 14              mov     ebp, [esp+34h+var_20]
  0160DC  8b 54 24 08              mov     edx, [esp+34h+var_2C]
  0160E0  01 c7                    add     edi, eax
  0160E2  45                       inc     ebp
  0160E3  89 7c 24 10              mov     [esp+34h+var_24], edi
  0160E7  89 6c 24 14              mov     [esp+34h+var_20], ebp
  0160EB  39 d5                    cmp     ebp, edx
  0160ED  0f 8c 2a ff ff ff        jl      loc_1601D
  0160F3  8b 44 24 0c              mov     eax, [esp+34h+var_28]
  0160F7  8b 5c 24 08              mov     ebx, [esp+34h+var_2C]
  0160FB  48                       dec     eax
  0160FC  0f af c3                 imul    eax, ebx
  0160FF  01 05 30 33 0d 00        add     _shademapsize, eax; D:\SOURCE\PREY\surface.c
  016105  83 c4 28                 add     esp, 28h
  016108  5d                       pop     ebp
  016109  5f                       pop     edi
  01610A  5e                       pop     esi
  01610B  c3                       retn

SURFACE_GenerateMaps_:  ; 1610C
  01610C  53                       push    ebx
  01610D  51                       push    ecx
  01610E  52                       push    edx
  01610F  56                       push    esi
  016110  57                       push    edi
  016111  55                       push    ebp
  016112  83 ec 04                 sub     esp, 4
  016115  8b 15 20 26 04 00        mov     edx, _prelitmap; D:\SOURCE\PREY\surface.c
  01611B  85 d2                    test    edx, edx
  01611D  74 07                    jz      short loc_16126
  01611F  89 d0                    mov     eax, edx
  016121  e8 76 5e 00 00           call    SafeFree_; P:\LIBMACT\util_lib.c
  016126  8b 1d 2c 26 04 00        mov     ebx, _numshademaps; D:\SOURCE\PREY\surface.c
  01612C  53                       push    ebx
  01612D  68 ec 03 04 00           push    (offset aPsurfaceNumber+1); "SURFACE: Number Shade Map ID's = %ld\n"
  016132  e8 35 18 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  016137  a1 2c 26 04 00           mov     eax, _numshademaps; D:\SOURCE\PREY\surface.c
  01613C  83 c4 08                 add     esp, 8
  01613F  c1 e0 08                 shl     eax, 8
  016142  50                       push    eax
  016143  68 14 04 04 00           push    (offset aDfsurfaceTotal+2); "SURFACE: Total size of Pre-Interpolated"...
  016148  e8 1f 18 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  01614D  83 c4 08                 add     esp, 8
  016150  8b 0d 30 33 0d 00        mov     ecx, _shademapsize; D:\SOURCE\PREY\surface.c
  016156  51                       push    ecx
  016157  68 4c 04 04 00           push    (offset aAbsurfaceTotal+3); "SURFACE: Total size of all shade maps ="...
  01615C  e8 0b 18 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  016161  83 c4 08                 add     esp, 8
  016164  68 7c 04 04 00           push    (offset aSurfaceGenerat+1); "SURFACE: Generating Shade Maps\n"
  016169  e8 fe 17 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  01616E  8b 35 88 26 04 00        mov     esi, _blockshading; D:\SOURCE\PREY\cli.c
  016174  83 c4 04                 add     esp, 4
  016177  85 f6                    test    esi, esi
  016179  0f 85 91 00 00 00        jnz     loc_16210
  01617F  a1 2c 26 04 00           mov     eax, _numshademaps; D:\SOURCE\PREY\surface.c
  016184  c1 e0 08                 shl     eax, 8
  016187  31 ff                    xor     edi, edi
  016189  e8 c6 5d 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01618E  8b 2d 2c 26 04 00        mov     ebp, _numshademaps; D:\SOURCE\PREY\surface.c
  016194  a3 20 26 04 00           mov     _prelitmap, eax; D:\SOURCE\PREY\surface.c
  016199  85 ed                    test    ebp, ebp
  01619B  7e 73                    jle     short loc_16210
  01619D  31 ed                    xor     ebp, ebp
  01619F  6a 10                    push    10h
  0161A1  a1 28 26 04 00           mov     eax, _shademapsused; D:\SOURCE\PREY\surface.c
  0161A6  6a 10                    push    10h
  0161A8  8b 14 28                 mov     edx, [eax+ebp]
  0161AB  8b 1c 28                 mov     ebx, [eax+ebp]
  0161AE  8b 0c 28                 mov     ecx, [eax+ebp]
  0161B1  c1 fa 0c                 sar     edx, 0Ch
  0161B4  c1 fb 08                 sar     ebx, 8
  0161B7  c1 f9 04                 sar     ecx, 4
  0161BA  8b 04 28                 mov     eax, [eax+ebp]
  0161BD  83 e2 0f                 and     edx, 0Fh
  0161C0  83 e3 0f                 and     ebx, 0Fh
  0161C3  83 e1 0f                 and     ecx, 0Fh
  0161C6  83 e0 0f                 and     eax, 0Fh
  0161C9  c1 e2 04                 shl     edx, 4
  0161CC  c1 e3 04                 shl     ebx, 4
  0161CF  c1 e1 04                 shl     ecx, 4
  0161D2  c1 e0 04                 shl     eax, 4
  0161D5  89 54 24 08              mov     [esp+24h+var_1C], edx
  0161D9  25 ff 00 00 00           and     eax, 0FFh
  0161DE  50                       push    eax
  0161DF  81 e1 ff 00 00 00        and     ecx, 0FFh
  0161E5  a1 20 26 04 00           mov     eax, _prelitmap; D:\SOURCE\PREY\surface.c
  0161EA  81 e3 ff 00 00 00        and     ebx, 0FFh
  0161F0  31 d2                    xor     edx, edx
  0161F2  83 c5 04                 add     ebp, 4
  0161F5  8a 54 24 0c              mov     dl, byte ptr [esp+28h+var_1C]
  0161F9  01 f0                    add     eax, esi
  0161FB  47                       inc     edi
  0161FC  e8 5f f8 ff ff           call    SURFACE_PreCalculateBlock_; D:\SOURCE\PREY\surface.c
  016201  a1 2c 26 04 00           mov     eax, _numshademaps; D:\SOURCE\PREY\surface.c
  016206  81 c6 00 01 00 00        add     esi, 100h
  01620C  39 c7                    cmp     edi, eax
  01620E  7c 8f                    jl      short loc_1619F
  016210  83 c4 04                 add     esp, 4
  016213  5d                       pop     ebp
  016214  5f                       pop     edi
  016215  5e                       pop     esi
  016216  5a                       pop     edx
  016217  59                       pop     ecx
  016218  5b                       pop     ebx
  016219  c3                       retn
  01621A  8b c0                    mov     eax, eax

SURFACE_Startup_:  ; 1621C
  01621C  53                       push    ebx
  01621D  51                       push    ecx
  01621E  52                       push    edx
  01621F  56                       push    esi
  016220  57                       push    edi
  016221  83 3d 24 26 04 00 00     cmp     _surfacesystemstarted, 0; D:\SOURCE\PREY\surface.c
  016228  75 6a                    jnz     short loc_16294
  01622A  bb 01 00 00 00           mov     ebx, 1
  01622F  68 9c 04 04 00           push    offset aSurfaceCaching; "SURFACE: caching colormap\n"
  016234  89 1d 24 26 04 00        mov     _surfacesystemstarted, ebx; D:\SOURCE\PREY\surface.c
  01623A  e8 2d 17 00 00           call    CLI_printf_; D:\SOURCE\PREY\cli.c
  01623F  83 c4 04                 add     esp, 4
  016242  b8 b8 04 04 00           mov     eax, (offset aColormap+1); "COLORMAP"
  016247  e8 b8 63 00 00           call    WAD_GetNumForName_; P:\LIBMACT\wad.c
  01624C  e8 d7 63 00 00           call    WAD_LumpLength_; P:\LIBMACT\wad.c
  016251  8b 15 34 33 0d 00        mov     edx, _surfacezone; D:\SOURCE\PREY\surface.c
  016257  89 c1                    mov     ecx, eax
  016259  b8 b8 04 04 00           mov     eax, (offset aColormap+1); "COLORMAP"
  01625E  e8 25 66 00 00           call    WAD_CacheLumpName_; P:\LIBMACT\wad.c
  016263  89 c2                    mov     edx, eax
  016265  8d 81 ff 1f 00 00        lea     eax, [ecx+1FFFh]
  01626B  e8 e4 5c 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  016270  05 ff 1f 00 00           add     eax, 1FFFh
  016275  30 c0                    xor     al, al
  016277  80 e4 e0                 and     ah, 0E0h
  01627A  8d 72 06                 lea     esi, [edx+6]
  01627D  89 c7                    mov     edi, eax
  01627F  a3 38 33 0d 00           mov     _colormap, eax; D:\SOURCE\PREY\surface.c
  016284  57                       push    edi
  016285  89 c8                    mov     eax, ecx
  016287  c1 e9 02                 shr     ecx, 2
  01628A  f2 a5                    repne movsd
  01628C  8a c8                    mov     cl, al
  01628E  80 e1 03                 and     cl, 3
  016291  f2 a4                    repne movsb
  016293  5f                       pop     edi
  016294  5f                       pop     edi
  016295  5e                       pop     esi
  016296  5a                       pop     edx
  016297  59                       pop     ecx
  016298  5b                       pop     ebx
  016299  c3                       retn
  01629A  8b c0                    mov     eax, eax

SURFACE_Shutdown_:  ; 1629C
  01629C  53                       push    ebx
  01629D  83 3d 24 26 04 00 00     cmp     _surfacesystemstarted, 0; D:\SOURCE\PREY\surface.c
  0162A4  74 18                    jz      short loc_162BE
  0162A6  31 db                    xor     ebx, ebx
  0162A8  a1 34 33 0d 00           mov     eax, _surfacezone; D:\SOURCE\PREY\surface.c
  0162AD  89 1d 24 26 04 00        mov     _surfacesystemstarted, ebx; D:\SOURCE\PREY\surface.c
  0162B3  e8 c4 a3 00 00           call    Z_FreeZone_; P:\LIBMACT\zone.c
  0162B8  89 1d 38 33 0d 00        mov     _colormap, ebx; D:\SOURCE\PREY\surface.c
  0162BE  5b                       pop     ebx
  0162BF  c3                       retn
