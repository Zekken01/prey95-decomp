
SetSphereRadius_:  ; 197F0
  0197F0  8b 44 24 04              mov     eax, [esp+arg_0]
  0197F4  a3 a0 44 0d 00           mov     __sphere_radius, eax; D:\SOURCE\PREY\actor.c
  0197F9  c2 04 00                 retn    4

RenderActors_:  ; 197FC
  0197FC  53                       push    ebx
  0197FD  51                       push    ecx
  0197FE  52                       push    edx
  0197FF  89 c1                    mov     ecx, eax
  019801  a1 a4 44 0d 00           mov     eax, _ActorList; D:\SOURCE\PREY\actor.c
  019806  8b 58 50                 mov     ebx, [eax+50h]
  019809  39 c3                    cmp     ebx, eax
  01980B  74 16                    jz      short loc_19823
  01980D  89 ca                    mov     edx, ecx
  01980F  89 d8                    mov     eax, ebx
  019811  e8 12 00 00 00           call    RenderActor_; D:\SOURCE\PREY\actor.c
  019816  8b 15 a4 44 0d 00        mov     edx, _ActorList; D:\SOURCE\PREY\actor.c
  01981C  8b 5b 50                 mov     ebx, [ebx+50h]
  01981F  39 d3                    cmp     ebx, edx
  019821  75 ea                    jnz     short loc_1980D
  019823  5a                       pop     edx
  019824  59                       pop     ecx
  019825  5b                       pop     ebx
  019826  c3                       retn
  019827  90                       nop

RenderActor_:  ; 19828
  019828  53                       push    ebx
  019829  51                       push    ecx
  01982A  56                       push    esi
  01982B  57                       push    edi
  01982C  55                       push    ebp
  01982D  83 ec 48                 sub     esp, 48h
  019830  89 c6                    mov     esi, eax
  019832  89 d7                    mov     edi, edx
  019834  d9 47 0c                 fld     dword ptr [edi+0Ch]
  019837  d8 48 0c                 fmul    dword ptr [eax+0Ch]
  01983A  d9 47 0c                 fld     dword ptr [edi+0Ch]
  01983D  d8 48 18                 fmul    dword ptr [eax+18h]
  019840  d9 47 0c                 fld     dword ptr [edi+0Ch]
  019843  d8 48 24                 fmul    dword ptr [eax+24h]
  019846  d9 47 10                 fld     dword ptr [edi+10h]
  019849  d8 48 10                 fmul    dword ptr [eax+10h]
  01984C  d9 47 60                 fld     dword ptr [edi+60h]
  01984F  d9 47 64                 fld     dword ptr [edi+64h]
  019852  d8 60 04                 fsub    dword ptr [eax+4]
  019855  d9 c9                    fxch    st(1)
  019857  d8 20                    fsub    dword ptr [eax]
  019859  d9 c9                    fxch    st(1)
  01985B  d9 54 24 34              fst     [esp+5Ch+var_28]
  01985F  d8 48 10                 fmul    dword ptr [eax+10h]
  019862  d9 c9                    fxch    st(1)
  019864  d9 54 24 30              fst     [esp+5Ch+var_2C]
  019868  d8 48 0c                 fmul    dword ptr [eax+0Ch]
  01986B  d9 47 68                 fld     dword ptr [edi+68h]
  01986E  d8 60 08                 fsub    dword ptr [eax+8]
  019871  d9 c9                    fxch    st(1)
  019873  de c2                    faddp   st(2), st
  019875  d9 54 24 38              fst     [esp+5Ch+var_24]
  019879  d8 48 14                 fmul    dword ptr [eax+14h]
  01987C  d9 44 24 34              fld     [esp+5Ch+var_28]
  019880  d9 c9                    fxch    st(1)
  019882  de c2                    faddp   st(2), st
  019884  d8 48 1c                 fmul    dword ptr [eax+1Ch]
  019887  d9 c9                    fxch    st(1)
  019889  d9 1c 24                 fstp    [esp+5Ch+var_5C]
  01988C  d9 44 24 30              fld     [esp+5Ch+var_2C]
  019890  d8 48 18                 fmul    dword ptr [eax+18h]
  019893  d9 44 24 34              fld     [esp+5Ch+var_28]
  019897  d8 48 28                 fmul    dword ptr [eax+28h]
  01989A  d9 c9                    fxch    st(1)
  01989C  de c2                    faddp   st(2), st
  01989E  d9 44 24 30              fld     [esp+5Ch+var_2C]
  0198A2  d9 cb                    fxch    st(3)
  0198A4  de c6                    faddp   st(6), st
  0198A6  d9 ca                    fxch    st(2)
  0198A8  d8 48 24                 fmul    dword ptr [eax+24h]
  0198AB  d9 47 14                 fld     dword ptr [edi+14h]
  0198AE  d8 48 14                 fmul    dword ptr [eax+14h]
  0198B1  d9 c9                    fxch    st(1)
  0198B3  de c3                    faddp   st(3), st
  0198B5  d9 47 10                 fld     dword ptr [edi+10h]
  0198B8  d9 c9                    fxch    st(1)
  0198BA  de c6                    faddp   st(6), st
  0198BC  d8 48 1c                 fmul    dword ptr [eax+1Ch]
  0198BF  d9 cd                    fxch    st(5)
  0198C1  d9 5c 24 0c              fstp    [esp+5Ch+var_50]
  0198C5  d9 47 18                 fld     dword ptr [edi+18h]
  0198C8  d9 cd                    fxch    st(5)
  0198CA  de c4                    faddp   st(4), st
  0198CC  d9 cc                    fxch    st(4)
  0198CE  d8 48 0c                 fmul    dword ptr [eax+0Ch]
  0198D1  d9 47 14                 fld     dword ptr [edi+14h]
  0198D4  d8 48 20                 fmul    dword ptr [eax+20h]
  0198D7  d9 47 10                 fld     dword ptr [edi+10h]
  0198DA  d8 48 28                 fmul    dword ptr [eax+28h]
  0198DD  d9 c9                    fxch    st(1)
  0198DF  de c5                    faddp   st(5), st
  0198E1  de c3                    faddp   st(3), st
  0198E3  d9 cb                    fxch    st(3)
  0198E5  d9 5c 24 10              fstp    [esp+5Ch+var_4C]
  0198E9  d9 44 24 38              fld     [esp+5Ch+var_24]
  0198ED  d8 48 20                 fmul    dword ptr [eax+20h]
  0198F0  d9 47 14                 fld     dword ptr [edi+14h]
  0198F3  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  0198F6  d9 47 1c                 fld     dword ptr [edi+1Ch]
  0198F9  d8 48 10                 fmul    dword ptr [eax+10h]
  0198FC  d9 c9                    fxch    st(1)
  0198FE  de c4                    faddp   st(4), st
  019900  de c4                    faddp   st(4), st
  019902  d9 ca                    fxch    st(2)
  019904  d9 5c 24 14              fstp    [esp+5Ch+var_48]
  019908  d9 44 24 38              fld     [esp+5Ch+var_24]
  01990C  d9 47 20                 fld     dword ptr [edi+20h]
  01990F  d8 48 14                 fmul    dword ptr [eax+14h]
  019912  de c4                    faddp   st(4), st
  019914  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  019917  d9 cb                    fxch    st(3)
  019919  d9 5c 24 24              fstp    [esp+5Ch+var_38]
  01991D  d9 47 18                 fld     dword ptr [edi+18h]
  019920  d8 48 18                 fmul    dword ptr [eax+18h]
  019923  d9 47 1c                 fld     dword ptr [edi+1Ch]
  019926  d8 48 1c                 fmul    dword ptr [eax+1Ch]
  019929  de c1                    faddp   st(1), st
  01992B  d9 47 20                 fld     dword ptr [edi+20h]
  01992E  d8 48 20                 fmul    dword ptr [eax+20h]
  019931  de c1                    faddp   st(1), st
  019933  d9 5c 24 28              fstp    [esp+5Ch+var_34]
  019937  d9 47 18                 fld     dword ptr [edi+18h]
  01993A  d8 48 24                 fmul    dword ptr [eax+24h]
  01993D  d9 47 1c                 fld     dword ptr [edi+1Ch]
  019940  d8 48 28                 fmul    dword ptr [eax+28h]
  019943  de c1                    faddp   st(1), st
  019945  d9 47 20                 fld     dword ptr [edi+20h]
  019948  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  01994B  de c1                    faddp   st(1), st
  01994D  d9 5c 24 2c              fstp    [esp+5Ch+var_30]
  019951  d9 47 24                 fld     dword ptr [edi+24h]
  019954  d8 48 0c                 fmul    dword ptr [eax+0Ch]
  019957  d9 ca                    fxch    st(2)
  019959  de c4                    faddp   st(4), st
  01995B  d9 47 24                 fld     dword ptr [edi+24h]
  01995E  d8 48 18                 fmul    dword ptr [eax+18h]
  019961  d9 cb                    fxch    st(3)
  019963  de c1                    faddp   st(1), st
  019965  d9 cb                    fxch    st(3)
  019967  d9 5c 24 04              fstp    [esp+5Ch+var_58]
  01996B  d9 47 24                 fld     dword ptr [edi+24h]
  01996E  d8 48 24                 fmul    dword ptr [eax+24h]
  019971  d9 cb                    fxch    st(3)
  019973  d9 5c 24 08              fstp    [esp+5Ch+var_54]
  019977  d9 47 28                 fld     dword ptr [edi+28h]
  01997A  d8 48 10                 fmul    dword ptr [eax+10h]
  01997D  d9 47 28                 fld     dword ptr [edi+28h]
  019980  d8 48 1c                 fmul    dword ptr [eax+1Ch]
  019983  d9 47 28                 fld     dword ptr [edi+28h]
  019986  d9 ca                    fxch    st(2)
  019988  de c3                    faddp   st(3), st
  01998A  d9 c9                    fxch    st(1)
  01998C  d8 48 28                 fmul    dword ptr [eax+28h]
  01998F  d9 47 2c                 fld     dword ptr [edi+2Ch]
  019992  d8 48 14                 fmul    dword ptr [eax+14h]
  019995  d9 ca                    fxch    st(2)
  019997  de c4                    faddp   st(4), st
  019999  de c4                    faddp   st(4), st
  01999B  d9 47 2c                 fld     dword ptr [edi+2Ch]
  01999E  d8 48 20                 fmul    dword ptr [eax+20h]
  0199A1  d9 47 2c                 fld     dword ptr [edi+2Ch]
  0199A4  d8 48 2c                 fmul    dword ptr [eax+2Ch]
  0199A7  ff 35 0c 33 0d 00        push    __aspect_ratio; float
  0199AD  8d 54 24 28              lea     edx, [esp+60h+var_38]
  0199B1  31 ed                    xor     ebp, ebp
  0199B3  8d 44 24 28              lea     eax, [esp+60h+var_38]
  0199B7  d9 ca                    fxch    st(2)
  0199B9  de c3                    faddp   st(3), st
  0199BB  de c3                    faddp   st(3), st
  0199BD  de c3                    faddp   st(3), st
  0199BF  d9 5c 24 1c              fstp    [esp+60h+var_44]
  0199C3  d9 5c 24 20              fstp    [esp+60h+var_40]
  0199C7  d9 5c 24 24              fstp    [esp+60h+var_3C]
  0199CB  e8 08 dc ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  0199D0  8b 56 34                 mov     edx, [esi+34h]
  0199D3  8b 4e 38                 mov     ecx, [esi+38h]
  0199D6  85 d2                    test    edx, edx
  0199D8  0f 8e a5 00 00 00        jle     loc_19A83
  0199DE  31 c0                    xor     eax, eax
  0199E0  d9 41 04                 fld     dword ptr [ecx+4]
  0199E3  d8 64 24 04              fsub    [esp+5Ch+var_58]
  0199E7  d9 44 24 10              fld     [esp+5Ch+var_4C]
  0199EB  d9 c9                    fxch    st(1)
  0199ED  d9 5c 24 40              fstp    [esp+5Ch+var_1C]
  0199F1  d8 4c 24 40              fmul    [esp+5Ch+var_1C]
  0199F5  d9 44 24 1c              fld     [esp+5Ch+var_40]
  0199F9  d9 01                    fld     dword ptr [ecx]
  0199FB  d8 24 24                 fsub    [esp+5Ch+var_5C]
  0199FE  d9 c9                    fxch    st(1)
  019A00  d8 4c 24 40              fmul    [esp+5Ch+var_1C]
  019A04  d9 c9                    fxch    st(1)
  019A06  d9 5c 24 3c              fstp    [esp+5Ch+var_20]
  019A0A  d9 44 24 0c              fld     [esp+5Ch+var_50]
  019A0E  d8 4c 24 3c              fmul    [esp+5Ch+var_20]
  019A12  d9 41 08                 fld     dword ptr [ecx+8]
  019A15  d8 64 24 08              fsub    [esp+5Ch+var_54]
  019A19  d9 c9                    fxch    st(1)
  019A1B  de c3                    faddp   st(3), st
  019A1D  d9 5c 24 44              fstp    [esp+5Ch+var_18]
  019A21  d9 44 24 14              fld     [esp+5Ch+var_48]
  019A25  d8 4c 24 44              fmul    [esp+5Ch+var_18]
  019A29  d9 44 24 18              fld     [esp+5Ch+var_44]
  019A2D  d9 c9                    fxch    st(1)
  019A2F  de c3                    faddp   st(3), st
  019A31  d8 4c 24 3c              fmul    [esp+5Ch+var_20]
  019A35  d9 ca                    fxch    st(2)
  019A37  d9 59 0c                 fstp    dword ptr [ecx+0Ch]
  019A3A  d9 44 24 28              fld     [esp+5Ch+var_34]
  019A3E  d8 4c 24 40              fmul    [esp+5Ch+var_1C]
  019A42  d9 ca                    fxch    st(2)
  019A44  de c1                    faddp   st(1), st
  019A46  d9 44 24 24              fld     [esp+5Ch+var_38]
  019A4A  d8 4c 24 3c              fmul    [esp+5Ch+var_20]
  019A4E  d9 44 24 20              fld     [esp+5Ch+var_3C]
  019A52  d9 c9                    fxch    st(1)
  019A54  de c3                    faddp   st(3), st
  019A56  d8 4c 24 44              fmul    [esp+5Ch+var_18]
  019A5A  d9 44 24 2c              fld     [esp+5Ch+var_30]
  019A5E  d8 4c 24 44              fmul    [esp+5Ch+var_18]
  019A62  45                       inc     ebp
  019A63  88 41 1c                 mov     [ecx+1Ch], al
  019A66  d9 c9                    fxch    st(1)
  019A68  de c2                    faddp   st(2), st
  019A6A  89 41 18                 mov     [ecx+18h], eax
  019A6D  de c2                    faddp   st(2), st
  019A6F  d9 59 14                 fstp    dword ptr [ecx+14h]
  019A72  d9 59 10                 fstp    dword ptr [ecx+10h]
  019A75  8b 5e 34                 mov     ebx, [esi+34h]
  019A78  83 c1 20                 add     ecx, 20h ; ' '
  019A7B  39 dd                    cmp     ebp, ebx
  019A7D  0f 8c 5d ff ff ff        jl      loc_199E0
  019A83  8b 46 30                 mov     eax, [esi+30h]
  019A86  8b 4e 3c                 mov     ecx, [esi+3Ch]
  019A89  31 ed                    xor     ebp, ebp
  019A8B  85 c0                    test    eax, eax
  019A8D  0f 8e ed 00 00 00        jle     loc_19B80
  019A93  d9 44 24 04              fld     [esp+5Ch+var_58]
  019A97  d8 49 40                 fmul    dword ptr [ecx+40h]
  019A9A  d9 04 24                 fld     [esp+5Ch+var_5C]
  019A9D  d8 49 3c                 fmul    dword ptr [ecx+3Ch]
  019AA0  de c1                    faddp   st(1), st
  019AA2  d9 44 24 08              fld     [esp+5Ch+var_54]
  019AA6  d8 49 44                 fmul    dword ptr [ecx+44h]
  019AA9  de c1                    faddp   st(1), st
  019AAB  d8 41 58                 fadd    dword ptr [ecx+58h]
  019AAE  d9 ee                    fldz
  019AB0  de d9                    fcompp
  019AB2  df e0                    fnstsw  ax
  019AB4  9e                       sahf
  019AB5  0f 93 c0                 setnb   al
  019AB8  25 ff 00 00 00           and     eax, 0FFh
  019ABD  0f 85 ab 00 00 00        jnz     loc_19B6E
  019AC3  89 c8                    mov     eax, ecx
  019AC5  e8 1e 94 ff ff           call    Clip_; D:\SOURCE\PREY\clip.c
  019ACA  8b 1d f0 32 0d 00        mov     ebx, _Numclippedverts; D:\SOURCE\PREY\clip.c
  019AD0  83 fb 03                 cmp     ebx, 3
  019AD3  0f 8c 95 00 00 00        jl      loc_19B6E
  019AD9  d9 41 3c                 fld     dword ptr [ecx+3Ch]
  019ADC  d8 4e 0c                 fmul    dword ptr [esi+0Ch]
  019ADF  d9 41 40                 fld     dword ptr [ecx+40h]
  019AE2  d8 4e 18                 fmul    dword ptr [esi+18h]
  019AE5  de c1                    faddp   st(1), st
  019AE7  d9 41 44                 fld     dword ptr [ecx+44h]
  019AEA  d8 4e 24                 fmul    dword ptr [esi+24h]
  019AED  de c1                    faddp   st(1), st
  019AEF  d9 41 3c                 fld     dword ptr [ecx+3Ch]
  019AF2  d9 c9                    fxch    st(1)
  019AF4  d9 59 0c                 fstp    dword ptr [ecx+0Ch]
  019AF7  d8 4e 10                 fmul    dword ptr [esi+10h]
  019AFA  d9 41 40                 fld     dword ptr [ecx+40h]
  019AFD  d8 4e 1c                 fmul    dword ptr [esi+1Ch]
  019B00  de c1                    faddp   st(1), st
  019B02  d9 41 44                 fld     dword ptr [ecx+44h]
  019B05  d8 4e 28                 fmul    dword ptr [esi+28h]
  019B08  de c1                    faddp   st(1), st
  019B0A  d9 41 3c                 fld     dword ptr [ecx+3Ch]
  019B0D  d9 c9                    fxch    st(1)
  019B0F  d9 59 10                 fstp    dword ptr [ecx+10h]
  019B12  d8 4e 14                 fmul    dword ptr [esi+14h]
  019B15  d9 41 40                 fld     dword ptr [ecx+40h]
  019B18  d8 4e 20                 fmul    dword ptr [esi+20h]
  019B1B  de c1                    faddp   st(1), st
  019B1D  d9 41 44                 fld     dword ptr [ecx+44h]
  019B20  d8 4e 2c                 fmul    dword ptr [esi+2Ch]
  019B23  b8 d8 31 0d 00           mov     eax, offset _Postclipvert; D:\SOURCE\PREY\clip.c
  019B28  89 da                    mov     edx, ebx
  019B2A  de c1                    faddp   st(1), st
  019B2C  89 fb                    mov     ebx, edi
  019B2E  d9 59 14                 fstp    dword ptr [ecx+14h]
  019B31  e8 36 86 ff ff           call    MakeLinkedBrep_; D:\SOURCE\PREY\engine.c
  019B36  8a 01                    mov     al, [ecx]
  019B38  a2 b4 24 0d 00           mov     _currcolor, al; D:\SOURCE\PREY\engine.c
  019B3D  a0 b5 24 0d 00           mov     al, _currdrawmode; D:\SOURCE\PREY\engine.c
  019B42  84 c0                    test    al, al
  019B44  76 06                    jbe     short loc_19B4C
  019B46  3c 02                    cmp     al, 2
  019B48  76 16                    jbe     short loc_19B60
  019B4A  eb 22                    jmp     short loc_19B6E
  019B4C  31 d2                    xor     edx, edx
  019B4E  a1 9c 24 0d 00           mov     eax, __currentlbrep; D:\SOURCE\PREY\engine.c
  019B53  8a 15 90 24 0d 00        mov     dl, byte ptr _Red; D:\SOURCE\PREY\engine.c
  019B59  e8 62 7d ff ff           call    Wireframe_; D:\SOURCE\PREY\engine.c
  019B5E  eb 0e                    jmp     short loc_19B6E
  019B60  a1 9c 24 0d 00           mov     eax, __currentlbrep; D:\SOURCE\PREY\engine.c
  019B65  89 fb                    mov     ebx, edi
  019B67  89 ca                    mov     edx, ecx
  019B69  e8 ca 80 ff ff           call    ZBufferFill_; D:\SOURCE\PREY\engine.c
  019B6E  45                       inc     ebp
  019B6F  8b 56 30                 mov     edx, [esi+30h]
  019B72  81 c1 b0 00 00 00        add     ecx, 0B0h
  019B78  39 d5                    cmp     ebp, edx
  019B7A  0f 8c 13 ff ff ff        jl      loc_19A93
  019B80  83 c4 48                 add     esp, 48h
  019B83  5d                       pop     ebp
  019B84  5f                       pop     edi
  019B85  5e                       pop     esi
  019B86  59                       pop     ecx
  019B87  5b                       pop     ebx
  019B88  c3                       retn
  019B89  8d 40 00                 lea     eax, [eax+0]

BackFacing_:  ; 19B8C
  019B8C  d9 40 04                 fld     dword ptr [eax+4]
  019B8F  d8 4a 40                 fmul    dword ptr [edx+40h]
  019B92  d9 00                    fld     dword ptr [eax]
  019B94  d8 4a 3c                 fmul    dword ptr [edx+3Ch]
  019B97  de c1                    faddp   st(1), st
  019B99  d9 40 08                 fld     dword ptr [eax+8]
  019B9C  d8 4a 44                 fmul    dword ptr [edx+44h]
  019B9F  de c1                    faddp   st(1), st
  019BA1  d8 42 58                 fadd    dword ptr [edx+58h]
  019BA4  d9 ee                    fldz
  019BA6  de d9                    fcompp
  019BA8  df e0                    fnstsw  ax
  019BAA  9e                       sahf
  019BAB  0f 93 c0                 setnb   al
  019BAE  25 ff 00 00 00           and     eax, 0FFh
  019BB3  c3                       retn

PlayerTryMove_:  ; 19BB4
  019BB4  53                       push    ebx
  019BB5  51                       push    ecx
  019BB6  56                       push    esi
  019BB7  57                       push    edi
  019BB8  55                       push    ebp
  019BB9  83 ec 1c                 sub     esp, 1Ch
  019BBC  89 c6                    mov     esi, eax
  019BBE  89 d1                    mov     ecx, edx
  019BC0  83 3d 18 26 04 00 00     cmp     _gravity, 0; D:\SOURCE\PREY\input.c
  019BC7  74 0e                    jz      short loc_19BD7
  019BC9  bb e4 26 04 00           mov     ebx, offset _GravityVector; D:\SOURCE\PREY\actor.c
  019BCE  89 ca                    mov     edx, ecx
  019BD0  89 c8                    mov     eax, ecx
  019BD2  e8 c9 d9 ff ff           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  019BD7  8b 41 60                 mov     eax, [ecx+60h]
  019BDA  89 04 24                 mov     [esp+30h+var_30], eax
  019BDD  d9 41 64                 fld     dword ptr [ecx+64h]
  019BE0  d8 05 dc 08 04 00        fadd    flt_408DC
  019BE6  d9 5c 24 04              fstp    [esp+30h+var_2C]
  019BEA  8b 41 68                 mov     eax, [ecx+68h]
  019BED  bb 00 00 48 43           mov     ebx, 43480000h
  019BF2  89 44 24 08              mov     [esp+30h+var_28], eax
  019BF6  89 c8                    mov     eax, ecx
  019BF8  89 1d a0 44 0d 00        mov     __sphere_radius, ebx; D:\SOURCE\PREY\actor.c
  019BFE  e8 f1 d9 ff ff           call    VECTOR3_VectorLength_; D:\SOURCE\PREY\vector3.c
  019C03  d9 54 24 18              fst     [esp+30h+var_18]
  019C07  d8 1d e0 08 04 00        fcomp   flt_408E0
  019C0D  df e0                    fnstsw  ax
  019C0F  9e                       sahf
  019C10  76 19                    jbe     short loc_19C2B
  019C12  d9 05 e0 08 04 00        fld     flt_408E0
  019C18  d8 74 24 18              fdiv    [esp+30h+var_18]
  019C1C  89 ca                    mov     edx, ecx
  019C1E  83 ec 04                 sub     esp, 4
  019C21  89 c8                    mov     eax, ecx
  019C23  d9 1c 24                 fstp    [esp+34h+var_34]; float
  019C26  e8 ad d9 ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  019C2B  bf 80 44 0d 00           mov     edi, offset _CollisionNode; D:\SOURCE\PREY\actor.c
  019C30  bd 80 40 0d 00           mov     ebp, offset _EmptyBlocker; D:\SOURCE\PREY\actor.c
  019C35  89 e2                    mov     edx, esp
  019C37  a1 ac 44 0d 00           mov     eax, _BlockerList; D:\SOURCE\PREY\actor.c
  019C3C  89 cb                    mov     ebx, ecx
  019C3E  89 40 0c                 mov     [eax+0Ch], eax
  019C41  89 3d b4 44 0d 00        mov     __collisiondptr, edi; D:\SOURCE\PREY\actor.c
  019C47  89 40 08                 mov     [eax+8], eax
  019C4A  8d 44 24 0c              lea     eax, [esp+30h+var_24]
  019C4E  89 2d b8 44 0d 00        mov     _newblocker, ebp; D:\SOURCE\PREY\actor.c
  019C54  e8 47 d9 ff ff           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  019C59  8d 54 24 0c              lea     edx, [esp+30h+var_24]
  019C5D  89 f0                    mov     eax, esi
  019C5F  e8 1c 05 00 00           call    CollectBlockingCandidates_; D:\SOURCE\PREY\actor.c
  019C64  89 cb                    mov     ebx, ecx
  019C66  89 e2                    mov     edx, esp
  019C68  89 f0                    mov     eax, esi
  019C6A  e8 cd 06 00 00           call    ProcessBlockingCandidates_; D:\SOURCE\PREY\actor.c
  019C6F  d9 44 24 04              fld     [esp+30h+var_2C]
  019C73  b8 00 00 e1 44           mov     eax, 44E10000h
  019C78  89 e2                    mov     edx, esp
  019C7A  89 3d b4 44 0d 00        mov     __collisiondptr, edi; D:\SOURCE\PREY\actor.c
  019C80  a3 a0 44 0d 00           mov     __sphere_radius, eax; D:\SOURCE\PREY\actor.c
  019C85  d8 05 e4 08 04 00        fadd    flt_408E4
  019C8B  a1 ac 44 0d 00           mov     eax, _BlockerList; D:\SOURCE\PREY\actor.c
  019C90  d9 5c 24 04              fstp    [esp+30h+var_2C]
  019C94  89 40 0c                 mov     [eax+0Ch], eax
  019C97  89 cb                    mov     ebx, ecx
  019C99  89 40 08                 mov     [eax+8], eax
  019C9C  8d 44 24 0c              lea     eax, [esp+30h+var_24]
  019CA0  89 2d b8 44 0d 00        mov     _newblocker, ebp; D:\SOURCE\PREY\actor.c
  019CA6  e8 f5 d8 ff ff           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  019CAB  8d 54 24 0c              lea     edx, [esp+30h+var_24]
  019CAF  89 f0                    mov     eax, esi
  019CB1  e8 ca 04 00 00           call    CollectBlockingCandidates_; D:\SOURCE\PREY\actor.c
  019CB6  89 cb                    mov     ebx, ecx
  019CB8  89 e2                    mov     edx, esp
  019CBA  89 f0                    mov     eax, esi
  019CBC  e8 7b 06 00 00           call    ProcessBlockingCandidates_; D:\SOURCE\PREY\actor.c
  019CC1  d9 04 24                 fld     [esp+30h+var_30]
  019CC4  d8 01                    fadd    dword ptr [ecx]
  019CC6  d9 44 24 04              fld     [esp+30h+var_2C]
  019CCA  d9 c9                    fxch    st(1)
  019CCC  d9 1c 24                 fstp    [esp+30h+var_30]
  019CCF  d8 41 04                 fadd    dword ptr [ecx+4]
  019CD2  d9 44 24 08              fld     [esp+30h+var_28]
  019CD6  d9 c9                    fxch    st(1)
  019CD8  d9 5c 24 04              fstp    [esp+30h+var_2C]
  019CDC  d8 41 08                 fadd    dword ptr [ecx+8]
  019CDF  8b 04 24                 mov     eax, [esp+30h+var_30]
  019CE2  d9 5c 24 08              fstp    [esp+30h+var_28]
  019CE6  89 41 60                 mov     [ecx+60h], eax
  019CE9  8b 44 24 04              mov     eax, [esp+30h+var_2C]
  019CED  89 41 64                 mov     [ecx+64h], eax
  019CF0  8b 44 24 08              mov     eax, [esp+30h+var_28]
  019CF4  8b 35 18 26 04 00        mov     esi, _gravity; D:\SOURCE\PREY\input.c
  019CFA  89 41 68                 mov     [ecx+68h], eax
  019CFD  85 f6                    test    esi, esi
  019CFF  75 08                    jnz     short loc_19D09
  019D01  89 71 04                 mov     [ecx+4], esi
  019D04  89 71 08                 mov     [ecx+8], esi
  019D07  89 31                    mov     [ecx], esi
  019D09  83 c4 1c                 add     esp, 1Ch
  019D0C  5d                       pop     ebp
  019D0D  5f                       pop     edi
  019D0E  5e                       pop     esi
  019D0F  59                       pop     ecx
  019D10  5b                       pop     ebx
  019D11  c3                       retn
  019D12  8b c0                    mov     eax, eax

Accelerate_:  ; 19D14
  019D14  53                       push    ebx
  019D15  89 d3                    mov     ebx, edx
  019D17  89 c2                    mov     edx, eax
  019D19  e8 82 d8 ff ff           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  019D1E  5b                       pop     ebx
  019D1F  c3                       retn

UpdatePosition_:  ; 19D20
  019D20  d9 02                    fld     dword ptr [edx]
  019D22  d8 00                    fadd    dword ptr [eax]
  019D24  d9 18                    fstp    dword ptr [eax]
  019D26  d9 42 04                 fld     dword ptr [edx+4]
  019D29  d8 40 04                 fadd    dword ptr [eax+4]
  019D2C  d9 58 04                 fstp    dword ptr [eax+4]
  019D2F  d9 42 08                 fld     dword ptr [edx+8]
  019D32  d8 40 08                 fadd    dword ptr [eax+8]
  019D35  d9 58 08                 fstp    dword ptr [eax+8]
  019D38  c3                       retn
  019D39  8d 40 00                 lea     eax, [eax+0]

RotateCameraAV_:  ; 19D3C
  019D3C  53                       push    ebx
  019D3D  51                       push    ecx
  019D3E  52                       push    edx
  019D3F  56                       push    esi
  019D40  57                       push    edi
  019D41  83 ec 28                 sub     esp, 28h
  019D44  8b 7c 24 44              mov     edi, [esp+3Ch+arg_4]
  019D48  8b 4c 24 48              mov     ecx, [esp+3Ch+arg_8]
  019D4C  89 c3                    mov     ebx, eax
  019D4E  f7 44 24 40 ff ff ff 7f  test    [esp+3Ch+arg_0], 7FFFFFFFh
  019D56  74 4e                    jz      short loc_19DA6
  019D58  d9 44 24 40              fld     [esp+3Ch+arg_0]
  019D5C  d9 c0                    fld     st
  019D5E  d9 ff                    fcos
  019D60  d9 c9                    fxch    st(1)
  019D62  d9 fe                    fsin
  019D64  8d 74 24 0c              lea     esi, [esp+3Ch+var_30]
  019D68  89 da                    mov     edx, ebx
  019D6A  d9 c9                    fxch    st(1)
  019D6C  d9 5c 24 20              fstp    [esp+3Ch+var_1C]
  019D70  d9 5c 24 24              fstp    [esp+3Ch+var_18]
  019D74  ff 74 24 24              push    [esp+3Ch+var_18]; float
  019D78  89 f8                    mov     eax, edi
  019D7A  ff 74 24 24              push    [esp+40h+var_1C]; float
  019D7E  e8 f1 d9 ff ff           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  019D83  ff 74 24 24              push    [esp+3Ch+var_18]; float
  019D87  8d 74 24 10              lea     esi, [esp+40h+var_30]
  019D8B  ff 74 24 24              push    [esp+40h+var_1C]; float
  019D8F  89 da                    mov     edx, ebx
  019D91  a5                       movsd
  019D92  a5                       movsd
  019D93  a5                       movsd
  019D94  89 c8                    mov     eax, ecx
  019D96  8d 74 24 08              lea     esi, [esp+44h+var_3C]
  019D9A  89 cf                    mov     edi, ecx
  019D9C  e8 d3 d9 ff ff           call    VECTOR3_RotateVAV_; D:\SOURCE\PREY\vector3.c
  019DA1  89 e6                    mov     esi, esp
  019DA3  a5                       movsd
  019DA4  a5                       movsd
  019DA5  a5                       movsd
  019DA6  83 c4 28                 add     esp, 28h
  019DA9  5f                       pop     edi
  019DAA  5e                       pop     esi
  019DAB  5a                       pop     edx
  019DAC  59                       pop     ecx
  019DAD  5b                       pop     ebx
  019DAE  c2 0c 00                 retn    0Ch
  019DB1  8d 40 00                 lea     eax, [eax+0]

UpdateVelocity_:  ; 19DB4
  019DB4  d9 43 04                 fld     dword ptr [ebx+4]
  019DB7  d8 4a 18                 fmul    dword ptr [edx+18h]
  019DBA  d9 03                    fld     dword ptr [ebx]
  019DBC  d8 4a 0c                 fmul    dword ptr [edx+0Ch]
  019DBF  de c1                    faddp   st(1), st
  019DC1  d9 43 08                 fld     dword ptr [ebx+8]
  019DC4  d8 4a 24                 fmul    dword ptr [edx+24h]
  019DC7  de c1                    faddp   st(1), st
  019DC9  d8 00                    fadd    dword ptr [eax]
  019DCB  d9 18                    fstp    dword ptr [eax]
  019DCD  d9 43 04                 fld     dword ptr [ebx+4]
  019DD0  d8 4a 1c                 fmul    dword ptr [edx+1Ch]
  019DD3  d9 03                    fld     dword ptr [ebx]
  019DD5  d8 4a 10                 fmul    dword ptr [edx+10h]
  019DD8  de c1                    faddp   st(1), st
  019DDA  d9 43 08                 fld     dword ptr [ebx+8]
  019DDD  d8 4a 28                 fmul    dword ptr [edx+28h]
  019DE0  de c1                    faddp   st(1), st
  019DE2  d8 40 04                 fadd    dword ptr [eax+4]
  019DE5  d9 58 04                 fstp    dword ptr [eax+4]
  019DE8  d9 43 04                 fld     dword ptr [ebx+4]
  019DEB  d8 4a 20                 fmul    dword ptr [edx+20h]
  019DEE  d9 03                    fld     dword ptr [ebx]
  019DF0  d8 4a 14                 fmul    dword ptr [edx+14h]
  019DF3  de c1                    faddp   st(1), st
  019DF5  d9 43 08                 fld     dword ptr [ebx+8]
  019DF8  d8 4a 2c                 fmul    dword ptr [edx+2Ch]
  019DFB  de c1                    faddp   st(1), st
  019DFD  d8 40 08                 fadd    dword ptr [eax+8]
  019E00  d9 58 08                 fstp    dword ptr [eax+8]
  019E03  c3                       retn

UpdateCamera_:  ; 19E04
  019E04  51                       push    ecx
  019E05  56                       push    esi
  019E06  57                       push    edi
  019E07  55                       push    ebp
  019E08  89 e5                    mov     ebp, esp
  019E0A  83 ec 54                 sub     esp, 54h
  019E0D  83 e4 f8                 and     esp, 0FFFFFFF8h
  019E10  89 c1                    mov     ecx, eax
  019E12  89 54 24 50              mov     [esp+54h+var_4], edx
  019E16  89 e7                    mov     edi, esp
  019E18  8d 71 0c                 lea     esi, [ecx+0Ch]
  019E1B  a5                       movsd
  019E1C  a5                       movsd
  019E1D  a5                       movsd
  019E1E  8d 7c 24 0c              lea     edi, [esp+54h+var_48]
  019E22  8d 71 18                 lea     esi, [ecx+18h]
  019E25  a5                       movsd
  019E26  a5                       movsd
  019E27  a5                       movsd
  019E28  8d 7c 24 24              lea     edi, [esp+54h+var_30]
  019E2C  8d 71 24                 lea     esi, [ecx+24h]
  019E2F  89 c2                    mov     edx, eax
  019E31  a5                       movsd
  019E32  a5                       movsd
  019E33  a5                       movsd
  019E34  e8 7b ff ff ff           call    UpdateVelocity_; D:\SOURCE\PREY\actor.c
  019E39  8d 44 24 24              lea     eax, [esp+54h+var_30]
  019E3D  50                       push    eax
  019E3E  8d 44 24 10              lea     eax, [esp+58h+var_48]
  019E42  50                       push    eax
  019E43  8b 44 24 58              mov     eax, [esp+5Ch+var_4]
  019E47  ff 30                    push    dword ptr [eax]
  019E49  8d 44 24 0c              lea     eax, [esp+60h+var_54]
  019E4D  e8 ea fe ff ff           call    RotateCameraAV_; D:\SOURCE\PREY\actor.c
  019E52  8d 44 24 24              lea     eax, [esp+54h+var_30]
  019E56  50                       push    eax
  019E57  8d 44 24 04              lea     eax, [esp+58h+var_54]
  019E5B  50                       push    eax
  019E5C  8b 44 24 58              mov     eax, [esp+5Ch+var_4]
  019E60  ff 70 04                 push    dword ptr [eax+4]
  019E63  8d 44 24 18              lea     eax, [esp+60h+var_48]
  019E67  e8 d0 fe ff ff           call    RotateCameraAV_; D:\SOURCE\PREY\actor.c
  019E6C  8d 44 24 0c              lea     eax, [esp+54h+var_48]
  019E70  50                       push    eax
  019E71  8d 44 24 04              lea     eax, [esp+58h+var_54]
  019E75  50                       push    eax
  019E76  8b 44 24 58              mov     eax, [esp+5Ch+var_4]
  019E7A  ff 70 08                 push    dword ptr [eax+8]
  019E7D  8d 44 24 30              lea     eax, [esp+60h+var_30]
  019E81  8d 5c 24 18              lea     ebx, [esp+60h+var_48]
  019E85  e8 b2 fe ff ff           call    RotateCameraAV_; D:\SOURCE\PREY\actor.c
  019E8A  89 e0                    mov     eax, esp
  019E8C  89 e2                    mov     edx, esp
  019E8E  e8 8d d7 ff ff           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  019E93  8d 44 24 18              lea     eax, [esp+54h+var_3C]
  019E97  e8 e8 d7 ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  019E9C  8d 44 24 18              lea     eax, [esp+54h+var_3C]
  019EA0  89 e3                    mov     ebx, esp
  019EA2  8d 54 24 18              lea     edx, [esp+54h+var_3C]
  019EA6  e8 75 d7 ff ff           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  019EAB  8d 44 24 0c              lea     eax, [esp+54h+var_48]
  019EAF  e8 d0 d7 ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  019EB4  8d 44 24 0c              lea     eax, [esp+54h+var_48]
  019EB8  8d 5c 24 0c              lea     ebx, [esp+54h+var_48]
  019EBC  89 e2                    mov     edx, esp
  019EBE  e8 5d d7 ff ff           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  019EC3  8d 44 24 24              lea     eax, [esp+54h+var_30]
  019EC7  e8 b8 d7 ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  019ECC  8d 44 24 24              lea     eax, [esp+54h+var_30]
  019ED0  89 e6                    mov     esi, esp
  019ED2  e8 49 d7 ff ff           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  019ED7  8d 79 0c                 lea     edi, [ecx+0Ch]
  019EDA  a5                       movsd
  019EDB  a5                       movsd
  019EDC  a5                       movsd
  019EDD  8d 74 24 0c              lea     esi, [esp+54h+var_48]
  019EE1  8d 79 18                 lea     edi, [ecx+18h]
  019EE4  a5                       movsd
  019EE5  a5                       movsd
  019EE6  a5                       movsd
  019EE7  8d 74 24 24              lea     esi, [esp+54h+var_30]
  019EEB  8d 79 24                 lea     edi, [ecx+24h]
  019EEE  a5                       movsd
  019EEF  a5                       movsd
  019EF0  a5                       movsd
  019EF1  d9 44 24 2c              fld     [esp+54h+var_28]
  019EF5  d9 44 24 24              fld     [esp+54h+var_30]
  019EF9  d9 e0                    fchs
  019EFB  e8 97 30 00 00           call    IF@DATAN2; atan387
  019F00  d9 91 8c 00 00 00        fst     dword ptr [ecx+8Ch]
  019F06  d9 c0                    fld     st
  019F08  d9 ff                    fcos
  019F0A  d9 c9                    fxch    st(1)
  019F0C  d9 fe                    fsin
  019F0E  d9 c1                    fld     st(1)
  019F10  d8 4c 24 2c              fmul    [esp+54h+var_28]
  019F14  d9 c1                    fld     st(1)
  019F16  d9 e0                    fchs
  019F18  d8 4c 24 24              fmul    [esp+54h+var_30]
  019F1C  de c1                    faddp   st(1), st
  019F1E  d9 44 24 28              fld     [esp+54h+var_2C]
  019F22  d9 e0                    fchs
  019F24  e8 6e 30 00 00           call    IF@DATAN2; atan387
  019F29  d9 91 90 00 00 00        fst     dword ptr [ecx+90h]
  019F2F  d9 c0                    fld     st
  019F31  d9 ff                    fcos
  019F33  d9 c9                    fxch    st(1)
  019F35  d9 fe                    fsin
  019F37  d9 c0                    fld     st
  019F39  d9 e0                    fchs
  019F3B  d8 cb                    fmul    st, st(3)
  019F3D  d8 0c 24                 fmul    [esp+54h+var_54]
  019F40  d9 ca                    fxch    st(2)
  019F42  d8 4c 24 04              fmul    [esp+54h+var_50]
  019F46  de c2                    faddp   st(2), st
  019F48  d9 ca                    fxch    st(2)
  019F4A  d8 4c 24 08              fmul    [esp+54h+var_4C]
  019F4E  d9 ca                    fxch    st(2)
  019F50  d8 cb                    fmul    st, st(3)
  019F52  d9 cb                    fxch    st(3)
  019F54  d8 0c 24                 fmul    [esp+54h+var_54]
  019F57  d9 cb                    fxch    st(3)
  019F59  d8 4c 24 08              fmul    [esp+54h+var_4C]
  019F5D  d9 cb                    fxch    st(3)
  019F5F  de c2                    faddp   st(2), st
  019F61  de c2                    faddp   st(2), st
  019F63  d9 c9                    fxch    st(1)
  019F65  e8 2d 30 00 00           call    IF@DATAN2; atan387
  019F6A  d9 05 70 26 04 00        fld     flt_42670
  019F70  d9 41 10                 fld     dword ptr [ecx+10h]
  019F73  d8 c9                    fmul    st, st(1)
  019F75  d9 41 1c                 fld     dword ptr [ecx+1Ch]
  019F78  d8 ca                    fmul    st, st(2)
  019F7A  d9 41 28                 fld     dword ptr [ecx+28h]
  019F7D  de cb                    fmulp   st(3), st
  019F7F  d9 41 0c                 fld     dword ptr [ecx+0Ch]
  019F82  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  019F88  d9 41 18                 fld     dword ptr [ecx+18h]
  019F8B  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  019F91  d9 41 24                 fld     dword ptr [ecx+24h]
  019F94  d9 ca                    fxch    st(2)
  019F96  de c4                    faddp   st(4), st
  019F98  d9 c9                    fxch    st(1)
  019F9A  d8 0d 6c 26 04 00        fmul    __ZEROVEC; D:\SOURCE\PREY\vector3.c
  019FA0  d9 41 14                 fld     dword ptr [ecx+14h]
  019FA3  d8 0d 74 26 04 00        fmul    flt_42674
  019FA9  d9 ca                    fxch    st(2)
  019FAB  de c3                    faddp   st(3), st
  019FAD  de c4                    faddp   st(4), st
  019FAF  d9 41 20                 fld     dword ptr [ecx+20h]
  019FB2  d8 0d 74 26 04 00        fmul    flt_42674
  019FB8  d9 41 2c                 fld     dword ptr [ecx+2Ch]
  019FBB  d8 0d 74 26 04 00        fmul    flt_42674
  019FC1  d9 ca                    fxch    st(2)
  019FC3  de c4                    faddp   st(4), st
  019FC5  de c2                    faddp   st(2), st
  019FC7  de c3                    faddp   st(3), st
  019FC9  d9 c9                    fxch    st(1)
  019FCB  d9 59 54                 fstp    dword ptr [ecx+54h]
  019FCE  d9 59 58                 fstp    dword ptr [ecx+58h]
  019FD1  d9 59 5c                 fstp    dword ptr [ecx+5Ch]
  019FD4  d9 99 94 00 00 00        fstp    dword ptr [ecx+94h]
  019FDA  8b 04 24                 mov     eax, [esp+54h+var_54]
  019FDD  89 41 30                 mov     [ecx+30h], eax
  019FE0  8b 44 24 0c              mov     eax, [esp+54h+var_48]
  019FE4  89 41 34                 mov     [ecx+34h], eax
  019FE7  8b 44 24 24              mov     eax, [esp+54h+var_30]
  019FEB  89 41 38                 mov     [ecx+38h], eax
  019FEE  8b 44 24 04              mov     eax, [esp+54h+var_50]
  019FF2  89 41 3c                 mov     [ecx+3Ch], eax
  019FF5  8b 44 24 10              mov     eax, [esp+54h+var_44]
  019FF9  89 41 40                 mov     [ecx+40h], eax
  019FFC  8b 44 24 28              mov     eax, [esp+54h+var_2C]
  01A000  89 41 44                 mov     [ecx+44h], eax
  01A003  8b 44 24 08              mov     eax, [esp+54h+var_4C]
  01A007  89 41 48                 mov     [ecx+48h], eax
  01A00A  8b 44 24 14              mov     eax, [esp+54h+var_40]
  01A00E  89 41 4c                 mov     [ecx+4Ch], eax
  01A011  8b 44 24 2c              mov     eax, [esp+54h+var_28]
  01A015  89 41 50                 mov     [ecx+50h], eax
  01A018  89 ec                    mov     esp, ebp
  01A01A  5d                       pop     ebp
  01A01B  5f                       pop     edi
  01A01C  5e                       pop     esi
  01A01D  59                       pop     ecx
  01A01E  c3                       retn
  01A01F  90                       nop

SphereInBlock_:  ; 1A020
  01A020  53                       push    ebx
  01A021  51                       push    ecx
  01A022  56                       push    esi
  01A023  57                       push    edi
  01A024  55                       push    ebp
  01A025  83 ec 04                 sub     esp, 4
  01A028  89 c3                    mov     ebx, eax
  01A02A  89 d1                    mov     ecx, edx
  01A02C  31 f6                    xor     esi, esi
  01A02E  d9 43 1c                 fld     dword ptr [ebx+1Ch]
  01A031  d8 49 04                 fmul    dword ptr [ecx+4]
  01A034  d9 43 18                 fld     dword ptr [ebx+18h]
  01A037  d8 09                    fmul    dword ptr [ecx]
  01A039  de c1                    faddp   st(1), st
  01A03B  d9 43 20                 fld     dword ptr [ebx+20h]
  01A03E  d8 49 08                 fmul    dword ptr [ecx+8]
  01A041  de c1                    faddp   st(1), st
  01A043  d9 44 24 1c              fld     [esp+18h+arg_0]
  01A047  d9 c9                    fxch    st(1)
  01A049  d8 43 24                 fadd    dword ptr [ebx+24h]
  01A04C  d9 c9                    fxch    st(1)
  01A04E  d9 e0                    fchs
  01A050  d9 c9                    fxch    st(1)
  01A052  d9 1c 24                 fstp    [esp+18h+var_18]
  01A055  d8 1c 24                 fcomp   [esp+18h+var_18]
  01A058  df e0                    fnstsw  ax
  01A05A  9e                       sahf
  01A05B  76 0b                    jbe     short loc_1A068
  01A05D  8b 43 40                 mov     eax, [ebx+40h]
  01A060  39 c6                    cmp     esi, eax
  01A062  74 43                    jz      short loc_1A0A7
  01A064  89 c3                    mov     ebx, eax
  01A066  eb c6                    jmp     short loc_1A02E
  01A068  d9 04 24                 fld     [esp+18h+var_18]
  01A06B  d8 5c 24 1c              fcomp   [esp+18h+arg_0]
  01A06F  df e0                    fnstsw  ax
  01A071  9e                       sahf
  01A072  76 0f                    jbe     short loc_1A083
  01A074  8b 6b 3c                 mov     ebp, [ebx+3Ch]
  01A077  39 ee                    cmp     esi, ebp
  01A079  74 04                    jz      short loc_1A07F
  01A07B  89 eb                    mov     ebx, ebp
  01A07D  eb af                    jmp     short loc_1A02E
  01A07F  31 c0                    xor     eax, eax
  01A081  eb 29                    jmp     short loc_1A0AC
  01A083  8b 53 40                 mov     edx, [ebx+40h]
  01A086  39 d6                    cmp     esi, edx
  01A088  74 1d                    jz      short loc_1A0A7
  01A08A  89 d0                    mov     eax, edx
  01A08C  89 ca                    mov     edx, ecx
  01A08E  ff 74 24 1c              push    [esp+18h+arg_0]; float
  01A092  e8 89 ff ff ff           call    SphereInBlock_; D:\SOURCE\PREY\actor.c
  01A097  83 f8 01                 cmp     eax, 1
  01A09A  74 10                    jz      short loc_1A0AC
  01A09C  8b 7b 3c                 mov     edi, [ebx+3Ch]
  01A09F  39 fe                    cmp     esi, edi
  01A0A1  74 dc                    jz      short loc_1A07F
  01A0A3  89 fb                    mov     ebx, edi
  01A0A5  eb 87                    jmp     short loc_1A02E
  01A0A7  b8 01 00 00 00           mov     eax, 1
  01A0AC  83 c4 04                 add     esp, 4
  01A0AF  5d                       pop     ebp
  01A0B0  5f                       pop     edi
  01A0B1  5e                       pop     esi
  01A0B2  59                       pop     ecx
  01A0B3  5b                       pop     ebx
  01A0B4  c2 04 00                 retn    4
  01A0B7  90                       nop

WhichBlockSphereIsIn_:  ; 1A0B8
  01A0B8  53                       push    ebx
  01A0B9  51                       push    ecx
  01A0BA  56                       push    esi
  01A0BB  57                       push    edi
  01A0BC  55                       push    ebp
  01A0BD  83 ec 04                 sub     esp, 4
  01A0C0  89 c3                    mov     ebx, eax
  01A0C2  89 d1                    mov     ecx, edx
  01A0C4  31 f6                    xor     esi, esi
  01A0C6  d9 43 1c                 fld     dword ptr [ebx+1Ch]
  01A0C9  d8 49 04                 fmul    dword ptr [ecx+4]
  01A0CC  d9 43 18                 fld     dword ptr [ebx+18h]
  01A0CF  d8 09                    fmul    dword ptr [ecx]
  01A0D1  de c1                    faddp   st(1), st
  01A0D3  d9 43 20                 fld     dword ptr [ebx+20h]
  01A0D6  d8 49 08                 fmul    dword ptr [ecx+8]
  01A0D9  de c1                    faddp   st(1), st
  01A0DB  d9 44 24 1c              fld     [esp+18h+arg_0]
  01A0DF  d9 c9                    fxch    st(1)
  01A0E1  d8 43 24                 fadd    dword ptr [ebx+24h]
  01A0E4  d9 c9                    fxch    st(1)
  01A0E6  d9 e0                    fchs
  01A0E8  d9 c9                    fxch    st(1)
  01A0EA  d9 1c 24                 fstp    [esp+18h+var_18]
  01A0ED  d8 1c 24                 fcomp   [esp+18h+var_18]
  01A0F0  df e0                    fnstsw  ax
  01A0F2  9e                       sahf
  01A0F3  76 0b                    jbe     short loc_1A100
  01A0F5  8b 43 40                 mov     eax, [ebx+40h]
  01A0F8  39 c6                    cmp     esi, eax
  01A0FA  74 42                    jz      short loc_1A13E
  01A0FC  89 c3                    mov     ebx, eax
  01A0FE  eb c6                    jmp     short loc_1A0C6
  01A100  d9 04 24                 fld     [esp+18h+var_18]
  01A103  d8 5c 24 1c              fcomp   [esp+18h+arg_0]
  01A107  df e0                    fnstsw  ax
  01A109  9e                       sahf
  01A10A  76 0f                    jbe     short loc_1A11B
  01A10C  8b 6b 3c                 mov     ebp, [ebx+3Ch]
  01A10F  39 ee                    cmp     esi, ebp
  01A111  74 04                    jz      short loc_1A117
  01A113  89 eb                    mov     ebx, ebp
  01A115  eb af                    jmp     short loc_1A0C6
  01A117  31 c0                    xor     eax, eax
  01A119  eb 26                    jmp     short loc_1A141
  01A11B  8b 53 40                 mov     edx, [ebx+40h]
  01A11E  39 d6                    cmp     esi, edx
  01A120  74 1c                    jz      short loc_1A13E
  01A122  89 d0                    mov     eax, edx
  01A124  89 ca                    mov     edx, ecx
  01A126  ff 74 24 1c              push    [esp+18h+arg_0]; float
  01A12A  e8 89 ff ff ff           call    WhichBlockSphereIsIn_; D:\SOURCE\PREY\actor.c
  01A12F  85 c0                    test    eax, eax
  01A131  75 0e                    jnz     short loc_1A141
  01A133  8b 7b 3c                 mov     edi, [ebx+3Ch]
  01A136  39 fe                    cmp     esi, edi
  01A138  74 07                    jz      short loc_1A141
  01A13A  89 fb                    mov     ebx, edi
  01A13C  eb 88                    jmp     short loc_1A0C6
  01A13E  8b 43 0c                 mov     eax, [ebx+0Ch]
  01A141  83 c4 04                 add     esp, 4
  01A144  5d                       pop     ebp
  01A145  5f                       pop     edi
  01A146  5e                       pop     esi
  01A147  59                       pop     ecx
  01A148  5b                       pop     ebx
  01A149  c2 04 00                 retn    4

AddBlockingCandidate_:  ; 1A14C
  01A14C  52                       push    edx
  01A14D  89 c2                    mov     edx, eax
  01A14F  a1 b4 44 0d 00           mov     eax, __collisiondptr; D:\SOURCE\PREY\actor.c
  01A154  83 c0 04                 add     eax, 4
  01A157  89 50 fc                 mov     [eax-4], edx
  01A15A  a3 b4 44 0d 00           mov     __collisiondptr, eax; D:\SOURCE\PREY\actor.c
  01A15F  5a                       pop     edx
  01A160  c3                       retn
  01A161  8d 40 00                 lea     eax, [eax+0]

NewDist_:  ; 1A164
  01A164  d9 40 1c                 fld     dword ptr [eax+1Ch]
  01A167  d8 4a 04                 fmul    dword ptr [edx+4]
  01A16A  d9 40 18                 fld     dword ptr [eax+18h]
  01A16D  d8 0a                    fmul    dword ptr [edx]
  01A16F  de c1                    faddp   st(1), st
  01A171  d9 40 20                 fld     dword ptr [eax+20h]
  01A174  d8 4a 08                 fmul    dword ptr [edx+8]
  01A177  de c1                    faddp   st(1), st
  01A179  d8 40 24                 fadd    dword ptr [eax+24h]
  01A17C  c3                       retn
  01A17D  8d 40 00                 lea     eax, [eax+0]

CollectBlockingCandidates_:  ; 1A180
  01A180  53                       push    ebx
  01A181  51                       push    ecx
  01A182  56                       push    esi
  01A183  83 ec 04                 sub     esp, 4
  01A186  89 c3                    mov     ebx, eax
  01A188  89 d1                    mov     ecx, edx
  01A18A  85 c0                    test    eax, eax
  01A18C  0f 84 7d 00 00 00        jz      loc_1A20F
  01A192  d9 43 1c                 fld     dword ptr [ebx+1Ch]
  01A195  d8 49 04                 fmul    dword ptr [ecx+4]
  01A198  d9 43 18                 fld     dword ptr [ebx+18h]
  01A19B  d8 09                    fmul    dword ptr [ecx]
  01A19D  de c1                    faddp   st(1), st
  01A19F  d9 43 20                 fld     dword ptr [ebx+20h]
  01A1A2  d8 49 08                 fmul    dword ptr [ecx+8]
  01A1A5  de c1                    faddp   st(1), st
  01A1A7  d8 43 24                 fadd    dword ptr [ebx+24h]
  01A1AA  d9 53 2c                 fst     dword ptr [ebx+2Ch]
  01A1AD  d9 14 24                 fst     [esp+10h+var_10]
  01A1B0  d8 1d a0 44 0d 00        fcomp   __sphere_radius; D:\SOURCE\PREY\actor.c
  01A1B6  df e0                    fnstsw  ax
  01A1B8  9e                       sahf
  01A1B9  77 3d                    ja      short loc_1A1F8
  01A1BB  d9 05 a0 44 0d 00        fld     __sphere_radius; D:\SOURCE\PREY\actor.c
  01A1C1  d9 e0                    fchs
  01A1C3  d8 1c 24                 fcomp   [esp+10h+var_10]
  01A1C6  df e0                    fnstsw  ax
  01A1C8  9e                       sahf
  01A1C9  76 0b                    jbe     short loc_1A1D6
  01A1CB  8b 73 40                 mov     esi, [ebx+40h]
  01A1CE  85 f6                    test    esi, esi
  01A1D0  74 2d                    jz      short loc_1A1FF
  01A1D2  89 f3                    mov     ebx, esi
  01A1D4  eb 25                    jmp     short loc_1A1FB
  01A1D6  8b 53 40                 mov     edx, [ebx+40h]
  01A1D9  85 d2                    test    edx, edx
  01A1DB  75 12                    jnz     short loc_1A1EF
  01A1DD  a1 b4 44 0d 00           mov     eax, __collisiondptr; D:\SOURCE\PREY\actor.c
  01A1E2  83 c0 04                 add     eax, 4
  01A1E5  89 58 fc                 mov     [eax-4], ebx
  01A1E8  a3 b4 44 0d 00           mov     __collisiondptr, eax; D:\SOURCE\PREY\actor.c
  01A1ED  eb 09                    jmp     short loc_1A1F8
  01A1EF  89 d0                    mov     eax, edx
  01A1F1  89 ca                    mov     edx, ecx
  01A1F3  e8 88 ff ff ff           call    CollectBlockingCandidates_; D:\SOURCE\PREY\actor.c
  01A1F8  8b 5b 3c                 mov     ebx, [ebx+3Ch]
  01A1FB  85 db                    test    ebx, ebx
  01A1FD  eb 8d                    jmp     short loc_1A18C
  01A1FF  a1 b4 44 0d 00           mov     eax, __collisiondptr; D:\SOURCE\PREY\actor.c
  01A204  83 c0 04                 add     eax, 4
  01A207  89 58 fc                 mov     [eax-4], ebx
  01A20A  a3 b4 44 0d 00           mov     __collisiondptr, eax; D:\SOURCE\PREY\actor.c
  01A20F  83 c4 04                 add     esp, 4
  01A212  5e                       pop     esi
  01A213  59                       pop     ecx
  01A214  5b                       pop     ebx
  01A215  c3                       retn
  01A216  8b c0                    mov     eax, eax

ClosestWall_:  ; 1A218
  01A218  53                       push    ebx
  01A219  51                       push    ecx
  01A21A  56                       push    esi
  01A21B  57                       push    edi
  01A21C  55                       push    ebp
  01A21D  83 ec 08                 sub     esp, 8
  01A220  89 c6                    mov     esi, eax
  01A222  89 d7                    mov     edi, edx
  01A224  c7 02 ec 78 ad 60        mov     dword ptr [edx], 60AD78ECh
  01A22A  31 db                    xor     ebx, ebx
  01A22C  31 d2                    xor     edx, edx
  01A22E  8b 08                    mov     ecx, [eax]
  01A230  89 14 24                 mov     [esp+1Ch+var_1C], edx
  01A233  85 c9                    test    ecx, ecx
  01A235  7e 4b                    jle     short loc_1A282
  01A237  8b 4e 04                 mov     ecx, [esi+4]
  01A23A  0f bf 0c 11              movsx   ecx, word ptr [ecx+edx]
  01A23E  6b c9 44                 imul    ecx, 44h ; 'D'
  01A241  a1 04 3d 0d 00           mov     eax, __BSPTNode; D:\SOURCE\PREY\preymain.c
  01A246  01 c1                    add     ecx, eax
  01A248  d9 05 a0 44 0d 00        fld     __sphere_radius; D:\SOURCE\PREY\actor.c
  01A24E  8b 41 28                 mov     eax, [ecx+28h]
  01A251  d8 05 e8 08 04 00        fadd    flt_408E8
  01A257  89 44 24 04              mov     [esp+1Ch+var_18], eax
  01A25B  d8 5c 24 04              fcomp   [esp+1Ch+var_18]
  01A25F  df e0                    fnstsw  ax
  01A261  9e                       sahf
  01A262  73 14                    jnb     short loc_1A278
  01A264  d9 44 24 04              fld     [esp+1Ch+var_18]
  01A268  d8 1f                    fcomp   dword ptr [edi]
  01A26A  df e0                    fnstsw  ax
  01A26C  9e                       sahf
  01A26D  73 09                    jnb     short loc_1A278
  01A26F  8b 44 24 04              mov     eax, [esp+1Ch+var_18]
  01A273  89 0c 24                 mov     [esp+1Ch+var_1C], ecx
  01A276  89 07                    mov     [edi], eax
  01A278  43                       inc     ebx
  01A279  8b 2e                    mov     ebp, [esi]
  01A27B  83 c2 02                 add     edx, 2
  01A27E  39 eb                    cmp     ebx, ebp
  01A280  7c b5                    jl      short loc_1A237
  01A282  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  01A285  83 c4 08                 add     esp, 8
  01A288  5d                       pop     ebp
  01A289  5f                       pop     edi
  01A28A  5e                       pop     esi
  01A28B  59                       pop     ecx
  01A28C  5b                       pop     ebx
  01A28D  c3                       retn
  01A28E  8b c0                    mov     eax, eax

InsertBlockWalls_:  ; 1A290
  01A290  53                       push    ebx
  01A291  51                       push    ecx
  01A292  52                       push    edx
  01A293  56                       push    esi
  01A294  57                       push    edi
  01A295  83 ec 08                 sub     esp, 8
  01A298  8b 0d ac 44 0d 00        mov     ecx, _BlockerList; D:\SOURCE\PREY\actor.c
  01A29E  89 04 24                 mov     [esp+1Ch+var_1C], eax
  01A2A1  8b 10                    mov     edx, [eax]
  01A2A3  31 ff                    xor     edi, edi
  01A2A5  85 d2                    test    edx, edx
  01A2A7  0f 8e 7e 00 00 00        jle     loc_1A32B
  01A2AD  31 f6                    xor     esi, esi
  01A2AF  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  01A2B2  8b 40 04                 mov     eax, [eax+4]
  01A2B5  0f bf 04 06              movsx   eax, word ptr [esi+eax]
  01A2B9  6b c0 44                 imul    eax, 44h ; 'D'
  01A2BC  8b 15 04 3d 0d 00        mov     edx, __BSPTNode; D:\SOURCE\PREY\preymain.c
  01A2C2  01 c2                    add     edx, eax
  01A2C4  d9 05 a0 44 0d 00        fld     __sphere_radius; D:\SOURCE\PREY\actor.c
  01A2CA  8b 42 28                 mov     eax, [edx+28h]
  01A2CD  d8 05 ec 08 04 00        fadd    flt_408EC
  01A2D3  89 44 24 04              mov     [esp+1Ch+var_18], eax
  01A2D7  d8 5c 24 04              fcomp   [esp+1Ch+var_18]
  01A2DB  df e0                    fnstsw  ax
  01A2DD  9e                       sahf
  01A2DE  73 3e                    jnb     short loc_1A31E
  01A2E0  a1 b8 44 0d 00           mov     eax, _newblocker; D:\SOURCE\PREY\actor.c
  01A2E5  8b 5c 24 04              mov     ebx, [esp+1Ch+var_18]
  01A2E9  89 18                    mov     [eax], ebx
  01A2EB  89 50 04                 mov     [eax+4], edx
  01A2EE  89 c3                    mov     ebx, eax
  01A2F0  83 c0 10                 add     eax, 10h
  01A2F3  8b 51 08                 mov     edx, [ecx+8]
  01A2F6  a3 b8 44 0d 00           mov     _newblocker, eax; D:\SOURCE\PREY\actor.c
  01A2FB  39 ca                    cmp     edx, ecx
  01A2FD  74 10                    jz      short loc_1A30F
  01A2FF  d9 03                    fld     dword ptr [ebx]
  01A301  d8 1a                    fcomp   dword ptr [edx]
  01A303  df e0                    fnstsw  ax
  01A305  9e                       sahf
  01A306  76 07                    jbe     short loc_1A30F
  01A308  8b 52 08                 mov     edx, [edx+8]
  01A30B  39 ca                    cmp     edx, ecx
  01A30D  75 f0                    jnz     short loc_1A2FF
  01A30F  89 53 08                 mov     [ebx+8], edx
  01A312  8b 42 0c                 mov     eax, [edx+0Ch]
  01A315  89 43 0c                 mov     [ebx+0Ch], eax
  01A318  89 58 08                 mov     [eax+8], ebx
  01A31B  89 5a 0c                 mov     [edx+0Ch], ebx
  01A31E  8b 04 24                 mov     eax, [esp+1Ch+var_1C]
  01A321  47                       inc     edi
  01A322  8b 18                    mov     ebx, [eax]
  01A324  83 c6 02                 add     esi, 2
  01A327  39 df                    cmp     edi, ebx
  01A329  7c 84                    jl      short loc_1A2AF
  01A32B  89 0d ac 44 0d 00        mov     _BlockerList, ecx; D:\SOURCE\PREY\actor.c
  01A331  83 c4 08                 add     esp, 8
  01A334  5f                       pop     edi
  01A335  5e                       pop     esi
  01A336  5a                       pop     edx
  01A337  59                       pop     ecx
  01A338  5b                       pop     ebx
  01A339  c3                       retn
  01A33A  8b c0                    mov     eax, eax

ProcessBlockingCandidates_:  ; 1A33C
  01A33C  51                       push    ecx
  01A33D  56                       push    esi
  01A33E  57                       push    edi
  01A33F  55                       push    ebp
  01A340  83 ec 38                 sub     esp, 38h
  01A343  89 44 24 34              mov     [esp+48h+var_14], eax
  01A347  89 54 24 30              mov     [esp+48h+var_18], edx
  01A34B  89 dd                    mov     ebp, ebx
  01A34D  8b 15 b4 44 0d 00        mov     edx, __collisiondptr; D:\SOURCE\PREY\actor.c
  01A353  81 fa 80 44 0d 00        cmp     edx, offset _CollisionNode; D:\SOURCE\PREY\actor.c
  01A359  0f 94 c0                 setz    al
  01A35C  25 ff 00 00 00           and     eax, 0FFh
  01A361  0f 85 0b 01 00 00        jnz     loc_1A472
  01A367  b9 80 44 0d 00           mov     ecx, offset _CollisionNode; D:\SOURCE\PREY\actor.c
  01A36C  39 ca                    cmp     edx, ecx
  01A36E  76 15                    jbe     short loc_1A385
  01A370  8b 01                    mov     eax, [ecx]
  01A372  8b 40 0c                 mov     eax, [eax+0Ch]
  01A375  83 c1 04                 add     ecx, 4
  01A378  e8 13 ff ff ff           call    InsertBlockWalls_; D:\SOURCE\PREY\actor.c
  01A37D  3b 0d b4 44 0d 00        cmp     ecx, __collisiondptr; D:\SOURCE\PREY\actor.c
  01A383  72 eb                    jb      short loc_1A370
  01A385  8d 7c 24 0c              lea     edi, [esp+48h+var_3C]
  01A389  89 ee                    mov     esi, ebp
  01A38B  a1 ac 44 0d 00           mov     eax, _BlockerList; D:\SOURCE\PREY\actor.c
  01A390  a5                       movsd
  01A391  a5                       movsd
  01A392  a5                       movsd
  01A393  8b 48 08                 mov     ecx, [eax+8]
  01A396  39 c1                    cmp     ecx, eax
  01A398  0f 84 bf 00 00 00        jz      loc_1A45D
  01A39E  8b 51 04                 mov     edx, [ecx+4]
  01A3A1  8b 42 18                 mov     eax, [edx+18h]
  01A3A4  89 44 24 24              mov     [esp+48h+var_24], eax
  01A3A8  8b 42 1c                 mov     eax, [edx+1Ch]
  01A3AB  89 44 24 28              mov     [esp+48h+var_20], eax
  01A3AF  d9 44 24 28              fld     [esp+48h+var_20]
  01A3B3  d8 4c 24 10              fmul    [esp+48h+var_38]
  01A3B7  d9 44 24 24              fld     [esp+48h+var_24]
  01A3BB  d8 4c 24 0c              fmul    [esp+48h+var_3C]
  01A3BF  8b 42 20                 mov     eax, [edx+20h]
  01A3C2  de c1                    faddp   st(1), st
  01A3C4  89 44 24 2c              mov     [esp+48h+var_1C], eax
  01A3C8  d9 44 24 2c              fld     [esp+48h+var_1C]
  01A3CC  d8 4c 24 14              fmul    [esp+48h+var_34]
  01A3D0  8d 54 24 24              lea     edx, [esp+48h+var_24]
  01A3D4  83 ec 04                 sub     esp, 4
  01A3D7  de c1                    faddp   st(1), st
  01A3D9  8d 44 24 1c              lea     eax, [esp+4Ch+var_30]
  01A3DD  d9 1c 24                 fstp    [esp+4Ch+var_4C]; float
  01A3E0  8d 5c 24 1c              lea     ebx, [esp+4Ch+var_30]
  01A3E4  e8 ef d1 ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01A3E9  8d 54 24 0c              lea     edx, [esp+48h+var_3C]
  01A3ED  8d 44 24 0c              lea     eax, [esp+48h+var_3C]
  01A3F1  e8 c6 d1 ff ff           call    VECTOR3_VectorSub_; D:\SOURCE\PREY\vector3.c
  01A3F6  8d 5c 24 0c              lea     ebx, [esp+48h+var_3C]
  01A3FA  8b 54 24 30              mov     edx, [esp+48h+var_18]
  01A3FE  89 e0                    mov     eax, esp
  01A400  e8 9b d1 ff ff           call    VECTOR3_VectorAdd_; D:\SOURCE\PREY\vector3.c
  01A405  89 e2                    mov     edx, esp
  01A407  8b 44 24 34              mov     eax, [esp+48h+var_14]
  01A40B  ff 35 a0 44 0d 00        push    __sphere_radius; float
  01A411  e8 a2 fc ff ff           call    WhichBlockSphereIsIn_; D:\SOURCE\PREY\actor.c
  01A416  85 c0                    test    eax, eax
  01A418  75 29                    jnz     short loc_1A443
  01A41A  8d 54 24 0c              lea     edx, [esp+48h+var_3C]
  01A41E  8d 44 24 0c              lea     eax, [esp+48h+var_3C]
  01A422  68 33 33 33 3f           push    3F333333h; float
  01A427  e8 ac d1 ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01A42C  8b 44 24 0c              mov     eax, [esp+48h+var_3C]
  01A430  89 45 00                 mov     [ebp+0], eax
  01A433  8b 44 24 10              mov     eax, [esp+48h+var_38]
  01A437  89 45 04                 mov     [ebp+4], eax
  01A43A  8b 44 24 14              mov     eax, [esp+48h+var_34]
  01A43E  89 45 08                 mov     [ebp+8], eax
  01A441  eb 2f                    jmp     short loc_1A472
  01A443  8d 7c 24 0c              lea     edi, [esp+48h+var_3C]
  01A447  89 ee                    mov     esi, ebp
  01A449  a5                       movsd
  01A44A  a5                       movsd
  01A44B  a5                       movsd
  01A44C  8b 3d ac 44 0d 00        mov     edi, _BlockerList; D:\SOURCE\PREY\actor.c
  01A452  8b 49 08                 mov     ecx, [ecx+8]
  01A455  39 f9                    cmp     ecx, edi
  01A457  0f 85 41 ff ff ff        jnz     loc_1A39E
  01A45D  c7 45 04 00 00 00 00     mov     dword ptr [ebp+4], 0
  01A464  c7 45 08 00 00 00 00     mov     dword ptr [ebp+8], 0
  01A46B  c7 45 00 00 00 00 00     mov     dword ptr [ebp+0], 0
  01A472  83 c4 38                 add     esp, 38h
  01A475  5d                       pop     ebp
  01A476  5f                       pop     edi
  01A477  5e                       pop     esi
  01A478  59                       pop     ecx
  01A479  c3                       retn
  01A47A  8b c0                    mov     eax, eax

AdjustVelocity_:  ; 1A47C
  01A47C  51                       push    ecx
  01A47D  83 ec 0c                 sub     esp, 0Ch
  01A480  89 d9                    mov     ecx, ebx
  01A482  d9 40 04                 fld     dword ptr [eax+4]
  01A485  d8 4b 04                 fmul    dword ptr [ebx+4]
  01A488  d9 00                    fld     dword ptr [eax]
  01A48A  d8 0b                    fmul    dword ptr [ebx]
  01A48C  de c1                    faddp   st(1), st
  01A48E  d9 40 08                 fld     dword ptr [eax+8]
  01A491  d8 4b 08                 fmul    dword ptr [ebx+8]
  01A494  83 ec 04                 sub     esp, 4
  01A497  89 c2                    mov     edx, eax
  01A499  de c1                    faddp   st(1), st
  01A49B  8d 44 24 04              lea     eax, [esp+14h+var_10]
  01A49F  d9 1c 24                 fstp    [esp+14h+var_14]; float
  01A4A2  8d 5c 24 04              lea     ebx, [esp+14h+var_10]
  01A4A6  e8 2d d1 ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01A4AB  89 ca                    mov     edx, ecx
  01A4AD  89 c8                    mov     eax, ecx
  01A4AF  e8 08 d1 ff ff           call    VECTOR3_VectorSub_; D:\SOURCE\PREY\vector3.c
  01A4B4  83 c4 0c                 add     esp, 0Ch
  01A4B7  59                       pop     ecx
  01A4B8  c3                       retn
  01A4B9  8d 40 00                 lea     eax, [eax+0]

HighlightPoly_:  ; 1A4BC
  01A4BC  53                       push    ebx
  01A4BD  51                       push    ecx
  01A4BE  52                       push    edx
  01A4BF  56                       push    esi
  01A4C0  57                       push    edi
  01A4C1  55                       push    ebp
  01A4C2  89 c5                    mov     ebp, eax
  01A4C4  8b 50 04                 mov     edx, [eax+4]
  01A4C7  31 ff                    xor     edi, edi
  01A4C9  85 d2                    test    edx, edx
  01A4CB  7e 39                    jle     short loc_1A506
  01A4CD  31 f6                    xor     esi, esi
  01A4CF  8b 45 08                 mov     eax, [ebp+8]
  01A4D2  8b 04 06                 mov     eax, [esi+eax]
  01A4D5  8b 48 18                 mov     ecx, [eax+18h]
  01A4D8  85 c9                    test    ecx, ecx
  01A4DA  74 1f                    jz      short loc_1A4FB
  01A4DC  bb 05 00 00 00           mov     ebx, 5
  01A4E1  8b 51 08                 mov     edx, [ecx+8]
  01A4E4  8b 41 04                 mov     eax, [ecx+4]
  01A4E7  b9 19 00 00 00           mov     ecx, 19h
  01A4EC  c1 fa 10                 sar     edx, 10h
  01A4EF  c1 f8 10                 sar     eax, 10h
  01A4F2  0f bf d2                 movsx   edx, dx
  01A4F5  98                       cwde
  01A4F6  e8 d1 7f ff ff           call    DrawBox_; D:\SOURCE\PREY\engine.c
  01A4FB  47                       inc     edi
  01A4FC  8b 5d 04                 mov     ebx, [ebp+4]
  01A4FF  83 c6 04                 add     esi, 4
  01A502  39 df                    cmp     edi, ebx
  01A504  7c c9                    jl      short loc_1A4CF
  01A506  5d                       pop     ebp
  01A507  5f                       pop     edi
  01A508  5e                       pop     esi
  01A509  5a                       pop     edx
  01A50A  59                       pop     ecx
  01A50B  5b                       pop     ebx
  01A50C  c3                       retn
  01A50D  8d 40 00                 lea     eax, [eax+0]

HighlightNode_:  ; 1A510
  01A510  53                       push    ebx
  01A511  51                       push    ecx
  01A512  52                       push    edx
  01A513  89 c1                    mov     ecx, eax
  01A515  31 d2                    xor     edx, edx
  01A517  31 db                    xor     ebx, ebx
  01A519  0f bf 01                 movsx   eax, word ptr [ecx]
  01A51C  39 c3                    cmp     ebx, eax
  01A51E  7c 04                    jl      short loc_1A524
  01A520  5a                       pop     edx
  01A521  59                       pop     ecx
  01A522  5b                       pop     ebx
  01A523  c3                       retn
  01A524  83 c2 04                 add     edx, 4
  01A527  8b 41 30                 mov     eax, [ecx+30h]
  01A52A  8b 44 02 fc              mov     eax, [edx+eax-4]
  01A52E  43                       inc     ebx
  01A52F  e8 88 ff ff ff           call    HighlightPoly_; D:\SOURCE\PREY\actor.c
  01A534  0f bf 01                 movsx   eax, word ptr [ecx]
  01A537  39 c3                    cmp     ebx, eax
  01A539  7c e9                    jl      short loc_1A524
  01A53B  5a                       pop     edx
  01A53C  59                       pop     ecx
  01A53D  5b                       pop     ebx
  01A53E  c3                       retn
  01A53F  90                       nop

HighlightBlock_:  ; 1A540
  01A540  53                       push    ebx
  01A541  51                       push    ecx
  01A542  52                       push    edx
  01A543  56                       push    esi
  01A544  57                       push    edi
  01A545  55                       push    ebp
  01A546  89 c5                    mov     ebp, eax
  01A548  8b 10                    mov     edx, [eax]
  01A54A  31 f6                    xor     esi, esi
  01A54C  85 d2                    test    edx, edx
  01A54E  7e 41                    jle     short loc_1A591
  01A550  31 ff                    xor     edi, edi
  01A552  8b 45 04                 mov     eax, [ebp+4]
  01A555  0f bf 04 07              movsx   eax, word ptr [edi+eax]
  01A559  83 f8 ff                 cmp     eax, 0FFFFFFFFh
  01A55C  74 28                    jz      short loc_1A586
  01A55E  6b c0 44                 imul    eax, 44h ; 'D'
  01A561  8b 0d 04 3d 0d 00        mov     ecx, __BSPTNode; D:\SOURCE\PREY\preymain.c
  01A567  31 d2                    xor     edx, edx
  01A569  31 db                    xor     ebx, ebx
  01A56B  01 c1                    add     ecx, eax
  01A56D  eb 10                    jmp     short loc_1A57F
  01A56F  83 c3 04                 add     ebx, 4
  01A572  8b 41 30                 mov     eax, [ecx+30h]
  01A575  8b 44 03 fc              mov     eax, [ebx+eax-4]
  01A579  42                       inc     edx
  01A57A  e8 3d ff ff ff           call    HighlightPoly_; D:\SOURCE\PREY\actor.c
  01A57F  0f bf 01                 movsx   eax, word ptr [ecx]
  01A582  39 c2                    cmp     edx, eax
  01A584  7c e9                    jl      short loc_1A56F
  01A586  46                       inc     esi
  01A587  8b 5d 00                 mov     ebx, [ebp+0]
  01A58A  83 c7 02                 add     edi, 2
  01A58D  39 de                    cmp     esi, ebx
  01A58F  7c c1                    jl      short loc_1A552
  01A591  5d                       pop     ebp
  01A592  5f                       pop     edi
  01A593  5e                       pop     esi
  01A594  5a                       pop     edx
  01A595  59                       pop     ecx
  01A596  5b                       pop     ebx
  01A597  c3                       retn

InitBlockerList_:  ; 1A598
  01A598  b8 10 00 00 00           mov     eax, 10h
  01A59D  e8 b2 19 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01A5A2  89 40 0c                 mov     [eax+0Ch], eax
  01A5A5  a3 ac 44 0d 00           mov     _BlockerList, eax; D:\SOURCE\PREY\actor.c
  01A5AA  89 40 08                 mov     [eax+8], eax
  01A5AD  c3                       retn
  01A5AE  8b c0                    mov     eax, eax

InitActorList_:  ; 1A5B0
  01A5B0  53                       push    ebx
  01A5B1  51                       push    ecx
  01A5B2  52                       push    edx
  01A5B3  56                       push    esi
  01A5B4  57                       push    edi
  01A5B5  55                       push    ebp
  01A5B6  83 ec 0c                 sub     esp, 0Ch
  01A5B9  b8 58 00 00 00           mov     eax, 58h ; 'X'
  01A5BE  ba 00 00 7a c6           mov     edx, 0C67A0000h
  01A5C3  bb 00 80 bb 44           mov     ebx, 44BB8000h
  01A5C8  be 80 df 8b c7           mov     esi, 0C78BDF80h
  01A5CD  bf 00 34 0f 46           mov     edi, 460F3400h
  01A5D2  e8 7d 19 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01A5D7  31 c9                    xor     ecx, ecx
  01A5D9  89 40 54                 mov     [eax+54h], eax
  01A5DC  a3 a4 44 0d 00           mov     _ActorList, eax; D:\SOURCE\PREY\actor.c
  01A5E1  89 40 50                 mov     [eax+50h], eax
  01A5E4  89 e0                    mov     eax, esp
  01A5E6  89 14 24                 mov     [esp+24h+var_24], edx
  01A5E9  89 5c 24 04              mov     [esp+24h+var_20], ebx
  01A5ED  89 4c 24 08              mov     [esp+24h+var_1C], ecx
  01A5F1  b9 60 26 04 00           mov     ecx, offset __KVEC; D:\SOURCE\PREY\vector3.c
  01A5F6  bb 54 26 04 00           mov     ebx, offset __JVEC; D:\SOURCE\PREY\vector3.c
  01A5FB  ba 48 26 04 00           mov     edx, offset __IVEC; D:\SOURCE\PREY\vector3.c
  01A600  bd 00 d8 6f c6           mov     ebp, 0C66FD800h
  01A605  e8 ba 00 00 00           call    InstantiateBlockActor_; D:\SOURCE\PREY\actor.c
  01A60A  b9 60 26 04 00           mov     ecx, offset __KVEC; D:\SOURCE\PREY\vector3.c
  01A60F  bb 54 26 04 00           mov     ebx, offset __JVEC; D:\SOURCE\PREY\vector3.c
  01A614  ba 48 26 04 00           mov     edx, offset __IVEC; D:\SOURCE\PREY\vector3.c
  01A619  89 e0                    mov     eax, esp
  01A61B  89 34 24                 mov     [esp+24h+var_24], esi
  01A61E  89 7c 24 04              mov     [esp+24h+var_20], edi
  01A622  89 6c 24 08              mov     [esp+24h+var_1C], ebp
  01A626  e8 99 00 00 00           call    InstantiateBlockActor_; D:\SOURCE\PREY\actor.c
  01A62B  b8 00 10 57 c5           mov     eax, 0C5571000h
  01A630  ba 00 7a 87 46           mov     edx, 46877A00h
  01A635  bb 00 45 14 c7           mov     ebx, 0C7144500h
  01A63A  b9 60 26 04 00           mov     ecx, offset __KVEC; D:\SOURCE\PREY\vector3.c
  01A63F  89 04 24                 mov     [esp+24h+var_24], eax
  01A642  89 54 24 04              mov     [esp+24h+var_20], edx
  01A646  89 5c 24 08              mov     [esp+24h+var_1C], ebx
  01A64A  bb 54 26 04 00           mov     ebx, offset __JVEC; D:\SOURCE\PREY\vector3.c
  01A64F  ba 48 26 04 00           mov     edx, offset __IVEC; D:\SOURCE\PREY\vector3.c
  01A654  89 e0                    mov     eax, esp
  01A656  e8 69 00 00 00           call    InstantiateBlockActor_; D:\SOURCE\PREY\actor.c
  01A65B  83 c4 0c                 add     esp, 0Ch
  01A65E  5d                       pop     ebp
  01A65F  5f                       pop     edi
  01A660  5e                       pop     esi
  01A661  5a                       pop     edx
  01A662  59                       pop     ecx
  01A663  5b                       pop     ebx
  01A664  c3                       retn
  01A665  8d 40 00                 lea     eax, [eax+0]

NewBlocker_:  ; 1A668
  01A668  52                       push    edx
  01A669  a1 b8 44 0d 00           mov     eax, _newblocker; D:\SOURCE\PREY\actor.c
  01A66E  8b 54 24 08              mov     edx, [esp+4+arg_0]
  01A672  89 10                    mov     [eax], edx
  01A674  8b 54 24 0c              mov     edx, [esp+4+arg_4]
  01A678  89 50 04                 mov     [eax+4], edx
  01A67B  8d 50 10                 lea     edx, [eax+10h]
  01A67E  89 15 b8 44 0d 00        mov     _newblocker, edx; D:\SOURCE\PREY\actor.c
  01A684  5a                       pop     edx
  01A685  c2 08 00                 retn    8

CollisionListEmpty_:  ; 1A688
  01A688  81 3d b4 44 0d 00 80 44 0d 00 cmp     __collisiondptr, offset _CollisionNode; D:\SOURCE\PREY\actor.c
  01A692  0f 94 c0                 setz    al
  01A695  25 ff 00 00 00           and     eax, 0FFh
  01A69A  c3                       retn
  01A69B  90                       nop

ResetCollisionList_:  ; 1A69C
  01A69C  53                       push    ebx
  01A69D  52                       push    edx
  01A69E  bb 80 40 0d 00           mov     ebx, offset _EmptyBlocker; D:\SOURCE\PREY\actor.c
  01A6A3  ba 80 44 0d 00           mov     edx, offset _CollisionNode; D:\SOURCE\PREY\actor.c
  01A6A8  a1 ac 44 0d 00           mov     eax, _BlockerList; D:\SOURCE\PREY\actor.c
  01A6AD  89 1d b8 44 0d 00        mov     _newblocker, ebx; D:\SOURCE\PREY\actor.c
  01A6B3  89 40 0c                 mov     [eax+0Ch], eax
  01A6B6  89 15 b4 44 0d 00        mov     __collisiondptr, edx; D:\SOURCE\PREY\actor.c
  01A6BC  89 40 08                 mov     [eax+8], eax
  01A6BF  5a                       pop     edx
  01A6C0  5b                       pop     ebx
  01A6C1  c3                       retn
  01A6C2  8b c0                    mov     eax, eax

InstantiateBlockActor_:  ; 1A6C4
  01A6C4  56                       push    esi
  01A6C5  57                       push    edi
  01A6C6  55                       push    ebp
  01A6C7  89 e5                    mov     ebp, esp
  01A6C9  83 ec 70                 sub     esp, 70h
  01A6CC  83 e4 f8                 and     esp, 0FFFFFFF8h
  01A6CF  89 c6                    mov     esi, eax
  01A6D1  b8 58 00 00 00           mov     eax, 58h ; 'X'
  01A6D6  e8 79 18 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01A6DB  89 44 24 5c              mov     [esp+70h+var_14], eax
  01A6DF  8b 7c 24 5c              mov     edi, [esp+70h+var_14]
  01A6E3  89 44 24 68              mov     [esp+70h+var_8], eax
  01A6E7  a1 a4 44 0d 00           mov     eax, _ActorList; D:\SOURCE\PREY\actor.c
  01A6EC  89 47 50                 mov     [edi+50h], eax
  01A6EF  89 44 24 44              mov     [esp+70h+var_2C], eax
  01A6F3  8b 40 54                 mov     eax, [eax+54h]
  01A6F6  89 47 54                 mov     [edi+54h], eax
  01A6F9  8b 44 24 44              mov     eax, [esp+70h+var_2C]
  01A6FD  8b 40 54                 mov     eax, [eax+54h]
  01A700  89 78 50                 mov     [eax+50h], edi
  01A703  8b 44 24 44              mov     eax, [esp+70h+var_2C]
  01A707  89 78 54                 mov     [eax+54h], edi
  01A70A  a5                       movsd
  01A70B  a5                       movsd
  01A70C  a5                       movsd
  01A70D  8b 7c 24 5c              mov     edi, [esp+70h+var_14]
  01A711  89 d6                    mov     esi, edx
  01A713  8d 7f 0c                 lea     edi, [edi+0Ch]
  01A716  a5                       movsd
  01A717  a5                       movsd
  01A718  a5                       movsd
  01A719  8b 7c 24 5c              mov     edi, [esp+70h+var_14]
  01A71D  89 de                    mov     esi, ebx
  01A71F  8d 7f 18                 lea     edi, [edi+18h]
  01A722  a5                       movsd
  01A723  a5                       movsd
  01A724  a5                       movsd
  01A725  8b 7c 24 5c              mov     edi, [esp+70h+var_14]
  01A729  89 ce                    mov     esi, ecx
  01A72B  8d 7f 24                 lea     edi, [edi+24h]
  01A72E  8b 44 24 5c              mov     eax, [esp+70h+var_14]
  01A732  a5                       movsd
  01A733  a5                       movsd
  01A734  a5                       movsd
  01A735  c7 40 34 70 00 00 00     mov     dword ptr [eax+34h], 70h ; 'p'
  01A73C  c7 40 30 54 00 00 00     mov     dword ptr [eax+30h], 54h ; 'T'
  01A743  8b 40 34                 mov     eax, [eax+34h]
  01A746  c1 e0 05                 shl     eax, 5
  01A749  8b 54 24 5c              mov     edx, [esp+70h+var_14]
  01A74D  e8 02 18 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01A752  89 42 38                 mov     [edx+38h], eax
  01A755  8b 52 30                 mov     edx, [edx+30h]
  01A758  8d 04 95 00 00 00 00     lea     eax, ds:0[edx*4]
  01A75F  29 d0                    sub     eax, edx
  01A761  c1 e0 02                 shl     eax, 2
  01A764  29 d0                    sub     eax, edx
  01A766  8b 54 24 5c              mov     edx, [esp+70h+var_14]
  01A76A  c1 e0 04                 shl     eax, 4
  01A76D  bb 00 00 7a c4           mov     ebx, 0C47A0000h
  01A772  e8 dd 17 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01A777  89 42 3c                 mov     [edx+3Ch], eax
  01A77A  31 c9                    xor     ecx, ecx
  01A77C  8b 42 38                 mov     eax, [edx+38h]
  01A77F  be 00 00 7a 44           mov     esi, 447A0000h
  01A784  89 44 24 3c              mov     [esp+70h+var_34], eax
  01A788  bf 00 00 fa 44           mov     edi, 44FA0000h
  01A78D  8b 42 3c                 mov     eax, [edx+3Ch]
  01A790  ba 00 00 fa c3           mov     edx, 0C3FA0000h
  01A795  89 44 24 40              mov     [esp+70h+var_30], eax
  01A799  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A79D  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A7A1  89 34 24                 mov     [esp+70h+var_70], esi
  01A7A4  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A7A8  b8 00 00 2f 44           mov     eax, 442F0000h
  01A7AD  89 e1                    mov     ecx, esp
  01A7AF  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A7B3  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A7B7  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A7BB  89 44 24 08              mov     [esp+70h+var_68], eax
  01A7BF  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A7C3  be 00 00 16 44           mov     esi, 44160000h
  01A7C8  e8 0b 05 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A7CD  ba 00 00 96 c3           mov     edx, 0C3960000h
  01A7D2  bb 00 00 96 44           mov     ebx, 44960000h
  01A7D7  b8 00 00 2f 44           mov     eax, 442F0000h
  01A7DC  89 34 24                 mov     [esp+70h+var_70], esi
  01A7DF  31 c9                    xor     ecx, ecx
  01A7E1  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A7E5  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A7E9  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A7ED  89 44 24 08              mov     [esp+70h+var_68], eax
  01A7F1  89 e1                    mov     ecx, esp
  01A7F3  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A7F7  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A7FB  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A7FF  89 74 24 04              mov     [esp+70h+var_6C], esi
  01A803  e8 d0 04 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A808  ba 00 80 89 c4           mov     edx, 0C4898000h
  01A80D  bb 00 00 c8 42           mov     ebx, 42C80000h
  01A812  be 00 00 c8 43           mov     esi, 43C80000h
  01A817  bf 00 00 7a 44           mov     edi, 447A0000h
  01A81C  b8 00 00 2f 44           mov     eax, 442F0000h
  01A821  31 c9                    xor     ecx, ecx
  01A823  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A827  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A82B  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A82F  89 34 24                 mov     [esp+70h+var_70], esi
  01A832  89 44 24 08              mov     [esp+70h+var_68], eax
  01A836  89 e1                    mov     ecx, esp
  01A838  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A83C  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A840  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A844  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A848  e8 8b 04 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A84D  ba 00 00 2f 44           mov     edx, 442F0000h
  01A852  bb 00 00 c8 42           mov     ebx, 42C80000h
  01A857  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A85B  89 34 24                 mov     [esp+70h+var_70], esi
  01A85E  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A862  31 c9                    xor     ecx, ecx
  01A864  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A868  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A86C  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A870  89 54 24 08              mov     [esp+70h+var_68], edx
  01A874  89 e1                    mov     ecx, esp
  01A876  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A87A  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A87E  bf 00 00 61 44           mov     edi, 44610000h
  01A883  e8 50 04 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A888  ba 00 80 89 c4           mov     edx, 0C4898000h
  01A88D  bb 00 00 7a c4           mov     ebx, 0C47A0000h
  01A892  b8 00 00 2f 44           mov     eax, 442F0000h
  01A897  89 34 24                 mov     [esp+70h+var_70], esi
  01A89A  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A89E  31 c9                    xor     ecx, ecx
  01A8A0  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A8A4  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A8A8  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A8AC  89 44 24 08              mov     [esp+70h+var_68], eax
  01A8B0  89 e1                    mov     ecx, esp
  01A8B2  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A8B6  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A8BA  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A8BE  bf 00 00 7a 44           mov     edi, 447A0000h
  01A8C3  e8 10 04 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A8C8  ba 00 00 2f 44           mov     edx, 442F0000h
  01A8CD  bb 00 00 7a c4           mov     ebx, 0C47A0000h
  01A8D2  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A8D6  89 34 24                 mov     [esp+70h+var_70], esi
  01A8D9  31 c9                    xor     ecx, ecx
  01A8DB  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A8DF  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A8E3  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A8E7  89 54 24 08              mov     [esp+70h+var_68], edx
  01A8EB  89 e1                    mov     ecx, esp
  01A8ED  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A8F1  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A8F5  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A8F9  e8 da 03 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A8FE  ba 00 80 89 c4           mov     edx, 0C4898000h
  01A903  bb 00 00 af c4           mov     ebx, 0C4AF0000h
  01A908  bf 00 00 96 43           mov     edi, 43960000h
  01A90D  b8 00 00 2f 44           mov     eax, 442F0000h
  01A912  89 34 24                 mov     [esp+70h+var_70], esi
  01A915  31 c9                    xor     ecx, ecx
  01A917  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A91B  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A91F  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A923  89 44 24 08              mov     [esp+70h+var_68], eax
  01A927  89 e1                    mov     ecx, esp
  01A929  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A92D  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A931  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A935  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A939  e8 9a 03 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A93E  ba 00 00 2f 44           mov     edx, 442F0000h
  01A943  bb 00 00 af c4           mov     ebx, 0C4AF0000h
  01A948  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A94C  89 34 24                 mov     [esp+70h+var_70], esi
  01A94F  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A953  31 c9                    xor     ecx, ecx
  01A955  be 00 00 fa 43           mov     esi, 43FA0000h
  01A95A  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A95E  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A962  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A966  89 54 24 08              mov     [esp+70h+var_68], edx
  01A96A  89 e1                    mov     ecx, esp
  01A96C  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A970  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A974  bf 00 00 af 44           mov     edi, 44AF0000h
  01A979  e8 5a 03 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A97E  ba 00 00 16 c4           mov     edx, 0C4160000h
  01A983  bb 00 40 1c c5           mov     ebx, 0C51C4000h
  01A988  b8 00 00 2f 44           mov     eax, 442F0000h
  01A98D  89 34 24                 mov     [esp+70h+var_70], esi
  01A990  31 c9                    xor     ecx, ecx
  01A992  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A996  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A99A  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A99E  89 44 24 08              mov     [esp+70h+var_68], eax
  01A9A2  89 e1                    mov     ecx, esp
  01A9A4  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A9A8  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A9AC  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A9B0  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A9B4  e8 1f 03 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A9B9  ba 00 00 c8 42           mov     edx, 42C80000h
  01A9BE  bb 00 40 1c c5           mov     ebx, 0C51C4000h
  01A9C3  b8 00 00 2f 44           mov     eax, 442F0000h
  01A9C8  89 34 24                 mov     [esp+70h+var_70], esi
  01A9CB  31 c9                    xor     ecx, ecx
  01A9CD  89 54 24 0c              mov     [esp+70h+var_64], edx
  01A9D1  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01A9D5  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01A9D9  89 44 24 08              mov     [esp+70h+var_68], eax
  01A9DD  89 e1                    mov     ecx, esp
  01A9DF  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01A9E3  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01A9E7  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01A9EB  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01A9EF  e8 e4 02 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01A9F4  ba 00 00 16 c4           mov     edx, 0C4160000h
  01A9F9  bb 00 80 6d c5           mov     ebx, 0C56D8000h
  01A9FE  bf 00 00 96 44           mov     edi, 44960000h
  01AA03  b8 00 00 2f 44           mov     eax, 442F0000h
  01AA08  89 34 24                 mov     [esp+70h+var_70], esi
  01AA0B  31 c9                    xor     ecx, ecx
  01AA0D  89 54 24 0c              mov     [esp+70h+var_64], edx
  01AA11  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01AA15  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01AA19  89 44 24 08              mov     [esp+70h+var_68], eax
  01AA1D  89 e1                    mov     ecx, esp
  01AA1F  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01AA23  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01AA27  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01AA2B  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01AA2F  e8 a4 02 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01AA34  ba 00 00 c8 42           mov     edx, 42C80000h
  01AA39  bb 00 80 6d c5           mov     ebx, 0C56D8000h
  01AA3E  b8 00 00 2f 44           mov     eax, 442F0000h
  01AA43  89 34 24                 mov     [esp+70h+var_70], esi
  01AA46  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01AA4A  31 c9                    xor     ecx, ecx
  01AA4C  be 00 00 2f 44           mov     esi, 442F0000h
  01AA51  89 54 24 0c              mov     [esp+70h+var_64], edx
  01AA55  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01AA59  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01AA5D  89 44 24 08              mov     [esp+70h+var_68], eax
  01AA61  89 e1                    mov     ecx, esp
  01AA63  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01AA67  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01AA6B  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01AA6F  bf 00 00 96 43           mov     edi, 43960000h
  01AA74  e8 5f 02 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01AA79  ba 00 00 48 c4           mov     edx, 0C4480000h
  01AA7E  bb 00 40 83 c5           mov     ebx, 0C5834000h
  01AA83  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01AA87  89 34 24                 mov     [esp+70h+var_70], esi
  01AA8A  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01AA8E  31 c9                    xor     ecx, ecx
  01AA90  89 54 24 0c              mov     [esp+70h+var_64], edx
  01AA94  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01AA98  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01AA9C  89 e1                    mov     ecx, esp
  01AA9E  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01AAA2  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01AAA6  89 74 24 08              mov     [esp+70h+var_68], esi
  01AAAA  e8 29 02 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01AAAF  ba 00 00 c8 42           mov     edx, 42C80000h
  01AAB4  bb 00 40 83 c5           mov     ebx, 0C5834000h
  01AAB9  8d 44 24 3c              lea     eax, [esp+70h+var_34]
  01AABD  89 34 24                 mov     [esp+70h+var_70], esi
  01AAC0  89 7c 24 04              mov     [esp+70h+var_6C], edi
  01AAC4  31 c9                    xor     ecx, ecx
  01AAC6  89 54 24 0c              mov     [esp+70h+var_64], edx
  01AACA  89 5c 24 10              mov     [esp+70h+var_60], ebx
  01AACE  89 4c 24 14              mov     [esp+70h+var_5C], ecx
  01AAD2  89 e1                    mov     ecx, esp
  01AAD4  8d 5c 24 0c              lea     ebx, [esp+70h+var_64]
  01AAD8  8d 54 24 40              lea     edx, [esp+70h+var_30]
  01AADC  89 74 24 08              mov     [esp+70h+var_68], esi
  01AAE0  e8 f3 01 00 00           call    AddBlock_; D:\SOURCE\PREY\actor.c
  01AAE5  8b 44 24 5c              mov     eax, [esp+70h+var_14]
  01AAE9  8b 40 3c                 mov     eax, [eax+3Ch]
  01AAEC  8b 54 24 5c              mov     edx, [esp+70h+var_14]
  01AAF0  89 44 24 40              mov     [esp+70h+var_30], eax
  01AAF4  8b 5a 30                 mov     ebx, [edx+30h]
  01AAF7  31 c0                    xor     eax, eax
  01AAF9  85 db                    test    ebx, ebx
  01AAFB  0f 8e bb 00 00 00        jle     loc_1ABBC
  01AB01  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB05  d9 42 3c                 fld     dword ptr [edx+3Ch]
  01AB08  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB0C  d8 4a 0c                 fmul    dword ptr [edx+0Ch]
  01AB0F  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB13  d9 42 40                 fld     dword ptr [edx+40h]
  01AB16  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB1A  d8 4a 18                 fmul    dword ptr [edx+18h]
  01AB1D  de c1                    faddp   st(1), st
  01AB1F  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB23  d9 42 44                 fld     dword ptr [edx+44h]
  01AB26  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB2A  d8 4a 24                 fmul    dword ptr [edx+24h]
  01AB2D  de c1                    faddp   st(1), st
  01AB2F  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB33  d9 5a 0c                 fstp    dword ptr [edx+0Ch]
  01AB36  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB3A  d9 42 3c                 fld     dword ptr [edx+3Ch]
  01AB3D  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB41  d8 4a 10                 fmul    dword ptr [edx+10h]
  01AB44  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB48  d9 42 40                 fld     dword ptr [edx+40h]
  01AB4B  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB4F  d8 4a 1c                 fmul    dword ptr [edx+1Ch]
  01AB52  de c1                    faddp   st(1), st
  01AB54  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB58  d9 42 44                 fld     dword ptr [edx+44h]
  01AB5B  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB5F  d8 4a 28                 fmul    dword ptr [edx+28h]
  01AB62  de c1                    faddp   st(1), st
  01AB64  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB68  d9 5a 10                 fstp    dword ptr [edx+10h]
  01AB6B  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB6F  d9 42 3c                 fld     dword ptr [edx+3Ch]
  01AB72  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB76  d8 4a 14                 fmul    dword ptr [edx+14h]
  01AB79  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB7D  d9 42 40                 fld     dword ptr [edx+40h]
  01AB80  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB84  d8 4a 20                 fmul    dword ptr [edx+20h]
  01AB87  de c1                    faddp   st(1), st
  01AB89  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB8D  d9 42 44                 fld     dword ptr [edx+44h]
  01AB90  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01AB94  d8 4a 2c                 fmul    dword ptr [edx+2Ch]
  01AB97  de c1                    faddp   st(1), st
  01AB99  8b 54 24 40              mov     edx, [esp+70h+var_30]
  01AB9D  d9 5a 14                 fstp    dword ptr [edx+14h]
  01ABA0  8b 4c 24 40              mov     ecx, [esp+70h+var_30]
  01ABA4  81 c1 b0 00 00 00        add     ecx, 0B0h
  01ABAA  8b 54 24 68              mov     edx, [esp+70h+var_8]
  01ABAE  89 4c 24 40              mov     [esp+70h+var_30], ecx
  01ABB2  40                       inc     eax
  01ABB3  3b 42 30                 cmp     eax, [edx+30h]
  01ABB6  0f 8c 45 ff ff ff        jl      loc_1AB01
  01ABBC  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01ABC0  8b 40 38                 mov     eax, [eax+38h]
  01ABC3  89 44 24 3c              mov     [esp+70h+var_34], eax
  01ABC7  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01ABCB  31 ff                    xor     edi, edi
  01ABCD  31 d2                    xor     edx, edx
  01ABCF  8b 58 34                 mov     ebx, [eax+34h]
  01ABD2  89 7c 24 6c              mov     [esp+70h+var_4], edi
  01ABD6  85 db                    test    ebx, ebx
  01ABD8  7e 4f                    jle     short loc_1AC29
  01ABDA  8b 44 24 3c              mov     eax, [esp+70h+var_34]
  01ABDE  d9 40 0c                 fld     dword ptr [eax+0Ch]
  01ABE1  d8 c8                    fmul    st, st
  01ABE3  d9 40 10                 fld     dword ptr [eax+10h]
  01ABE6  d8 c8                    fmul    st, st
  01ABE8  de c1                    faddp   st(1), st
  01ABEA  d9 40 14                 fld     dword ptr [eax+14h]
  01ABED  d8 c8                    fmul    st, st
  01ABEF  de c1                    faddp   st(1), st
  01ABF1  d9 54 24 60              fst     [esp+70h+var_10]
  01ABF5  d8 5c 24 6c              fcomp   [esp+70h+var_4]
  01ABF9  df e0                    fnstsw  ax
  01ABFB  9e                       sahf
  01ABFC  76 06                    jbe     short loc_1AC04
  01ABFE  8b 44 24 60              mov     eax, [esp+70h+var_10]
  01AC02  eb 04                    jmp     short loc_1AC08
  01AC04  8b 44 24 6c              mov     eax, [esp+70h+var_4]
  01AC08  89 44 24 64              mov     [esp+70h+var_C], eax
  01AC0C  8b 44 24 64              mov     eax, [esp+70h+var_C]
  01AC10  8b 4c 24 3c              mov     ecx, [esp+70h+var_34]
  01AC14  89 44 24 6c              mov     [esp+70h+var_4], eax
  01AC18  83 c1 20                 add     ecx, 20h ; ' '
  01AC1B  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01AC1F  89 4c 24 3c              mov     [esp+70h+var_34], ecx
  01AC23  42                       inc     edx
  01AC24  3b 50 34                 cmp     edx, [eax+34h]
  01AC27  7c b1                    jl      short loc_1ABDA
  01AC29  d9 44 24 6c              fld     [esp+70h+var_4]
  01AC2D  d9 fa                    fsqrt
  01AC2F  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01AC33  8d 7c 24 24              lea     edi, [esp+70h+var_4C]
  01AC37  89 c6                    mov     esi, eax
  01AC39  d9 58 40                 fstp    dword ptr [eax+40h]
  01AC3C  8d 76 0c                 lea     esi, [esi+0Ch]
  01AC3F  a5                       movsd
  01AC40  a5                       movsd
  01AC41  a5                       movsd
  01AC42  89 c6                    mov     esi, eax
  01AC44  8d 7c 24 18              lea     edi, [esp+70h+var_58]
  01AC48  8d 76 24                 lea     esi, [esi+24h]
  01AC4B  a5                       movsd
  01AC4C  a5                       movsd
  01AC4D  a5                       movsd
  01AC4E  d9 44 24 20              fld     [esp+70h+var_50]
  01AC52  d9 44 24 18              fld     [esp+70h+var_58]
  01AC56  d9 e0                    fchs
  01AC58  e8 3a 23 00 00           call    IF@DATAN2; atan387
  01AC5D  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01AC61  d9 50 44                 fst     dword ptr [eax+44h]
  01AC64  d9 c0                    fld     st
  01AC66  d9 ff                    fcos
  01AC68  d9 c9                    fxch    st(1)
  01AC6A  d9 fe                    fsin
  01AC6C  d9 c1                    fld     st(1)
  01AC6E  d8 4c 24 20              fmul    [esp+70h+var_50]
  01AC72  d9 c1                    fld     st(1)
  01AC74  d9 e0                    fchs
  01AC76  d8 4c 24 18              fmul    [esp+70h+var_58]
  01AC7A  de c1                    faddp   st(1), st
  01AC7C  d9 44 24 1c              fld     [esp+70h+var_54]
  01AC80  d9 e0                    fchs
  01AC82  e8 10 23 00 00           call    IF@DATAN2; atan387
  01AC87  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01AC8B  d9 50 48                 fst     dword ptr [eax+48h]
  01AC8E  d9 c0                    fld     st
  01AC90  d9 ff                    fcos
  01AC92  d9 c9                    fxch    st(1)
  01AC94  d9 fe                    fsin
  01AC96  d9 c0                    fld     st
  01AC98  d9 e0                    fchs
  01AC9A  d8 cb                    fmul    st, st(3)
  01AC9C  d8 4c 24 24              fmul    [esp+70h+var_4C]
  01ACA0  d9 ca                    fxch    st(2)
  01ACA2  d8 4c 24 28              fmul    [esp+70h+var_48]
  01ACA6  de c2                    faddp   st(2), st
  01ACA8  d9 ca                    fxch    st(2)
  01ACAA  d8 4c 24 2c              fmul    [esp+70h+var_44]
  01ACAE  d9 ca                    fxch    st(2)
  01ACB0  d8 cb                    fmul    st, st(3)
  01ACB2  d9 cb                    fxch    st(3)
  01ACB4  d8 4c 24 24              fmul    [esp+70h+var_4C]
  01ACB8  d9 cb                    fxch    st(3)
  01ACBA  d8 4c 24 2c              fmul    [esp+70h+var_44]
  01ACBE  d9 cb                    fxch    st(3)
  01ACC0  de c2                    faddp   st(2), st
  01ACC2  de c2                    faddp   st(2), st
  01ACC4  d9 c9                    fxch    st(1)
  01ACC6  e8 cc 22 00 00           call    IF@DATAN2; atan387
  01ACCB  8b 44 24 68              mov     eax, [esp+70h+var_8]
  01ACCF  d9 58 4c                 fstp    dword ptr [eax+4Ch]
  01ACD2  89 ec                    mov     esp, ebp
  01ACD4  5d                       pop     ebp
  01ACD5  5f                       pop     edi
  01ACD6  5e                       pop     esi
  01ACD7  c3                       retn

AddBlock_:  ; 1ACD8
  01ACD8  56                       push    esi
  01ACD9  57                       push    edi
  01ACDA  55                       push    ebp
  01ACDB  89 c7                    mov     edi, eax
  01ACDD  89 d5                    mov     ebp, edx
  01ACDF  8b 00                    mov     eax, [eax]
  01ACE1  d9 03                    fld     dword ptr [ebx]
  01ACE3  8b 32                    mov     esi, [edx]
  01ACE5  d9 18                    fstp    dword ptr [eax]
  01ACE7  8b 53 04                 mov     edx, [ebx+4]
  01ACEA  89 50 04                 mov     [eax+4], edx
  01ACED  8b 53 08                 mov     edx, [ebx+8]
  01ACF0  89 50 08                 mov     [eax+8], edx
  01ACF3  d9 03                    fld     dword ptr [ebx]
  01ACF5  d8 01                    fadd    dword ptr [ecx]
  01ACF7  d9 58 20                 fstp    dword ptr [eax+20h]
  01ACFA  8b 53 04                 mov     edx, [ebx+4]
  01ACFD  89 50 24                 mov     [eax+24h], edx
  01AD00  8b 53 08                 mov     edx, [ebx+8]
  01AD03  89 50 28                 mov     [eax+28h], edx
  01AD06  8b 13                    mov     edx, [ebx]
  01AD08  89 50 40                 mov     [eax+40h], edx
  01AD0B  d9 43 04                 fld     dword ptr [ebx+4]
  01AD0E  d8 41 04                 fadd    dword ptr [ecx+4]
  01AD11  d9 58 44                 fstp    dword ptr [eax+44h]
  01AD14  8b 53 08                 mov     edx, [ebx+8]
  01AD17  89 50 48                 mov     [eax+48h], edx
  01AD1A  8b 13                    mov     edx, [ebx]
  01AD1C  89 50 60                 mov     [eax+60h], edx
  01AD1F  8b 53 04                 mov     edx, [ebx+4]
  01AD22  89 50 64                 mov     [eax+64h], edx
  01AD25  d9 43 08                 fld     dword ptr [ebx+8]
  01AD28  d8 41 08                 fadd    dword ptr [ecx+8]
  01AD2B  83 c0 20                 add     eax, 20h ; ' '
  01AD2E  d9 58 48                 fstp    dword ptr [eax+48h]
  01AD31  d9 03                    fld     dword ptr [ebx]
  01AD33  d8 01                    fadd    dword ptr [ecx]
  01AD35  83 c0 20                 add     eax, 20h ; ' '
  01AD38  d9 58 40                 fstp    dword ptr [eax+40h]
  01AD3B  d9 43 04                 fld     dword ptr [ebx+4]
  01AD3E  d8 41 04                 fadd    dword ptr [ecx+4]
  01AD41  83 c0 20                 add     eax, 20h ; ' '
  01AD44  d9 58 24                 fstp    dword ptr [eax+24h]
  01AD47  8b 53 08                 mov     edx, [ebx+8]
  01AD4A  89 50 28                 mov     [eax+28h], edx
  01AD4D  8b 13                    mov     edx, [ebx]
  01AD4F  89 50 40                 mov     [eax+40h], edx
  01AD52  d9 43 04                 fld     dword ptr [ebx+4]
  01AD55  d8 41 04                 fadd    dword ptr [ecx+4]
  01AD58  83 c0 20                 add     eax, 20h ; ' '
  01AD5B  d9 58 24                 fstp    dword ptr [eax+24h]
  01AD5E  d9 43 08                 fld     dword ptr [ebx+8]
  01AD61  d8 41 08                 fadd    dword ptr [ecx+8]
  01AD64  83 c0 20                 add     eax, 20h ; ' '
  01AD67  d9 58 08                 fstp    dword ptr [eax+8]
  01AD6A  d9 03                    fld     dword ptr [ebx]
  01AD6C  d8 01                    fadd    dword ptr [ecx]
  01AD6E  83 c0 20                 add     eax, 20h ; ' '
  01AD71  d9 18                    fstp    dword ptr [eax]
  01AD73  8b 53 04                 mov     edx, [ebx+4]
  01AD76  89 50 04                 mov     [eax+4], edx
  01AD79  d9 43 08                 fld     dword ptr [ebx+8]
  01AD7C  d8 41 08                 fadd    dword ptr [ecx+8]
  01AD7F  83 c0 20                 add     eax, 20h ; ' '
  01AD82  d9 58 e8                 fstp    dword ptr [eax-18h]
  01AD85  d9 03                    fld     dword ptr [ebx]
  01AD87  d8 01                    fadd    dword ptr [ecx]
  01AD89  6a 03                    push    3
  01AD8B  d9 18                    fstp    dword ptr [eax]
  01AD8D  d9 43 04                 fld     dword ptr [ebx+4]
  01AD90  d8 41 04                 fadd    dword ptr [ecx+4]
  01AD93  6a 06                    push    6
  01AD95  d9 58 04                 fstp    dword ptr [eax+4]
  01AD98  d9 43 08                 fld     dword ptr [ebx+8]
  01AD9B  d8 41 08                 fadd    dword ptr [ecx+8]
  01AD9E  31 db                    xor     ebx, ebx
  01ADA0  d9 58 08                 fstp    dword ptr [eax+8]
  01ADA3  b9 01 00 00 00           mov     ecx, 1
  01ADA8  89 f0                    mov     eax, esi
  01ADAA  8b 17                    mov     edx, [edi]
  01ADAC  e8 a3 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01ADB1  6a 04                    push    4
  01ADB3  b9 05 00 00 00           mov     ecx, 5
  01ADB8  bb 02 00 00 00           mov     ebx, 2
  01ADBD  81 c6 b0 00 00 00        add     esi, 0B0h
  01ADC3  6a 07                    push    7
  01ADC5  8b 17                    mov     edx, [edi]
  01ADC7  89 f0                    mov     eax, esi
  01ADC9  e8 86 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01ADCE  6a 03                    push    3
  01ADD0  b9 02 00 00 00           mov     ecx, 2
  01ADD5  bb 05 00 00 00           mov     ebx, 5
  01ADDA  81 c6 b0 00 00 00        add     esi, 0B0h
  01ADE0  6a 00                    push    0
  01ADE2  8b 17                    mov     edx, [edi]
  01ADE4  89 f0                    mov     eax, esi
  01ADE6  e8 69 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01ADEB  6a 01                    push    1
  01ADED  b9 07 00 00 00           mov     ecx, 7
  01ADF2  bb 04 00 00 00           mov     ebx, 4
  01ADF7  81 c6 b0 00 00 00        add     esi, 0B0h
  01ADFD  6a 06                    push    6
  01ADFF  8b 17                    mov     edx, [edi]
  01AE01  89 f0                    mov     eax, esi
  01AE03  e8 4c 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01AE08  6a 06                    push    6
  01AE0A  b9 05 00 00 00           mov     ecx, 5
  01AE0F  bb 07 00 00 00           mov     ebx, 7
  01AE14  81 c6 b0 00 00 00        add     esi, 0B0h
  01AE1A  6a 03                    push    3
  01AE1C  8b 17                    mov     edx, [edi]
  01AE1E  89 f0                    mov     eax, esi
  01AE20  e8 2f 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01AE25  6a 00                    push    0
  01AE27  b9 04 00 00 00           mov     ecx, 4
  01AE2C  bb 02 00 00 00           mov     ebx, 2
  01AE31  6a 01                    push    1
  01AE33  8d 86 b0 00 00 00        lea     eax, [esi+0B0h]
  01AE39  8b 17                    mov     edx, [edi]
  01AE3B  e8 14 00 00 00           call    DefinePolygon_; D:\SOURCE\PREY\actor.c
  01AE40  81 07 00 01 00 00        add     dword ptr [edi], 100h
  01AE46  81 45 00 20 04 00 00     add     dword ptr [ebp+0], 420h
  01AE4D  5d                       pop     ebp
  01AE4E  5f                       pop     edi
  01AE4F  5e                       pop     esi
  01AE50  c3                       retn
  01AE51  8d 40 00                 lea     eax, [eax+0]

DefinePolygon_:  ; 1AE54
  01AE54  56                       push    esi
  01AE55  57                       push    edi
  01AE56  55                       push    ebp
  01AE57  83 ec 18                 sub     esp, 18h
  01AE5A  89 c6                    mov     esi, eax
  01AE5C  89 d7                    mov     edi, edx
  01AE5E  89 dd                    mov     ebp, ebx
  01AE60  bb b0 00 00 00           mov     ebx, 0B0h
  01AE65  31 d2                    xor     edx, edx
  01AE67  e8 a4 0d 00 00           call    memset_; set386
  01AE6C  a0 f0 26 04 00           mov     al, byte ptr dword_426F0
  01AE71  88 06                    mov     [esi], al
  01AE73  a1 f0 26 04 00           mov     eax, dword_426F0
  01AE78  40                       inc     eax
  01AE79  25 ff 00 00 00           and     eax, 0FFh
  01AE7E  c7 46 04 04 00 00 00     mov     dword ptr [esi+4], 4
  01AE85  a3 f0 26 04 00           mov     dword_426F0, eax
  01AE8A  8b 46 04                 mov     eax, [esi+4]
  01AE8D  c1 e5 05                 shl     ebp, 5
  01AE90  c1 e0 02                 shl     eax, 2
  01AE93  01 fd                    add     ebp, edi
  01AE95  e8 ba 10 00 00           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  01AE9A  89 46 08                 mov     [esi+8], eax
  01AE9D  89 28                    mov     [eax], ebp
  01AE9F  c1 e1 05                 shl     ecx, 5
  01AEA2  8b 46 08                 mov     eax, [esi+8]
  01AEA5  01 f9                    add     ecx, edi
  01AEA7  8b 54 24 28              mov     edx, [esp+24h+arg_0]
  01AEAB  89 48 04                 mov     [eax+4], ecx
  01AEAE  c1 e2 05                 shl     edx, 5
  01AEB1  8b 46 08                 mov     eax, [esi+8]
  01AEB4  01 fa                    add     edx, edi
  01AEB6  89 50 08                 mov     [eax+8], edx
  01AEB9  8b 44 24 2c              mov     eax, [esp+24h+arg_4]
  01AEBD  c1 e0 05                 shl     eax, 5
  01AEC0  8b 56 08                 mov     edx, [esi+8]
  01AEC3  01 f8                    add     eax, edi
  01AEC5  89 42 0c                 mov     [edx+0Ch], eax
  01AEC8  8b 46 08                 mov     eax, [esi+8]
  01AECB  8b 50 04                 mov     edx, [eax+4]
  01AECE  8b 00                    mov     eax, [eax]
  01AED0  d9 02                    fld     dword ptr [edx]
  01AED2  d8 20                    fsub    dword ptr [eax]
  01AED4  d9 1c 24                 fstp    [esp+24h+var_24]
  01AED7  8b 46 08                 mov     eax, [esi+8]
  01AEDA  8b 50 04                 mov     edx, [eax+4]
  01AEDD  8b 00                    mov     eax, [eax]
  01AEDF  d9 42 04                 fld     dword ptr [edx+4]
  01AEE2  d8 60 04                 fsub    dword ptr [eax+4]
  01AEE5  d9 5c 24 04              fstp    [esp+24h+var_20]
  01AEE9  8b 46 08                 mov     eax, [esi+8]
  01AEEC  8b 50 04                 mov     edx, [eax+4]
  01AEEF  8b 00                    mov     eax, [eax]
  01AEF1  d9 42 08                 fld     dword ptr [edx+8]
  01AEF4  d8 60 08                 fsub    dword ptr [eax+8]
  01AEF7  d9 5c 24 08              fstp    [esp+24h+var_1C]
  01AEFB  8b 46 08                 mov     eax, [esi+8]
  01AEFE  8b 50 08                 mov     edx, [eax+8]
  01AF01  8b 40 04                 mov     eax, [eax+4]
  01AF04  d9 02                    fld     dword ptr [edx]
  01AF06  d8 20                    fsub    dword ptr [eax]
  01AF08  d9 5c 24 0c              fstp    [esp+24h+var_18]
  01AF0C  8b 46 08                 mov     eax, [esi+8]
  01AF0F  8b 50 08                 mov     edx, [eax+8]
  01AF12  8b 40 04                 mov     eax, [eax+4]
  01AF15  d9 42 04                 fld     dword ptr [edx+4]
  01AF18  d8 60 04                 fsub    dword ptr [eax+4]
  01AF1B  d9 5c 24 10              fstp    [esp+24h+var_14]
  01AF1F  8b 46 08                 mov     eax, [esi+8]
  01AF22  8b 50 08                 mov     edx, [eax+8]
  01AF25  8b 40 04                 mov     eax, [eax+4]
  01AF28  d9 42 08                 fld     dword ptr [edx+8]
  01AF2B  d8 60 08                 fsub    dword ptr [eax+8]
  01AF2E  d9 5c 24 14              fstp    [esp+24h+var_10]
  01AF32  8b 46 08                 mov     eax, [esi+8]
  01AF35  8b 00                    mov     eax, [eax]
  01AF37  d9 00                    fld     dword ptr [eax]
  01AF39  8b 46 08                 mov     eax, [esi+8]
  01AF3C  d9 5e 18                 fstp    dword ptr [esi+18h]
  01AF3F  8b 00                    mov     eax, [eax]
  01AF41  8b 50 04                 mov     edx, [eax+4]
  01AF44  89 56 1c                 mov     [esi+1Ch], edx
  01AF47  8b 46 08                 mov     eax, [esi+8]
  01AF4A  8d 5c 24 0c              lea     ebx, [esp+24h+var_18]
  01AF4E  8b 00                    mov     eax, [eax]
  01AF50  89 e2                    mov     edx, esp
  01AF52  8d 4e 3c                 lea     ecx, [esi+3Ch]
  01AF55  d9 40 08                 fld     dword ptr [eax+8]
  01AF58  89 c8                    mov     eax, ecx
  01AF5A  d9 5e 20                 fstp    dword ptr [esi+20h]
  01AF5D  e8 22 c7 ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  01AF62  89 c8                    mov     eax, ecx
  01AF64  e8 b7 c6 ff ff           call    VECTOR3_NormalizeVector_; D:\SOURCE\PREY\vector3.c
  01AF69  8b 5e 08                 mov     ebx, [esi+8]
  01AF6C  8b 1b                    mov     ebx, [ebx]
  01AF6E  d9 46 40                 fld     dword ptr [esi+40h]
  01AF71  d8 4b 04                 fmul    dword ptr [ebx+4]
  01AF74  d9 46 3c                 fld     dword ptr [esi+3Ch]
  01AF77  d8 0b                    fmul    dword ptr [ebx]
  01AF79  d9 e0                    fchs
  01AF7B  de e1                    fsubrp  st(1), st
  01AF7D  d9 46 44                 fld     dword ptr [esi+44h]
  01AF80  d8 4b 08                 fmul    dword ptr [ebx+8]
  01AF83  de e9                    fsubp   st(1), st
  01AF85  89 e0                    mov     eax, esp
  01AF87  d9 5e 58                 fstp    dword ptr [esi+58h]
  01AF8A  e8 65 c6 ff ff           call    VECTOR3_VectorLength_; D:\SOURCE\PREY\vector3.c
  01AF8F  d8 3d 24 33 0d 00        fdivr   __texture_unit_length; D:\SOURCE\PREY\loader.c
  01AF95  89 e2                    mov     edx, esp
  01AF97  8d 5e 24                 lea     ebx, [esi+24h]
  01AF9A  83 ec 04                 sub     esp, 4
  01AF9D  89 d8                    mov     eax, ebx
  01AF9F  d9 1c 24                 fstp    [esp+28h+var_28]; float
  01AFA2  e8 31 c6 ff ff           call    VECTOR3_ScaleVector_; D:\SOURCE\PREY\vector3.c
  01AFA7  8d 46 30                 lea     eax, [esi+30h]
  01AFAA  89 ca                    mov     edx, ecx
  01AFAC  e8 d3 c6 ff ff           call    VECTOR3_CrossProduct_; D:\SOURCE\PREY\vector3.c
  01AFB1  83 c4 18                 add     esp, 18h
  01AFB4  5d                       pop     ebp
  01AFB5  5f                       pop     edi
  01AFB6  5e                       pop     esi
  01AFB7  c2 08 00                 retn    8
  01AFBA  00 00 00 00 00 00        align 10h
