
EncodeVertex_:  ; 12870
  012870  53                       push    ebx
  012871  51                       push    ecx
  012872  52                       push    edx
  012873  89 c2                    mov     edx, eax
  012875  d9 42 0c                 fld     dword ptr [edx+0Ch]
  012878  d8 58 14                 fcomp   dword ptr [eax+14h]
  01287B  df e0                    fnstsw  ax
  01287D  9e                       sahf
  01287E  0f 92 c0                 setb    al
  012881  00 c0                    add     al, al
  012883  d9 42 10                 fld     dword ptr [edx+10h]
  012886  88 42 1c                 mov     [edx+1Ch], al
  012889  8d 5a 1c                 lea     ebx, [edx+1Ch]
  01288C  d8 5a 14                 fcomp   dword ptr [edx+14h]
  01288F  df e0                    fnstsw  ax
  012891  9e                       sahf
  012892  0f 92 c0                 setb    al
  012895  c0 e0 02                 shl     al, 2
  012898  08 03                    or      [ebx], al
  01289A  d9 42 14                 fld     dword ptr [edx+14h]
  01289D  d9 e0                    fchs
  01289F  8d 5a 1c                 lea     ebx, [edx+1Ch]
  0128A2  d8 5a 0c                 fcomp   dword ptr [edx+0Ch]
  0128A5  df e0                    fnstsw  ax
  0128A7  9e                       sahf
  0128A8  0f 92 c0                 setb    al
  0128AB  8a 0b                    mov     cl, [ebx]
  0128AD  c0 e0 03                 shl     al, 3
  0128B0  08 c1                    or      cl, al
  0128B2  88 0b                    mov     [ebx], cl
  0128B4  d9 42 14                 fld     dword ptr [edx+14h]
  0128B7  8d 5a 1c                 lea     ebx, [edx+1Ch]
  0128BA  d9 e0                    fchs
  0128BC  8a 2b                    mov     ch, [ebx]
  0128BE  d8 5a 10                 fcomp   dword ptr [edx+10h]
  0128C1  df e0                    fnstsw  ax
  0128C3  9e                       sahf
  0128C4  0f 92 c0                 setb    al
  0128C7  08 c5                    or      ch, al
  0128C9  88 2b                    mov     [ebx], ch
  0128CB  d9 42 14                 fld     dword ptr [edx+14h]
  0128CE  8d 5a 1c                 lea     ebx, [edx+1Ch]
  0128D1  d8 1d f4 00 04 00        fcomp   flt_400F4
  0128D7  df e0                    fnstsw  ax
  0128D9  9e                       sahf
  0128DA  0f 97 c0                 setnbe  al
  0128DD  c0 e0 04                 shl     al, 4
  0128E0  08 03                    or      [ebx], al
  0128E2  5a                       pop     edx
  0128E3  59                       pop     ecx
  0128E4  5b                       pop     ebx
  0128E5  c3                       retn
  0128E6  8b c0                    mov     eax, eax

Intersect_:  ; 128E8
  0128E8  53                       push    ebx
  0128E9  51                       push    ecx
  0128EA  52                       push    edx
  0128EB  8b 54 24 14              mov     edx, [esp+0Ch+arg_4]
  0128EF  8b 5c 24 18              mov     ebx, [esp+0Ch+arg_8]
  0128F3  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  0128F6  d8 62 0c                 fsub    dword ptr [edx+0Ch]
  0128F9  d9 44 24 10              fld     [esp+0Ch+arg_0]
  0128FD  d9 c9                    fxch    st(1)
  0128FF  d8 c9                    fmul    st, st(1)
  012901  d8 42 0c                 fadd    dword ptr [edx+0Ch]
  012904  a1 ec 32 0d 00           mov     eax, __emptyvertexptr; D:\SOURCE\PREY\clip.c
  012909  d9 58 0c                 fstp    dword ptr [eax+0Ch]
  01290C  d9 43 10                 fld     dword ptr [ebx+10h]
  01290F  d8 62 10                 fsub    dword ptr [edx+10h]
  012912  d8 c9                    fmul    st, st(1)
  012914  d8 42 10                 fadd    dword ptr [edx+10h]
  012917  d9 58 10                 fstp    dword ptr [eax+10h]
  01291A  d9 43 14                 fld     dword ptr [ebx+14h]
  01291D  d8 62 14                 fsub    dword ptr [edx+14h]
  012920  de c9                    fmulp   st(1), st
  012922  8d 48 20                 lea     ecx, [eax+20h]
  012925  d9 42 14                 fld     dword ptr [edx+14h]
  012928  c7 40 18 00 00 00 00     mov     dword ptr [eax+18h], 0
  01292F  de c1                    faddp   st(1), st
  012931  89 0d ec 32 0d 00        mov     __emptyvertexptr, ecx; D:\SOURCE\PREY\clip.c
  012937  d9 58 14                 fstp    dword ptr [eax+14h]
  01293A  5a                       pop     edx
  01293B  59                       pop     ecx
  01293C  5b                       pop     ebx
  01293D  c2 0c 00                 retn    0Ch

PointerSetup_:  ; 12940
  012940  51                       push    ecx
  012941  56                       push    esi
  012942  57                       push    edi
  012943  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012948  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  01294E  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  012953  c1 e1 02                 shl     ecx, 2
  012956  57                       push    edi
  012957  89 c8                    mov     eax, ecx
  012959  c1 e9 02                 shr     ecx, 2
  01295C  f2 a5                    repne movsd
  01295E  8a c8                    mov     cl, al
  012960  80 e1 03                 and     cl, 3
  012963  f2 a4                    repne movsb
  012965  5f                       pop     edi
  012966  5f                       pop     edi
  012967  5e                       pop     esi
  012968  59                       pop     ecx
  012969  c3                       retn
  01296A  8b c0                    mov     eax, eax

ClipAgainstFront_:  ; 1296C
  01296C  53                       push    ebx
  01296D  51                       push    ecx
  01296E  52                       push    edx
  01296F  56                       push    esi
  012970  57                       push    edi
  012971  55                       push    ebp
  012972  89 e5                    mov     ebp, esp
  012974  83 ec 04                 sub     esp, 4
  012977  83 e4 f8                 and     esp, 0FFFFFFF8h
  01297A  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  01297F  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012985  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  01298A  c1 e1 02                 shl     ecx, 2
  01298D  31 d2                    xor     edx, edx
  01298F  57                       push    edi
  012990  89 c8                    mov     eax, ecx
  012992  c1 e9 02                 shr     ecx, 2
  012995  f2 a5                    repne movsd
  012997  8a c8                    mov     cl, al
  012999  80 e1 03                 and     cl, 3
  01299C  f2 a4                    repne movsb
  01299E  5f                       pop     edi
  01299F  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  0129A4  89 15 e8 32 0d 00        mov     _cvcount, edx; D:\SOURCE\PREY\clip.c
  0129AA  31 f6                    xor     esi, esi
  0129AC  8b 14 85 bc 28 0d 00     mov     edx, dword_D28BC[eax*4]
  0129B3  85 c0                    test    eax, eax
  0129B5  0f 8e ca 00 00 00        jle     loc_12A85
  0129BB  31 c9                    xor     ecx, ecx
  0129BD  8b 99 c0 28 0d 00        mov     ebx, _Preclipvert[ecx]; D:\SOURCE\PREY\clip.c
  0129C3  d9 43 14                 fld     dword ptr [ebx+14h]
  0129C6  d8 1d f8 00 04 00        fcomp   flt_400F8
  0129CC  df e0                    fnstsw  ax
  0129CE  9e                       sahf
  0129CF  76 58                    jbe     short loc_12A29
  0129D1  d9 42 14                 fld     dword ptr [edx+14h]
  0129D4  d8 1d f8 00 04 00        fcomp   flt_400F8
  0129DA  df e0                    fnstsw  ax
  0129DC  9e                       sahf
  0129DD  77 3a                    ja      short loc_12A19
  0129DF  d9 43 14                 fld     dword ptr [ebx+14h]
  0129E2  d8 62 14                 fsub    dword ptr [edx+14h]
  0129E5  d9 42 14                 fld     dword ptr [edx+14h]
  0129E8  dc 2d fc 00 04 00        fsubr   dbl_400FC
  0129EE  de f1                    fdivrp  st(1), st
  0129F0  53                       push    ebx; int
  0129F1  52                       push    edx; int
  0129F2  d9 5c 24 08              fstp    [esp+0Ch+var_4]
  0129F6  ff 74 24 08              push    [esp+0Ch+var_4]; float
  0129FA  e8 e9 fe ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  0129FF  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012A05  8d 3c 95 00 00 00 00     lea     edi, ds:0[edx*4]
  012A0C  42                       inc     edx
  012A0D  89 87 d8 31 0d 00        mov     _Postclipvert[edi], eax; D:\SOURCE\PREY\clip.c
  012A13  89 15 e8 32 0d 00        mov     _cvcount, edx; D:\SOURCE\PREY\clip.c
  012A19  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012A1F  42                       inc     edx
  012A20  89 1c 95 d4 31 0d 00     mov     dword_D31D4[edx*4], ebx
  012A27  eb 42                    jmp     short loc_12A6B
  012A29  d9 42 14                 fld     dword ptr [edx+14h]
  012A2C  d8 1d f8 00 04 00        fcomp   flt_400F8
  012A32  df e0                    fnstsw  ax
  012A34  9e                       sahf
  012A35  76 3a                    jbe     short loc_12A71
  012A37  d9 43 14                 fld     dword ptr [ebx+14h]
  012A3A  d8 62 14                 fsub    dword ptr [edx+14h]
  012A3D  d9 42 14                 fld     dword ptr [edx+14h]
  012A40  dc 2d fc 00 04 00        fsubr   dbl_400FC
  012A46  de f1                    fdivrp  st(1), st
  012A48  53                       push    ebx; int
  012A49  52                       push    edx; int
  012A4A  d9 5c 24 08              fstp    [esp+0Ch+var_4]
  012A4E  ff 74 24 08              push    [esp+0Ch+var_4]; float
  012A52  e8 91 fe ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012A57  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012A5D  8d 3c 95 00 00 00 00     lea     edi, ds:0[edx*4]
  012A64  42                       inc     edx
  012A65  89 87 d8 31 0d 00        mov     _Postclipvert[edi], eax; D:\SOURCE\PREY\clip.c
  012A6B  89 15 e8 32 0d 00        mov     _cvcount, edx; D:\SOURCE\PREY\clip.c
  012A71  89 da                    mov     edx, ebx
  012A73  46                       inc     esi
  012A74  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012A7A  83 c1 04                 add     ecx, 4
  012A7D  39 de                    cmp     esi, ebx
  012A7F  0f 8c 38 ff ff ff        jl      loc_129BD
  012A85  a1 e8 32 0d 00           mov     eax, _cvcount; D:\SOURCE\PREY\clip.c
  012A8A  a3 f0 32 0d 00           mov     _Numclippedverts, eax; D:\SOURCE\PREY\clip.c
  012A8F  89 ec                    mov     esp, ebp
  012A91  5d                       pop     ebp
  012A92  5f                       pop     edi
  012A93  5e                       pop     esi
  012A94  5a                       pop     edx
  012A95  59                       pop     ecx
  012A96  5b                       pop     ebx
  012A97  c3                       retn

ClipAgainstTop_:  ; 12A98
  012A98  53                       push    ebx
  012A99  51                       push    ecx
  012A9A  52                       push    edx
  012A9B  56                       push    esi
  012A9C  57                       push    edi
  012A9D  55                       push    ebp
  012A9E  83 ec 08                 sub     esp, 8
  012AA1  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012AA7  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012AAC  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012AB2  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  012AB7  c1 e1 02                 shl     ecx, 2
  012ABA  57                       push    edi
  012ABB  89 c8                    mov     eax, ecx
  012ABD  c1 e9 02                 shr     ecx, 2
  012AC0  f2 a5                    repne movsd
  012AC2  8a c8                    mov     cl, al
  012AC4  80 e1 03                 and     cl, 3
  012AC7  f2 a4                    repne movsb
  012AC9  5f                       pop     edi
  012ACA  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012ACF  31 ed                    xor     ebp, ebp
  012AD1  31 f6                    xor     esi, esi
  012AD3  8b 14 85 bc 28 0d 00     mov     edx, dword_D28BC[eax*4]
  012ADA  85 c0                    test    eax, eax
  012ADC  0f 8e b5 00 00 00        jle     loc_12B97
  012AE2  31 c9                    xor     ecx, ecx
  012AE4  8b 99 c0 28 0d 00        mov     ebx, _Preclipvert[ecx]; D:\SOURCE\PREY\clip.c
  012AEA  d9 43 14                 fld     dword ptr [ebx+14h]
  012AED  d9 e0                    fchs
  012AEF  d8 5b 10                 fcomp   dword ptr [ebx+10h]
  012AF2  df e0                    fnstsw  ax
  012AF4  9e                       sahf
  012AF5  73 4c                    jnb     short loc_12B43
  012AF7  d9 42 14                 fld     dword ptr [edx+14h]
  012AFA  d9 e0                    fchs
  012AFC  d8 5a 10                 fcomp   dword ptr [edx+10h]
  012AFF  df e0                    fnstsw  ax
  012B01  9e                       sahf
  012B02  72 35                    jb      short loc_12B39
  012B04  d9 42 10                 fld     dword ptr [edx+10h]
  012B07  d8 42 14                 fadd    dword ptr [edx+14h]
  012B0A  d9 c0                    fld     st
  012B0C  d8 63 10                 fsub    dword ptr [ebx+10h]
  012B0F  d8 63 14                 fsub    dword ptr [ebx+14h]
  012B12  de f9                    fdivp   st(1), st
  012B14  53                       push    ebx; int
  012B15  52                       push    edx; int
  012B16  d9 5c 24 08              fstp    [esp+28h+var_20]
  012B1A  ff 74 24 08              push    [esp+28h+var_20]; float
  012B1E  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012B24  e8 bf fd ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012B29  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012B2F  8d 6a 01                 lea     ebp, [edx+1]
  012B32  89 04 95 d8 31 0d 00     mov     _Postclipvert[edx*4], eax; D:\SOURCE\PREY\clip.c
  012B39  45                       inc     ebp
  012B3A  89 1c ad d4 31 0d 00     mov     dword_D31D4[ebp*4], ebx
  012B41  eb 40                    jmp     short loc_12B83
  012B43  d9 42 14                 fld     dword ptr [edx+14h]
  012B46  d9 e0                    fchs
  012B48  d8 5a 10                 fcomp   dword ptr [edx+10h]
  012B4B  df e0                    fnstsw  ax
  012B4D  9e                       sahf
  012B4E  73 33                    jnb     short loc_12B83
  012B50  d9 42 10                 fld     dword ptr [edx+10h]
  012B53  d8 42 14                 fadd    dword ptr [edx+14h]
  012B56  d9 c0                    fld     st
  012B58  d8 63 10                 fsub    dword ptr [ebx+10h]
  012B5B  d8 63 14                 fsub    dword ptr [ebx+14h]
  012B5E  de f9                    fdivp   st(1), st
  012B60  53                       push    ebx; int
  012B61  52                       push    edx; int
  012B62  d9 5c 24 08              fstp    [esp+28h+var_20]
  012B66  ff 74 24 08              push    [esp+28h+var_20]; float
  012B6A  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012B70  e8 73 fd ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012B75  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012B7B  45                       inc     ebp
  012B7C  89 04 ad d4 31 0d 00     mov     dword_D31D4[ebp*4], eax
  012B83  89 da                    mov     edx, ebx
  012B85  46                       inc     esi
  012B86  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012B8C  83 c1 04                 add     ecx, 4
  012B8F  39 de                    cmp     esi, ebx
  012B91  0f 8c 4d ff ff ff        jl      loc_12AE4
  012B97  89 2d f0 32 0d 00        mov     _Numclippedverts, ebp; D:\SOURCE\PREY\clip.c
  012B9D  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012BA3  83 c4 08                 add     esp, 8
  012BA6  5d                       pop     ebp
  012BA7  5f                       pop     edi
  012BA8  5e                       pop     esi
  012BA9  5a                       pop     edx
  012BAA  59                       pop     ecx
  012BAB  5b                       pop     ebx
  012BAC  c3                       retn
  012BAD  8d 40 00                 lea     eax, [eax+0]

ClipAgainstRight_:  ; 12BB0
  012BB0  53                       push    ebx
  012BB1  51                       push    ecx
  012BB2  52                       push    edx
  012BB3  56                       push    esi
  012BB4  57                       push    edi
  012BB5  55                       push    ebp
  012BB6  83 ec 08                 sub     esp, 8
  012BB9  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012BBF  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012BC4  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012BCA  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  012BCF  c1 e1 02                 shl     ecx, 2
  012BD2  57                       push    edi
  012BD3  89 c8                    mov     eax, ecx
  012BD5  c1 e9 02                 shr     ecx, 2
  012BD8  f2 a5                    repne movsd
  012BDA  8a c8                    mov     cl, al
  012BDC  80 e1 03                 and     cl, 3
  012BDF  f2 a4                    repne movsb
  012BE1  5f                       pop     edi
  012BE2  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012BE7  31 ed                    xor     ebp, ebp
  012BE9  31 f6                    xor     esi, esi
  012BEB  8b 14 85 bc 28 0d 00     mov     edx, dword_D28BC[eax*4]
  012BF2  85 c0                    test    eax, eax
  012BF4  0f 8e af 00 00 00        jle     loc_12CA9
  012BFA  31 c9                    xor     ecx, ecx
  012BFC  8b 99 c0 28 0d 00        mov     ebx, _Preclipvert[ecx]; D:\SOURCE\PREY\clip.c
  012C02  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  012C05  d8 5b 14                 fcomp   dword ptr [ebx+14h]
  012C08  df e0                    fnstsw  ax
  012C0A  9e                       sahf
  012C0B  73 4a                    jnb     short loc_12C57
  012C0D  d9 42 0c                 fld     dword ptr [edx+0Ch]
  012C10  d8 5a 14                 fcomp   dword ptr [edx+14h]
  012C13  df e0                    fnstsw  ax
  012C15  9e                       sahf
  012C16  72 35                    jb      short loc_12C4D
  012C18  d9 42 14                 fld     dword ptr [edx+14h]
  012C1B  d8 62 0c                 fsub    dword ptr [edx+0Ch]
  012C1E  d9 c0                    fld     st
  012C20  d8 63 14                 fsub    dword ptr [ebx+14h]
  012C23  d8 43 0c                 fadd    dword ptr [ebx+0Ch]
  012C26  de f9                    fdivp   st(1), st
  012C28  53                       push    ebx; int
  012C29  52                       push    edx; int
  012C2A  d9 5c 24 08              fstp    [esp+28h+var_20]
  012C2E  ff 74 24 08              push    [esp+28h+var_20]; float
  012C32  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012C38  e8 ab fc ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012C3D  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012C43  8d 6a 01                 lea     ebp, [edx+1]
  012C46  89 04 95 d8 31 0d 00     mov     _Postclipvert[edx*4], eax; D:\SOURCE\PREY\clip.c
  012C4D  45                       inc     ebp
  012C4E  89 1c ad d4 31 0d 00     mov     dword_D31D4[ebp*4], ebx
  012C55  eb 3e                    jmp     short loc_12C95
  012C57  d9 42 0c                 fld     dword ptr [edx+0Ch]
  012C5A  d8 5a 14                 fcomp   dword ptr [edx+14h]
  012C5D  df e0                    fnstsw  ax
  012C5F  9e                       sahf
  012C60  73 33                    jnb     short loc_12C95
  012C62  d9 42 14                 fld     dword ptr [edx+14h]
  012C65  d8 62 0c                 fsub    dword ptr [edx+0Ch]
  012C68  d9 c0                    fld     st
  012C6A  d8 63 14                 fsub    dword ptr [ebx+14h]
  012C6D  d8 43 0c                 fadd    dword ptr [ebx+0Ch]
  012C70  de f9                    fdivp   st(1), st
  012C72  53                       push    ebx; int
  012C73  52                       push    edx; int
  012C74  d9 5c 24 08              fstp    [esp+28h+var_20]
  012C78  ff 74 24 08              push    [esp+28h+var_20]; float
  012C7C  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012C82  e8 61 fc ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012C87  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012C8D  45                       inc     ebp
  012C8E  89 04 ad d4 31 0d 00     mov     dword_D31D4[ebp*4], eax
  012C95  89 da                    mov     edx, ebx
  012C97  46                       inc     esi
  012C98  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012C9E  83 c1 04                 add     ecx, 4
  012CA1  39 de                    cmp     esi, ebx
  012CA3  0f 8c 53 ff ff ff        jl      loc_12BFC
  012CA9  89 2d f0 32 0d 00        mov     _Numclippedverts, ebp; D:\SOURCE\PREY\clip.c
  012CAF  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012CB5  83 c4 08                 add     esp, 8
  012CB8  5d                       pop     ebp
  012CB9  5f                       pop     edi
  012CBA  5e                       pop     esi
  012CBB  5a                       pop     edx
  012CBC  59                       pop     ecx
  012CBD  5b                       pop     ebx
  012CBE  c3                       retn
  012CBF  90                       nop

ClipAgainstBottom_:  ; 12CC0
  012CC0  53                       push    ebx
  012CC1  51                       push    ecx
  012CC2  52                       push    edx
  012CC3  56                       push    esi
  012CC4  57                       push    edi
  012CC5  55                       push    ebp
  012CC6  83 ec 08                 sub     esp, 8
  012CC9  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012CCF  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012CD4  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012CDA  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  012CDF  c1 e1 02                 shl     ecx, 2
  012CE2  57                       push    edi
  012CE3  89 c8                    mov     eax, ecx
  012CE5  c1 e9 02                 shr     ecx, 2
  012CE8  f2 a5                    repne movsd
  012CEA  8a c8                    mov     cl, al
  012CEC  80 e1 03                 and     cl, 3
  012CEF  f2 a4                    repne movsb
  012CF1  5f                       pop     edi
  012CF2  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012CF7  31 ed                    xor     ebp, ebp
  012CF9  31 f6                    xor     esi, esi
  012CFB  8b 14 85 bc 28 0d 00     mov     edx, dword_D28BC[eax*4]
  012D02  85 c0                    test    eax, eax
  012D04  0f 8e af 00 00 00        jle     loc_12DB9
  012D0A  31 c9                    xor     ecx, ecx
  012D0C  8b 99 c0 28 0d 00        mov     ebx, _Preclipvert[ecx]; D:\SOURCE\PREY\clip.c
  012D12  d9 43 10                 fld     dword ptr [ebx+10h]
  012D15  d8 5b 14                 fcomp   dword ptr [ebx+14h]
  012D18  df e0                    fnstsw  ax
  012D1A  9e                       sahf
  012D1B  73 4a                    jnb     short loc_12D67
  012D1D  d9 42 10                 fld     dword ptr [edx+10h]
  012D20  d8 5a 14                 fcomp   dword ptr [edx+14h]
  012D23  df e0                    fnstsw  ax
  012D25  9e                       sahf
  012D26  72 35                    jb      short loc_12D5D
  012D28  d9 42 14                 fld     dword ptr [edx+14h]
  012D2B  d8 62 10                 fsub    dword ptr [edx+10h]
  012D2E  d9 c0                    fld     st
  012D30  d8 63 14                 fsub    dword ptr [ebx+14h]
  012D33  d8 43 10                 fadd    dword ptr [ebx+10h]
  012D36  de f9                    fdivp   st(1), st
  012D38  53                       push    ebx; int
  012D39  52                       push    edx; int
  012D3A  d9 5c 24 08              fstp    [esp+28h+var_20]
  012D3E  ff 74 24 08              push    [esp+28h+var_20]; float
  012D42  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012D48  e8 9b fb ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012D4D  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012D53  8d 6a 01                 lea     ebp, [edx+1]
  012D56  89 04 95 d8 31 0d 00     mov     _Postclipvert[edx*4], eax; D:\SOURCE\PREY\clip.c
  012D5D  45                       inc     ebp
  012D5E  89 1c ad d4 31 0d 00     mov     dword_D31D4[ebp*4], ebx
  012D65  eb 3e                    jmp     short loc_12DA5
  012D67  d9 42 10                 fld     dword ptr [edx+10h]
  012D6A  d8 5a 14                 fcomp   dword ptr [edx+14h]
  012D6D  df e0                    fnstsw  ax
  012D6F  9e                       sahf
  012D70  73 33                    jnb     short loc_12DA5
  012D72  d9 42 14                 fld     dword ptr [edx+14h]
  012D75  d8 62 10                 fsub    dword ptr [edx+10h]
  012D78  d9 c0                    fld     st
  012D7A  d8 63 14                 fsub    dword ptr [ebx+14h]
  012D7D  d8 43 10                 fadd    dword ptr [ebx+10h]
  012D80  de f9                    fdivp   st(1), st
  012D82  53                       push    ebx; int
  012D83  52                       push    edx; int
  012D84  d9 5c 24 08              fstp    [esp+28h+var_20]
  012D88  ff 74 24 08              push    [esp+28h+var_20]; float
  012D8C  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012D92  e8 51 fb ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012D97  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012D9D  45                       inc     ebp
  012D9E  89 04 ad d4 31 0d 00     mov     dword_D31D4[ebp*4], eax
  012DA5  89 da                    mov     edx, ebx
  012DA7  46                       inc     esi
  012DA8  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012DAE  83 c1 04                 add     ecx, 4
  012DB1  39 de                    cmp     esi, ebx
  012DB3  0f 8c 53 ff ff ff        jl      loc_12D0C
  012DB9  89 2d f0 32 0d 00        mov     _Numclippedverts, ebp; D:\SOURCE\PREY\clip.c
  012DBF  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012DC5  83 c4 08                 add     esp, 8
  012DC8  5d                       pop     ebp
  012DC9  5f                       pop     edi
  012DCA  5e                       pop     esi
  012DCB  5a                       pop     edx
  012DCC  59                       pop     ecx
  012DCD  5b                       pop     ebx
  012DCE  c3                       retn
  012DCF  90                       nop

ClipAgainstLeft_:  ; 12DD0
  012DD0  53                       push    ebx
  012DD1  51                       push    ecx
  012DD2  52                       push    edx
  012DD3  56                       push    esi
  012DD4  57                       push    edi
  012DD5  55                       push    ebp
  012DD6  83 ec 08                 sub     esp, 8
  012DD9  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012DDF  be d8 31 0d 00           mov     esi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012DE4  8b 0d f0 32 0d 00        mov     ecx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012DEA  bf c0 28 0d 00           mov     edi, offset _Preclipvert; D:\SOURCE\PREY\clip.c
  012DEF  c1 e1 02                 shl     ecx, 2
  012DF2  57                       push    edi
  012DF3  89 c8                    mov     eax, ecx
  012DF5  c1 e9 02                 shr     ecx, 2
  012DF8  f2 a5                    repne movsd
  012DFA  8a c8                    mov     cl, al
  012DFC  80 e1 03                 and     cl, 3
  012DFF  f2 a4                    repne movsb
  012E01  5f                       pop     edi
  012E02  a1 f0 32 0d 00           mov     eax, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012E07  31 ed                    xor     ebp, ebp
  012E09  31 f6                    xor     esi, esi
  012E0B  8b 14 85 bc 28 0d 00     mov     edx, dword_D28BC[eax*4]
  012E12  85 c0                    test    eax, eax
  012E14  0f 8e b5 00 00 00        jle     loc_12ECF
  012E1A  31 c9                    xor     ecx, ecx
  012E1C  8b 99 c0 28 0d 00        mov     ebx, _Preclipvert[ecx]; D:\SOURCE\PREY\clip.c
  012E22  d9 43 14                 fld     dword ptr [ebx+14h]
  012E25  d9 e0                    fchs
  012E27  d8 5b 0c                 fcomp   dword ptr [ebx+0Ch]
  012E2A  df e0                    fnstsw  ax
  012E2C  9e                       sahf
  012E2D  73 4c                    jnb     short loc_12E7B
  012E2F  d9 42 14                 fld     dword ptr [edx+14h]
  012E32  d9 e0                    fchs
  012E34  d8 5a 0c                 fcomp   dword ptr [edx+0Ch]
  012E37  df e0                    fnstsw  ax
  012E39  9e                       sahf
  012E3A  72 35                    jb      short loc_12E71
  012E3C  d9 42 0c                 fld     dword ptr [edx+0Ch]
  012E3F  d8 42 14                 fadd    dword ptr [edx+14h]
  012E42  d9 c0                    fld     st
  012E44  d8 63 0c                 fsub    dword ptr [ebx+0Ch]
  012E47  d8 63 14                 fsub    dword ptr [ebx+14h]
  012E4A  de f9                    fdivp   st(1), st
  012E4C  53                       push    ebx; int
  012E4D  52                       push    edx; int
  012E4E  d9 5c 24 08              fstp    [esp+28h+var_20]
  012E52  ff 74 24 08              push    [esp+28h+var_20]; float
  012E56  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012E5C  e8 87 fa ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012E61  8b 15 e8 32 0d 00        mov     edx, _cvcount; D:\SOURCE\PREY\clip.c
  012E67  8d 6a 01                 lea     ebp, [edx+1]
  012E6A  89 04 95 d8 31 0d 00     mov     _Postclipvert[edx*4], eax; D:\SOURCE\PREY\clip.c
  012E71  45                       inc     ebp
  012E72  89 1c ad d4 31 0d 00     mov     dword_D31D4[ebp*4], ebx
  012E79  eb 40                    jmp     short loc_12EBB
  012E7B  d9 42 14                 fld     dword ptr [edx+14h]
  012E7E  d9 e0                    fchs
  012E80  d8 5a 0c                 fcomp   dword ptr [edx+0Ch]
  012E83  df e0                    fnstsw  ax
  012E85  9e                       sahf
  012E86  73 33                    jnb     short loc_12EBB
  012E88  d9 42 0c                 fld     dword ptr [edx+0Ch]
  012E8B  d8 42 14                 fadd    dword ptr [edx+14h]
  012E8E  d9 c0                    fld     st
  012E90  d8 63 0c                 fsub    dword ptr [ebx+0Ch]
  012E93  d8 63 14                 fsub    dword ptr [ebx+14h]
  012E96  de f9                    fdivp   st(1), st
  012E98  53                       push    ebx; int
  012E99  52                       push    edx; int
  012E9A  d9 5c 24 08              fstp    [esp+28h+var_20]
  012E9E  ff 74 24 08              push    [esp+28h+var_20]; float
  012EA2  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012EA8  e8 3b fa ff ff           call    Intersect_; D:\SOURCE\PREY\clip.c
  012EAD  8b 2d e8 32 0d 00        mov     ebp, _cvcount; D:\SOURCE\PREY\clip.c
  012EB3  45                       inc     ebp
  012EB4  89 04 ad d4 31 0d 00     mov     dword_D31D4[ebp*4], eax
  012EBB  89 da                    mov     edx, ebx
  012EBD  46                       inc     esi
  012EBE  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012EC4  83 c1 04                 add     ecx, 4
  012EC7  39 de                    cmp     esi, ebx
  012EC9  0f 8c 4d ff ff ff        jl      loc_12E1C
  012ECF  89 2d f0 32 0d 00        mov     _Numclippedverts, ebp; D:\SOURCE\PREY\clip.c
  012ED5  89 2d e8 32 0d 00        mov     _cvcount, ebp; D:\SOURCE\PREY\clip.c
  012EDB  83 c4 08                 add     esp, 8
  012EDE  5d                       pop     ebp
  012EDF  5f                       pop     edi
  012EE0  5e                       pop     esi
  012EE1  5a                       pop     edx
  012EE2  59                       pop     ecx
  012EE3  5b                       pop     ebx
  012EE4  c3                       retn
  012EE5  8d 40 00                 lea     eax, [eax+0]

Clip_:  ; 12EE8
  012EE8  53                       push    ebx
  012EE9  51                       push    ecx
  012EEA  52                       push    edx
  012EEB  56                       push    esi
  012EEC  57                       push    edi
  012EED  89 c2                    mov     edx, eax
  012EEF  bb c0 29 0d 00           mov     ebx, offset _EmptyVertex; D:\SOURCE\PREY\clip.c
  012EF4  bf d8 31 0d 00           mov     edi, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  012EF9  8b 48 04                 mov     ecx, [eax+4]
  012EFC  8b 70 08                 mov     esi, [eax+8]
  012EFF  c1 e1 02                 shl     ecx, 2
  012F02  89 1d ec 32 0d 00        mov     __emptyvertexptr, ebx; D:\SOURCE\PREY\clip.c
  012F08  57                       push    edi
  012F09  89 c8                    mov     eax, ecx
  012F0B  c1 e9 02                 shr     ecx, 2
  012F0E  f2 a5                    repne movsd
  012F10  8a c8                    mov     cl, al
  012F12  80 e1 03                 and     cl, 3
  012F15  f2 a4                    repne movsb
  012F17  5f                       pop     edi
  012F18  8b 52 04                 mov     edx, [edx+4]
  012F1B  89 15 f0 32 0d 00        mov     _Numclippedverts, edx; D:\SOURCE\PREY\clip.c
  012F21  e8 8a fc ff ff           call    ClipAgainstRight_; D:\SOURCE\PREY\clip.c
  012F26  83 3d f0 32 0d 00 00     cmp     _Numclippedverts, 0; D:\SOURCE\PREY\clip.c
  012F2D  74 2f                    jz      short loc_12F5E
  012F2F  e8 8c fd ff ff           call    ClipAgainstBottom_; D:\SOURCE\PREY\clip.c
  012F34  83 3d f0 32 0d 00 00     cmp     _Numclippedverts, 0; D:\SOURCE\PREY\clip.c
  012F3B  74 21                    jz      short loc_12F5E
  012F3D  e8 8e fe ff ff           call    ClipAgainstLeft_; D:\SOURCE\PREY\clip.c
  012F42  83 3d f0 32 0d 00 00     cmp     _Numclippedverts, 0; D:\SOURCE\PREY\clip.c
  012F49  74 13                    jz      short loc_12F5E
  012F4B  e8 48 fb ff ff           call    ClipAgainstTop_; D:\SOURCE\PREY\clip.c
  012F50  83 3d f0 32 0d 00 00     cmp     _Numclippedverts, 0; D:\SOURCE\PREY\clip.c
  012F57  74 05                    jz      short loc_12F5E
  012F59  e8 0e fa ff ff           call    ClipAgainstFront_; D:\SOURCE\PREY\clip.c
  012F5E  5f                       pop     edi
  012F5F  5e                       pop     esi
  012F60  5a                       pop     edx
  012F61  59                       pop     ecx
  012F62  5b                       pop     ebx
  012F63  c3                       retn

SetMipdists_:  ; 12F64
  012F64  53                       push    ebx
  012F65  52                       push    edx
  012F66  55                       push    ebp
  012F67  89 e5                    mov     ebp, esp
  012F69  83 ec 04                 sub     esp, 4
  012F6C  83 e4 f8                 and     esp, 0FFFFFFF8h
  012F6F  89 c3                    mov     ebx, eax
  012F71  31 c0                    xor     eax, eax
  012F73  31 d2                    xor     edx, edx
  012F75  d9 05 24 33 0d 00        fld     __texture_unit_length; D:\SOURCE\PREY\loader.c
  012F7B  dd 05 04 01 04 00        fld     dbl_40104
  012F81  40                       inc     eax
  012F82  89 04 24                 mov     [esp+4+var_4], eax
  012F85  db 04 24                 fild    [esp+4+var_4]
  012F88  d9 c1                    fld     st(1)
  012F8A  e8 39 a0 00 00           call    IF@POW; pow387
  012F8F  d8 ca                    fmul    st, st(2)
  012F91  d8 8b 84 00 00 00        fmul    dword ptr [ebx+84h]
  012F97  83 c2 04                 add     edx, 4
  012F9A  8b 04 24                 mov     eax, [esp+4+var_4]
  012F9D  d9 9a bc 31 0d 00        fstp    flt_D31BC[edx]
  012FA3  83 f8 06                 cmp     eax, 6
  012FA6  7c d9                    jl      short loc_12F81
  012FA8  dd d8                    fstp    st
  012FAA  dd d8                    fstp    st
  012FAC  89 ec                    mov     esp, ebp
  012FAE  5d                       pop     ebp
  012FAF  5a                       pop     edx
  012FB0  5b                       pop     ebx
  012FB1  c3                       retn
  012FB2  8b c0                    mov     eax, eax

MipmapSubdivide_:  ; 12FB4
  012FB4  53                       push    ebx
  012FB5  51                       push    ecx
  012FB6  56                       push    esi
  012FB7  57                       push    edi
  012FB8  55                       push    ebp
  012FB9  83 ec 14                 sub     esp, 14h
  012FBC  89 c5                    mov     ebp, eax
  012FBE  89 d1                    mov     ecx, edx
  012FC0  a1 d8 31 0d 00           mov     eax, _Postclipvert; D:\SOURCE\PREY\clip.c
  012FC5  8b 40 14                 mov     eax, [eax+14h]
  012FC8  8b 15 f0 32 0d 00        mov     edx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  012FCE  89 44 24 10              mov     [esp+28h+var_18], eax
  012FD2  89 44 24 0c              mov     [esp+28h+var_1C], eax
  012FD6  83 fa 01                 cmp     edx, 1
  012FD9  7e 5b                    jle     short loc_13036
  012FDB  be 04 00 00 00           mov     esi, 4
  012FE0  8d 1c 95 00 00 00 00     lea     ebx, ds:0[edx*4]
  012FE7  8b 96 d8 31 0d 00        mov     edx, _Postclipvert[esi]; D:\SOURCE\PREY\clip.c
  012FED  d9 44 24 0c              fld     [esp+28h+var_1C]
  012FF1  d8 5a 14                 fcomp   dword ptr [edx+14h]
  012FF4  df e0                    fnstsw  ax
  012FF6  9e                       sahf
  012FF7  73 06                    jnb     short loc_12FFF
  012FF9  8b 44 24 0c              mov     eax, [esp+28h+var_1C]
  012FFD  eb 03                    jmp     short loc_13002
  012FFF  8b 42 14                 mov     eax, [edx+14h]
  013002  89 44 24 04              mov     [esp+28h+var_24], eax
  013006  8b 44 24 04              mov     eax, [esp+28h+var_24]
  01300A  d9 44 24 10              fld     [esp+28h+var_18]
  01300E  89 44 24 0c              mov     [esp+28h+var_1C], eax
  013012  d8 5a 14                 fcomp   dword ptr [edx+14h]
  013015  df e0                    fnstsw  ax
  013017  9e                       sahf
  013018  76 06                    jbe     short loc_13020
  01301A  8b 44 24 10              mov     eax, [esp+28h+var_18]
  01301E  eb 03                    jmp     short loc_13023
  013020  8b 42 14                 mov     eax, [edx+14h]
  013023  89 44 24 08              mov     [esp+28h+var_20], eax
  013027  8b 44 24 08              mov     eax, [esp+28h+var_20]
  01302B  83 c6 04                 add     esi, 4
  01302E  89 44 24 10              mov     [esp+28h+var_18], eax
  013032  39 de                    cmp     esi, ebx
  013034  7c b1                    jl      short loc_12FE7
  013036  d9 44 24 0c              fld     [esp+28h+var_1C]
  01303A  31 db                    xor     ebx, ebx
  01303C  31 d2                    xor     edx, edx
  01303E  89 1d f8 32 0d 00        mov     __minmip, ebx; D:\SOURCE\PREY\clip.c
  013044  d8 1d c0 31 0d 00        fcomp   __Mipdist; D:\SOURCE\PREY\clip.c
  01304A  df e0                    fnstsw  ax
  01304C  9e                       sahf
  01304D  76 23                    jbe     short loc_13072
  01304F  d9 44 24 0c              fld     [esp+28h+var_1C]
  013053  8b 35 f8 32 0d 00        mov     esi, __minmip; D:\SOURCE\PREY\clip.c
  013059  83 c2 04                 add     edx, 4
  01305C  46                       inc     esi
  01305D  d9 c0                    fld     st
  01305F  89 35 f8 32 0d 00        mov     __minmip, esi; D:\SOURCE\PREY\clip.c
  013065  d8 9a c0 31 0d 00        fcomp   __Mipdist[edx]; D:\SOURCE\PREY\clip.c
  01306B  df e0                    fnstsw  ax
  01306D  9e                       sahf
  01306E  77 e3                    ja      short loc_13053
  013070  dd d8                    fstp    st
  013072  d9 44 24 10              fld     [esp+28h+var_18]
  013076  31 ff                    xor     edi, edi
  013078  31 d2                    xor     edx, edx
  01307A  89 3d f4 32 0d 00        mov     __maxmip, edi; D:\SOURCE\PREY\clip.c
  013080  d8 1d c0 31 0d 00        fcomp   __Mipdist; D:\SOURCE\PREY\clip.c
  013086  df e0                    fnstsw  ax
  013088  9e                       sahf
  013089  76 21                    jbe     short loc_130AC
  01308B  d9 44 24 10              fld     [esp+28h+var_18]
  01308F  a1 f4 32 0d 00           mov     eax, __maxmip; D:\SOURCE\PREY\clip.c
  013094  83 c2 04                 add     edx, 4
  013097  40                       inc     eax
  013098  d9 c0                    fld     st
  01309A  a3 f4 32 0d 00           mov     __maxmip, eax; D:\SOURCE\PREY\clip.c
  01309F  d8 9a c0 31 0d 00        fcomp   __Mipdist[edx]; D:\SOURCE\PREY\clip.c
  0130A5  df e0                    fnstsw  ax
  0130A7  9e                       sahf
  0130A8  77 e5                    ja      short loc_1308F
  0130AA  dd d8                    fstp    st
  0130AC  8b 15 f8 32 0d 00        mov     edx, __minmip; D:\SOURCE\PREY\clip.c
  0130B2  3b 15 f4 32 0d 00        cmp     edx, __maxmip; D:\SOURCE\PREY\clip.c
  0130B8  0f 8d c3 00 00 00        jge     loc_13181
  0130BE  b8 d8 31 0d 00           mov     eax, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  0130C3  8b 15 f0 32 0d 00        mov     edx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  0130C9  8b 35 f8 32 0d 00        mov     esi, __minmip; D:\SOURCE\PREY\clip.c
  0130CF  31 db                    xor     ebx, ebx
  0130D1  8b 3d f4 32 0d 00        mov     edi, __maxmip; D:\SOURCE\PREY\clip.c
  0130D7  89 1d dc 32 0d 00        mov     _Numoutverts, ebx; D:\SOURCE\PREY\clip.c
  0130DD  89 1d e4 32 0d 00        mov     _Numinverts, ebx; D:\SOURCE\PREY\clip.c
  0130E3  39 fe                    cmp     esi, edi
  0130E5  0f 8d 8c 00 00 00        jge     loc_13177
  0130EB  8d 3c b5 00 00 00 00     lea     edi, ds:0[esi*4]
  0130F2  8b 9f c0 31 0d 00        mov     ebx, __Mipdist[edi]; D:\SOURCE\PREY\clip.c
  0130F8  52                       push    edx; int
  0130F9  89 5c 24 04              mov     [esp+2Ch+var_28], ebx
  0130FD  8b 1d e4 32 0d 00        mov     ebx, _Numinverts; D:\SOURCE\PREY\clip.c
  013103  50                       push    eax; int
  013104  89 1d d8 32 0d 00        mov     _oldinverts, ebx; D:\SOURCE\PREY\clip.c
  01310A  8b 1d dc 32 0d 00        mov     ebx, _Numoutverts; D:\SOURCE\PREY\clip.c
  013110  ff 74 24 08              push    [esp+30h+var_28]; float
  013114  89 1d e0 32 0d 00        mov     _oldoutverts, ebx; D:\SOURCE\PREY\clip.c
  01311A  e8 8d 00 00 00           call    ZSplit_; D:\SOURCE\PREY\clip.c
  01311F  8b 15 e4 32 0d 00        mov     edx, _Numinverts; D:\SOURCE\PREY\clip.c
  013125  a1 d8 32 0d 00           mov     eax, _oldinverts; D:\SOURCE\PREY\clip.c
  01312A  29 c2                    sub     edx, eax
  01312C  c1 e0 02                 shl     eax, 2
  01312F  89 cb                    mov     ebx, ecx
  013131  05 c0 24 0d 00           add     eax, offset _Invertarray; D:\SOURCE\PREY\clip.c
  013136  83 c7 04                 add     edi, 4
  013139  e8 2e f0 ff ff           call    MakeLinkedBrep_; D:\SOURCE\PREY\engine.c
  01313E  89 ca                    mov     edx, ecx
  013140  89 e8                    mov     eax, ebp
  013142  89 35 e4 33 0d 00        mov     __miplevel, esi; D:\SOURCE\PREY\texture.c
  013148  e8 73 ef ff ff           call    RenderPolygon_; D:\SOURCE\PREY\engine.c
  01314D  a1 e0 32 0d 00           mov     eax, _oldoutverts; D:\SOURCE\PREY\clip.c
  013152  8b 15 dc 32 0d 00        mov     edx, _Numoutverts; D:\SOURCE\PREY\clip.c
  013158  8b 1d e0 32 0d 00        mov     ebx, _oldoutverts; D:\SOURCE\PREY\clip.c
  01315E  46                       inc     esi
  01315F  c1 e0 02                 shl     eax, 2
  013162  29 da                    sub     edx, ebx
  013164  8b 1d f4 32 0d 00        mov     ebx, __maxmip; D:\SOURCE\PREY\clip.c
  01316A  05 c0 26 0d 00           add     eax, offset _Outvertarray; D:\SOURCE\PREY\clip.c
  01316F  39 de                    cmp     esi, ebx
  013171  0f 8c 7b ff ff ff        jl      loc_130F2
  013177  89 cb                    mov     ebx, ecx
  013179  89 35 e4 33 0d 00        mov     __miplevel, esi; D:\SOURCE\PREY\texture.c
  01317F  eb 13                    jmp     short loc_13194
  013181  b8 d8 31 0d 00           mov     eax, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  013186  89 15 e4 33 0d 00        mov     __miplevel, edx; D:\SOURCE\PREY\texture.c
  01318C  89 cb                    mov     ebx, ecx
  01318E  8b 15 f0 32 0d 00        mov     edx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  013194  e8 d3 ef ff ff           call    MakeLinkedBrep_; D:\SOURCE\PREY\engine.c
  013199  89 ca                    mov     edx, ecx
  01319B  89 e8                    mov     eax, ebp
  01319D  e8 1e ef ff ff           call    RenderPolygon_; D:\SOURCE\PREY\engine.c
  0131A2  83 c4 14                 add     esp, 14h
  0131A5  5d                       pop     ebp
  0131A6  5f                       pop     edi
  0131A7  5e                       pop     esi
  0131A8  59                       pop     ecx
  0131A9  5b                       pop     ebx
  0131AA  c3                       retn
  0131AB  90                       nop

ZSplit_:  ; 131AC
  0131AC  53                       push    ebx
  0131AD  51                       push    ecx
  0131AE  52                       push    edx
  0131AF  56                       push    esi
  0131B0  57                       push    edi
  0131B1  55                       push    ebp
  0131B2  83 ec 08                 sub     esp, 8
  0131B5  8b 0d dc 32 0d 00        mov     ecx, _Numoutverts; D:\SOURCE\PREY\clip.c
  0131BB  8b 35 e4 32 0d 00        mov     esi, _Numinverts; D:\SOURCE\PREY\clip.c
  0131C1  8b 3d ec 32 0d 00        mov     edi, __emptyvertexptr; D:\SOURCE\PREY\clip.c
  0131C7  8b 6c 24 28              mov     ebp, [esp+20h+arg_4]
  0131CB  31 db                    xor     ebx, ebx
  0131CD  8b 44 24 2c              mov     eax, [esp+20h+arg_8]
  0131D1  89 1c 24                 mov     [esp+20h+var_20], ebx
  0131D4  8b 54 85 fc              mov     edx, [ebp+eax*4-4]
  0131D8  85 c0                    test    eax, eax
  0131DA  0f 8e 28 01 00 00        jle     loc_13308
  0131E0  8b 5d 00                 mov     ebx, [ebp+0]
  0131E3  d9 43 14                 fld     dword ptr [ebx+14h]
  0131E6  d8 5c 24 24              fcomp   [esp+20h+arg_0]
  0131EA  df e0                    fnstsw  ax
  0131EC  9e                       sahf
  0131ED  0f 83 80 00 00 00        jnb     loc_13273
  0131F3  d9 42 14                 fld     dword ptr [edx+14h]
  0131F6  d8 5c 24 24              fcomp   [esp+20h+arg_0]
  0131FA  df e0                    fnstsw  ax
  0131FC  9e                       sahf
  0131FD  72 67                    jb      short loc_13266
  0131FF  d9 43 14                 fld     dword ptr [ebx+14h]
  013202  d8 62 14                 fsub    dword ptr [edx+14h]
  013205  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  013208  d9 44 24 24              fld     [esp+20h+arg_0]
  01320C  d8 62 14                 fsub    dword ptr [edx+14h]
  01320F  d9 c9                    fxch    st(1)
  013211  d8 62 0c                 fsub    dword ptr [edx+0Ch]
  013214  d9 c9                    fxch    st(1)
  013216  de f2                    fdivrp  st(2), st
  013218  d8 c9                    fmul    st, st(1)
  01321A  d8 42 0c                 fadd    dword ptr [edx+0Ch]
  01321D  89 f8                    mov     eax, edi
  01321F  d9 58 0c                 fstp    dword ptr [eax+0Ch]
  013222  d9 43 10                 fld     dword ptr [ebx+10h]
  013225  d8 62 10                 fsub    dword ptr [edx+10h]
  013228  d8 c9                    fmul    st, st(1)
  01322A  d8 42 10                 fadd    dword ptr [edx+10h]
  01322D  d9 58 10                 fstp    dword ptr [eax+10h]
  013230  d9 43 14                 fld     dword ptr [ebx+14h]
  013233  d8 62 14                 fsub    dword ptr [edx+14h]
  013236  de c9                    fmulp   st(1), st
  013238  83 c7 20                 add     edi, 20h ; ' '
  01323B  d9 42 14                 fld     dword ptr [edx+14h]
  01323E  8d 14 8d 00 00 00 00     lea     edx, ds:0[ecx*4]
  013245  c7 40 18 00 00 00 00     mov     dword ptr [eax+18h], 0
  01324C  de c1                    faddp   st(1), st
  01324E  d9 58 14                 fstp    dword ptr [eax+14h]
  013251  89 82 c0 26 0d 00        mov     _Outvertarray[edx], eax; D:\SOURCE\PREY\clip.c
  013257  8d 14 b5 00 00 00 00     lea     edx, ds:0[esi*4]
  01325E  41                       inc     ecx
  01325F  46                       inc     esi
  013260  89 82 c0 24 0d 00        mov     _Invertarray[edx], eax; D:\SOURCE\PREY\clip.c
  013266  46                       inc     esi
  013267  89 1c b5 bc 24 0d 00     mov     dword_D24BC[esi*4], ebx
  01326E  e9 7b 00 00 00           jmp     loc_132EE
  013273  d9 42 14                 fld     dword ptr [edx+14h]
  013276  d8 5c 24 24              fcomp   [esp+20h+arg_0]
  01327A  df e0                    fnstsw  ax
  01327C  9e                       sahf
  01327D  73 67                    jnb     short loc_132E6
  01327F  d9 43 14                 fld     dword ptr [ebx+14h]
  013282  d8 62 14                 fsub    dword ptr [edx+14h]
  013285  d9 43 0c                 fld     dword ptr [ebx+0Ch]
  013288  d9 44 24 24              fld     [esp+20h+arg_0]
  01328C  d8 62 14                 fsub    dword ptr [edx+14h]
  01328F  d9 c9                    fxch    st(1)
  013291  d8 62 0c                 fsub    dword ptr [edx+0Ch]
  013294  d9 c9                    fxch    st(1)
  013296  de f2                    fdivrp  st(2), st
  013298  d8 c9                    fmul    st, st(1)
  01329A  d8 42 0c                 fadd    dword ptr [edx+0Ch]
  01329D  89 f8                    mov     eax, edi
  01329F  d9 58 0c                 fstp    dword ptr [eax+0Ch]
  0132A2  d9 43 10                 fld     dword ptr [ebx+10h]
  0132A5  d8 62 10                 fsub    dword ptr [edx+10h]
  0132A8  d8 c9                    fmul    st, st(1)
  0132AA  d8 42 10                 fadd    dword ptr [edx+10h]
  0132AD  d9 58 10                 fstp    dword ptr [eax+10h]
  0132B0  d9 43 14                 fld     dword ptr [ebx+14h]
  0132B3  d8 62 14                 fsub    dword ptr [edx+14h]
  0132B6  de c9                    fmulp   st(1), st
  0132B8  83 c7 20                 add     edi, 20h ; ' '
  0132BB  d9 42 14                 fld     dword ptr [edx+14h]
  0132BE  8d 14 b5 00 00 00 00     lea     edx, ds:0[esi*4]
  0132C5  c7 40 18 00 00 00 00     mov     dword ptr [eax+18h], 0
  0132CC  de c1                    faddp   st(1), st
  0132CE  d9 58 14                 fstp    dword ptr [eax+14h]
  0132D1  89 82 c0 24 0d 00        mov     _Invertarray[edx], eax; D:\SOURCE\PREY\clip.c
  0132D7  8d 14 8d 00 00 00 00     lea     edx, ds:0[ecx*4]
  0132DE  46                       inc     esi
  0132DF  41                       inc     ecx
  0132E0  89 82 c0 26 0d 00        mov     _Outvertarray[edx], eax; D:\SOURCE\PREY\clip.c
  0132E6  41                       inc     ecx
  0132E7  89 1c 8d bc 26 0d 00     mov     dword_D26BC[ecx*4], ebx
  0132EE  89 da                    mov     edx, ebx
  0132F0  8b 1c 24                 mov     ebx, [esp+20h+var_20]
  0132F3  43                       inc     ebx
  0132F4  89 1c 24                 mov     [esp+20h+var_20], ebx
  0132F7  89 d8                    mov     eax, ebx
  0132F9  8b 5c 24 2c              mov     ebx, [esp+20h+arg_8]
  0132FD  83 c5 04                 add     ebp, 4
  013300  39 d8                    cmp     eax, ebx
  013302  0f 8c d8 fe ff ff        jl      loc_131E0
  013308  89 3d ec 32 0d 00        mov     __emptyvertexptr, edi; D:\SOURCE\PREY\clip.c
  01330E  89 35 e4 32 0d 00        mov     _Numinverts, esi; D:\SOURCE\PREY\clip.c
  013314  89 0d dc 32 0d 00        mov     _Numoutverts, ecx; D:\SOURCE\PREY\clip.c
  01331A  83 c4 08                 add     esp, 8
  01331D  5d                       pop     ebp
  01331E  5f                       pop     edi
  01331F  5e                       pop     esi
  013320  5a                       pop     edx
  013321  59                       pop     ecx
  013322  5b                       pop     ebx
  013323  c2 0c 00                 retn    0Ch
  013326  8b c0                    mov     eax, eax

InView_:  ; 13328
  013328  83 ec 20                 sub     esp, 20h
  01332B  dd 44 24 2c              fld     [esp+20h+arg_8]
  01332F  dd 44 24 44              fld     [esp+20h+arg_20]
  013333  dc 64 24 24              fsub    [esp+20h+arg_0]
  013337  d9 c9                    fxch    st(1)
  013339  dc 64 24 3c              fsub    [esp+20h+arg_18]
  01333D  de c9                    fmulp   st(1), st
  01333F  dd 44 24 24              fld     [esp+20h+arg_0]
  013343  dd 44 24 2c              fld     [esp+20h+arg_8]
  013347  dc 64 24 4c              fsub    [esp+20h+arg_28]
  01334B  d9 c9                    fxch    st(1)
  01334D  dc 64 24 34              fsub    [esp+20h+arg_10]
  013351  de c9                    fmulp   st(1), st
  013353  de c1                    faddp   st(1), st
  013355  d9 ee                    fldz
  013357  de d9                    fcompp
  013359  df e0                    fnstsw  ax
  01335B  9e                       sahf
  01335C  73 07                    jnb     short loc_13365
  01335E  b8 01 00 00 00           mov     eax, 1
  013363  eb 02                    jmp     short loc_13367
  013365  31 c0                    xor     eax, eax
  013367  83 c4 20                 add     esp, 20h
  01336A  c2 30 00                 retn    30h ; '0'
  01336D  8d 40 00                 lea     eax, [eax+0]

LineIntersect_:  ; 13370
  013370  52                       push    edx
  013371  83 ec 50                 sub     esp, 50h
  013374  8b 84 24 8c 00 00 00     mov     eax, [esp+54h+arg_34]
  01337B  8b 54 24 58              mov     edx, dword ptr [esp+54h+arg_0]
  01337F  89 54 24 40              mov     dword ptr [esp+54h+var_14], edx
  013383  8b 54 24 5c              mov     edx, dword ptr [esp+54h+arg_0+4]
  013387  89 54 24 44              mov     dword ptr [esp+54h+var_14+4], edx
  01338B  8b 54 24 60              mov     edx, dword ptr [esp+54h+arg_8]
  01338F  dd 44 24 70              fld     [esp+54h+arg_18]
  013393  89 54 24 38              mov     dword ptr [esp+54h+var_1C], edx
  013397  8b 54 24 64              mov     edx, dword ptr [esp+54h+arg_8+4]
  01339B  dd 44 24 40              fld     [esp+54h+var_14]
  01339F  89 54 24 3c              mov     dword ptr [esp+54h+var_1C+4], edx
  0133A3  dd 44 24 78              fld     [esp+54h+arg_20]
  0133A7  d9 c9                    fxch    st(1)
  0133A9  d8 e1                    fsub    st, st(1)
  0133AB  d9 ca                    fxch    st(2)
  0133AD  dc 6c 24 38              fsubr   [esp+54h+var_1C]
  0133B1  dc ca                    fmul    st(2), st
  0133B3  dd 84 24 80 00 00 00     fld     [esp+54h+arg_28]
  0133BA  dd 44 24 40              fld     [esp+54h+var_14]
  0133BE  8b 54 24 68              mov     edx, dword ptr [esp+54h+arg_10]
  0133C2  d9 c9                    fxch    st(1)
  0133C4  dc 64 24 38              fsub    [esp+54h+var_1C]
  0133C8  89 54 24 30              mov     dword ptr [esp+54h+var_24], edx
  0133CC  8b 54 24 6c              mov     edx, dword ptr [esp+54h+arg_10+4]
  0133D0  89 54 24 34              mov     dword ptr [esp+54h+var_24+4], edx
  0133D4  8b 94 24 88 00 00 00     mov     edx, [esp+54h+arg_30]
  0133DB  d9 c9                    fxch    st(1)
  0133DD  dc 64 24 30              fsub    [esp+54h+var_24]
  0133E1  dc c9                    fmul    st(1), st
  0133E3  dd 02                    fld     qword ptr [edx]
  0133E5  d9 ca                    fxch    st(2)
  0133E7  de c5                    faddp   st(5), st
  0133E9  d9 c9                    fxch    st(1)
  0133EB  d8 e3                    fsub    st, st(3)
  0133ED  d9 ca                    fxch    st(2)
  0133EF  d8 ca                    fmul    st, st(2)
  0133F1  dd 84 24 80 00 00 00     fld     [esp+54h+arg_28]
  0133F8  dc 20                    fsub    qword ptr [eax]
  0133FA  d9 ca                    fxch    st(2)
  0133FC  d8 ca                    fmul    st, st(2)
  0133FE  de c1                    faddp   st(1), st
  013400  de fc                    fdivp   st(4), st
  013402  d9 c3                    fld     st(3)
  013404  de ca                    fmulp   st(2), st
  013406  de cb                    fmulp   st(3), st
  013408  de c1                    faddp   st(1), st
  01340A  d9 c9                    fxch    st(1)
  01340C  dc ac 24 80 00 00 00     fsubr   [esp+54h+arg_28]
  013413  d9 c9                    fxch    st(1)
  013415  dd 1a                    fstp    qword ptr [edx]
  013417  dd 18                    fstp    qword ptr [eax]
  013419  83 c4 50                 add     esp, 50h
  01341C  5a                       pop     edx
  01341D  c2 38 00                 retn    38h ; '8'

LineClip_:  ; 13420
  013420  53                       push    ebx
  013421  51                       push    ecx
  013422  52                       push    edx
  013423  56                       push    esi
  013424  57                       push    edi
  013425  55                       push    ebp
  013426  89 e5                    mov     ebp, esp
  013428  81 ec 10 01 00 00        sub     esp, 110h
  01342E  83 e4 f8                 and     esp, 0FFFFFFF8h
  013431  8b 55 1c                 mov     edx, [ebp+arg_0]
  013434  89 94 24 f0 00 00 00     mov     [esp+110h+var_20], edx
  01343B  8b 55 20                 mov     edx, [ebp+arg_4]
  01343E  89 94 24 f4 00 00 00     mov     [esp+110h+var_20+4], edx
  013445  8b 55 24                 mov     edx, [ebp+arg_8]
  013448  89 94 24 08 01 00 00     mov     [esp+110h+var_8], edx
  01344F  8b 55 28                 mov     edx, [ebp+arg_C]
  013452  89 94 24 0c 01 00 00     mov     [esp+110h+var_8+4], edx
  013459  8b 55 2c                 mov     edx, dword ptr [ebp+arg_10]
  01345C  89 94 24 00 01 00 00     mov     dword ptr [esp+110h+var_10], edx
  013463  8b 55 30                 mov     edx, dword ptr [ebp+arg_10+4]
  013466  89 94 24 04 01 00 00     mov     dword ptr [esp+110h+var_10+4], edx
  01346D  8b 55 34                 mov     edx, dword ptr [ebp+arg_18]
  013470  89 94 24 f8 00 00 00     mov     dword ptr [esp+110h+var_18], edx
  013477  8b 55 38                 mov     edx, dword ptr [ebp+arg_18+4]
  01347A  bb 01 00 00 00           mov     ebx, 1
  01347F  89 94 24 fc 00 00 00     mov     dword ptr [esp+110h+var_18+4], edx
  013486  31 d2                    xor     edx, edx
  013488  b9 08 00 00 00           mov     ecx, 8
  01348D  89 e7                    mov     edi, esp
  01348F  8d b2 90 25 04 00        lea     esi, _ClipLine[edx]; D:\SOURCE\PREY\clip.c
  013495  f3 a5                    rep movsd
  013497  b9 08 00 00 00           mov     ecx, 8
  01349C  8d 7c 24 60              lea     edi, [esp+110h+var_B0]
  0134A0  89 e6                    mov     esi, esp
  0134A2  f3 a5                    rep movsd
  0134A4  dd 44 24 68              fld     [esp+110h+var_A8]
  0134A8  dd 84 24 f0 00 00 00     fld     qword ptr [esp+110h+var_20]
  0134AF  dc 64 24 60              fsub    [esp+110h+var_B0]
  0134B3  d9 c9                    fxch    st(1)
  0134B5  dc 64 24 78              fsub    [esp+110h+var_98]
  0134B9  de c9                    fmulp   st(1), st
  0134BB  dd 44 24 60              fld     [esp+110h+var_B0]
  0134BF  dd 44 24 68              fld     [esp+110h+var_A8]
  0134C3  dc a4 24 08 01 00 00     fsub    qword ptr [esp+110h+var_8]
  0134CA  d9 c9                    fxch    st(1)
  0134CC  dc 64 24 70              fsub    [esp+110h+var_A0]
  0134D0  de c9                    fmulp   st(1), st
  0134D2  de c1                    faddp   st(1), st
  0134D4  d9 ee                    fldz
  0134D6  de d9                    fcompp
  0134D8  df e0                    fnstsw  ax
  0134DA  9e                       sahf
  0134DB  73 07                    jnb     short loc_134E4
  0134DD  bf 01 00 00 00           mov     edi, 1
  0134E2  eb 02                    jmp     short loc_134E6
  0134E4  31 ff                    xor     edi, edi
  0134E6  85 ff                    test    edi, edi
  0134E8  0f 84 b2 00 00 00        jz      loc_135A0
  0134EE  b9 08 00 00 00           mov     ecx, 8
  0134F3  89 e7                    mov     edi, esp
  0134F5  8d b2 90 25 04 00        lea     esi, _ClipLine[edx]; D:\SOURCE\PREY\clip.c
  0134FB  f3 a5                    rep movsd
  0134FD  b9 08 00 00 00           mov     ecx, 8
  013502  8d 7c 24 20              lea     edi, [esp+110h+var_F0]
  013506  89 e6                    mov     esi, esp
  013508  f3 a5                    rep movsd
  01350A  dd 44 24 28              fld     [esp+110h+var_E8]
  01350E  dd 84 24 00 01 00 00     fld     [esp+110h+var_10]
  013515  dc 64 24 20              fsub    [esp+110h+var_F0]
  013519  d9 c9                    fxch    st(1)
  01351B  dc 64 24 38              fsub    [esp+110h+var_D8]
  01351F  de c9                    fmulp   st(1), st
  013521  dd 44 24 20              fld     [esp+110h+var_F0]
  013525  dd 44 24 28              fld     [esp+110h+var_E8]
  013529  dc a4 24 f8 00 00 00     fsub    [esp+110h+var_18]
  013530  d9 c9                    fxch    st(1)
  013532  dc 64 24 30              fsub    [esp+110h+var_E0]
  013536  de c9                    fmulp   st(1), st
  013538  de c1                    faddp   st(1), st
  01353A  d9 ee                    fldz
  01353C  de d9                    fcompp
  01353E  df e0                    fnstsw  ax
  013540  9e                       sahf
  013541  73 07                    jnb     short loc_1354A
  013543  bf 01 00 00 00           mov     edi, 1
  013548  eb 02                    jmp     short loc_1354C
  01354A  31 ff                    xor     edi, edi
  01354C  85 ff                    test    edi, edi
  01354E  0f 85 f9 00 00 00        jnz     loc_1364D
  013554  8d bc 24 f8 00 00 00     lea     edi, [esp+110h+var_18]
  01355B  57                       push    edi; int
  01355C  8d bc 24 04 01 00 00     lea     edi, [esp+114h+var_10]
  013563  57                       push    edi; int
  013564  8b 8c 24 14 01 00 00     mov     ecx, [esp+118h+var_8+4]
  01356B  51                       push    ecx
  01356C  8b b4 24 14 01 00 00     mov     esi, [esp+11Ch+var_8]
  013573  56                       push    esi; double
  013574  8b bc 24 04 01 00 00     mov     edi, [esp+120h+var_20+4]
  01357B  57                       push    edi
  01357C  8b 84 24 04 01 00 00     mov     eax, [esp+124h+var_20]
  013583  50                       push    eax; double
  013584  b9 08 00 00 00           mov     ecx, 8
  013589  83 ec 20                 sub     esp, 20h
  01358C  8d b2 90 25 04 00        lea     esi, _ClipLine[edx]; D:\SOURCE\PREY\clip.c
  013592  89 e7                    mov     edi, esp
  013594  f3 a5                    rep movsd
  013596  e8 d5 fd ff ff           call    LineIntersect_; D:\SOURCE\PREY\clip.c
  01359B  e9 ad 00 00 00           jmp     loc_1364D
  0135A0  b9 08 00 00 00           mov     ecx, 8
  0135A5  89 e7                    mov     edi, esp
  0135A7  8d b2 90 25 04 00        lea     esi, _ClipLine[edx]; D:\SOURCE\PREY\clip.c
  0135AD  f3 a5                    rep movsd
  0135AF  b9 08 00 00 00           mov     ecx, 8
  0135B4  8d 7c 24 40              lea     edi, [esp+110h+var_D0]
  0135B8  89 e6                    mov     esi, esp
  0135BA  f3 a5                    rep movsd
  0135BC  dd 44 24 48              fld     [esp+110h+var_C8]
  0135C0  dd 84 24 00 01 00 00     fld     [esp+110h+var_10]
  0135C7  dc 64 24 40              fsub    [esp+110h+var_D0]
  0135CB  d9 c9                    fxch    st(1)
  0135CD  dc 64 24 58              fsub    [esp+110h+var_B8]
  0135D1  de c9                    fmulp   st(1), st
  0135D3  dd 44 24 40              fld     [esp+110h+var_D0]
  0135D7  dd 44 24 48              fld     [esp+110h+var_C8]
  0135DB  dc a4 24 f8 00 00 00     fsub    [esp+110h+var_18]
  0135E2  d9 c9                    fxch    st(1)
  0135E4  dc 64 24 50              fsub    [esp+110h+var_C0]
  0135E8  de c9                    fmulp   st(1), st
  0135EA  de c1                    faddp   st(1), st
  0135EC  d9 ee                    fldz
  0135EE  de d9                    fcompp
  0135F0  df e0                    fnstsw  ax
  0135F2  9e                       sahf
  0135F3  73 07                    jnb     short loc_135FC
  0135F5  bf 01 00 00 00           mov     edi, 1
  0135FA  eb 02                    jmp     short loc_135FE
  0135FC  31 ff                    xor     edi, edi
  0135FE  85 ff                    test    edi, edi
  013600  74 49                    jz      short loc_1364B
  013602  8d bc 24 08 01 00 00     lea     edi, [esp+110h+var_8]
  013609  57                       push    edi; int
  01360A  8d bc 24 f4 00 00 00     lea     edi, [esp+114h+var_20]
  013611  57                       push    edi; int
  013612  8b 8c 24 04 01 00 00     mov     ecx, dword ptr [esp+118h+var_18+4]
  013619  51                       push    ecx
  01361A  8b b4 24 04 01 00 00     mov     esi, dword ptr [esp+11Ch+var_18]
  013621  56                       push    esi; double
  013622  8b bc 24 14 01 00 00     mov     edi, dword ptr [esp+120h+var_10+4]
  013629  57                       push    edi
  01362A  8b 84 24 14 01 00 00     mov     eax, dword ptr [esp+124h+var_10]
  013631  50                       push    eax; double
  013632  b9 08 00 00 00           mov     ecx, 8
  013637  83 ec 20                 sub     esp, 20h
  01363A  8d b2 90 25 04 00        lea     esi, _ClipLine[edx]; D:\SOURCE\PREY\clip.c
  013640  89 e7                    mov     edi, esp
  013642  f3 a5                    rep movsd
  013644  e8 27 fd ff ff           call    LineIntersect_; D:\SOURCE\PREY\clip.c
  013649  eb 02                    jmp     short loc_1364D
  01364B  31 db                    xor     ebx, ebx
  01364D  83 c2 20                 add     edx, 20h ; ' '
  013650  81 fa 80 00 00 00        cmp     edx, 80h
  013656  0f 85 2c fe ff ff        jnz     loc_13488
  01365C  85 db                    test    ebx, ebx
  01365E  74 7b                    jz      short loc_136DB
  013660  dd 84 24 f8 00 00 00     fld     [esp+110h+var_18]
  013667  dd 84 24 00 01 00 00     fld     [esp+110h+var_10]
  01366E  dd 84 24 08 01 00 00     fld     qword ptr [esp+110h+var_8]
  013675  dd 84 24 f0 00 00 00     fld     qword ptr [esp+110h+var_20]
  01367C  6a 1e                    push    1Eh
  01367E  d9 cb                    fxch    st(3)
  013680  e8 cd 98 00 00           call    __CHP; fchop
  013685  d9 ca                    fxch    st(2)
  013687  e8 c6 98 00 00           call    __CHP; fchop
  01368C  d9 c9                    fxch    st(1)
  01368E  e8 bf 98 00 00           call    __CHP; fchop
  013693  d9 cb                    fxch    st(3)
  013695  e8 b8 98 00 00           call    __CHP; fchop
  01369A  d9 ca                    fxch    st(2)
  01369C  db 9c 24 e4 00 00 00     fistp   [esp+114h+var_30]
  0136A3  db 9c 24 e8 00 00 00     fistp   [esp+114h+var_2C]
  0136AA  d9 c9                    fxch    st(1)
  0136AC  db 9c 24 ec 00 00 00     fistp   [esp+114h+var_28]
  0136B3  db 9c 24 f0 00 00 00     fistp   [esp+114h+var_24]
  0136BA  8b 8c 24 e4 00 00 00     mov     ecx, [esp+114h+var_30]
  0136C1  8b 9c 24 e8 00 00 00     mov     ebx, [esp+114h+var_2C]
  0136C8  8b 94 24 ec 00 00 00     mov     edx, [esp+114h+var_28]
  0136CF  8b 84 24 f0 00 00 00     mov     eax, [esp+114h+var_24]
  0136D6  e8 b1 f0 ff ff           call    BresenhamLine_; D:\SOURCE\PREY\engine.c
  0136DB  89 ec                    mov     esp, ebp
  0136DD  5d                       pop     ebp
  0136DE  5f                       pop     edi
  0136DF  5e                       pop     esi
  0136E0  5a                       pop     edx
  0136E1  59                       pop     ecx
  0136E2  5b                       pop     ebx
  0136E3  c2 20 00                 retn    20h ; ' '
  0136E6  00 00 00 00 00 00 00 00 00 00 align 10h
  0136F0  70 72 65 79 00           db 'prey',0
  0136F5  00 00 00                 align 4
  0136F8  00 00 00 00              dd 0
  0136FC  00 00 00                 db 3 dup(0)
  0136FF  2e 6c 62 6d 00           db '.lbm',0
  013704  00 00 00 00 00 00 00 00 00 00 8b c0 align 10h
