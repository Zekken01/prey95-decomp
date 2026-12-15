
Z_GetZonePtr_:  ; 203C0
  0203C0  52                       push    edx
  0203C1  89 c2                    mov     edx, eax
  0203C3  85 c0                    test    eax, eax
  0203C5  7c 05                    jl      short loc_203CC
  0203C7  83 f8 08                 cmp     eax, 8
  0203CA  7c 0d                    jl      short loc_203D9
  0203CC  68 e4 17 04 00           push    offset aZGetzoneptrZon; "Z_GetZonePtr: zonenum out of range."
  0203D1  e8 5e b8 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0203D6  83 c4 04                 add     esp, 4
  0203D9  8b 04 95 4c 2d 04 00     mov     eax, _MemoryZone[edx*4]; P:\LIBMACT\zone.c
  0203E0  5a                       pop     edx
  0203E1  c3                       retn
  0203E2  8b c0                    mov     eax, eax

Z_SetZonePtr_:  ; 203E4
  0203E4  53                       push    ebx
  0203E5  89 c3                    mov     ebx, eax
  0203E7  85 c0                    test    eax, eax
  0203E9  7c 05                    jl      short loc_203F0
  0203EB  83 f8 08                 cmp     eax, 8
  0203EE  7c 0d                    jl      short loc_203FD
  0203F0  68 08 18 04 00           push    offset aZSetzoneptrZon; "Z_SetZonePtr: zonenum out of range."
  0203F5  e8 3a b8 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0203FA  83 c4 04                 add     esp, 4
  0203FD  89 14 9d 4c 2d 04 00     mov     _MemoryZone[ebx*4], edx; P:\LIBMACT\zone.c
  020404  5b                       pop     ebx
  020405  c3                       retn
  020406  8b c0                    mov     eax, eax

Z_ClearZone_:  ; 20408
  020408  53                       push    ebx
  020409  51                       push    ecx
  02040A  89 c3                    mov     ebx, eax
  02040C  66 c7 42 0a 01 00        mov     word ptr [edx+0Ah], 1
  020412  8d 42 20                 lea     eax, [edx+20h]
  020415  66 89 5a 08              mov     [edx+8], bx
  020419  89 42 14                 mov     [edx+14h], eax
  02041C  89 42 18                 mov     [edx+18h], eax
  02041F  89 52 10                 mov     [edx+10h], edx
  020422  89 42 1c                 mov     [edx+1Ch], eax
  020425  8d 4a 04                 lea     ecx, [edx+4]
  020428  c7 40 0c 00 00 00 00     mov     dword ptr [eax+0Ch], 0
  02042F  89 48 10                 mov     [eax+10h], ecx
  020432  89 48 14                 mov     [eax+14h], ecx
  020435  8b 12                    mov     edx, [edx]
  020437  83 ea 20                 sub     edx, 20h ; ' '
  02043A  66 89 58 04              mov     [eax+4], bx
  02043E  89 50 08                 mov     [eax+8], edx
  020441  59                       pop     ecx
  020442  5b                       pop     ebx
  020443  c3                       retn

Z_AllocateZone_:  ; 20444
  020444  53                       push    ebx
  020445  51                       push    ecx
  020446  56                       push    esi
  020447  89 c6                    mov     esi, eax
  020449  89 d1                    mov     ecx, edx
  02044B  8d 5a 20                 lea     ebx, [edx+20h]
  02044E  89 d8                    mov     eax, ebx
  020450  e8 ca 24 00 00           call    malloc_; nmalloc
  020455  89 c2                    mov     edx, eax
  020457  85 c0                    test    eax, eax
  020459  75 14                    jnz     short loc_2046F
  02045B  e8 1c 05 00 00           call    Z_AvailHeap_; P:\LIBMACT\zone.c
  020460  50                       push    eax
  020461  53                       push    ebx
  020462  68 2c 18 04 00           push    offset aZAllocatezoneC; "Z_AllocateZone: Couldn't malloc %i byte"...
  020467  e8 c8 b7 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02046C  83 c4 0c                 add     esp, 0Ch
  02046F  66 c7 42 0a 01 00        mov     word ptr [edx+0Ah], 1
  020475  89 0a                    mov     [edx], ecx
  020477  8d 42 20                 lea     eax, [edx+20h]
  02047A  66 89 72 08              mov     [edx+8], si
  02047E  89 42 14                 mov     [edx+14h], eax
  020481  89 42 18                 mov     [edx+18h], eax
  020484  89 52 10                 mov     [edx+10h], edx
  020487  89 42 1c                 mov     [edx+1Ch], eax
  02048A  8d 5a 04                 lea     ebx, [edx+4]
  02048D  c7 40 0c 00 00 00 00     mov     dword ptr [eax+0Ch], 0
  020494  89 58 10                 mov     [eax+10h], ebx
  020497  89 58 14                 mov     [eax+14h], ebx
  02049A  8b 1a                    mov     ebx, [edx]
  02049C  83 eb 20                 sub     ebx, 20h ; ' '
  02049F  66 89 70 04              mov     [eax+4], si
  0204A3  89 58 08                 mov     [eax+8], ebx
  0204A6  89 d0                    mov     eax, edx
  0204A8  5e                       pop     esi
  0204A9  59                       pop     ecx
  0204AA  5b                       pop     ebx
  0204AB  c3                       retn

Z_GetFreeZone_:  ; 204AC
  0204AC  53                       push    ebx
  0204AD  52                       push    edx
  0204AE  bb ff ff ff ff           mov     ebx, 0FFFFFFFFh
  0204B3  31 d2                    xor     edx, edx
  0204B5  89 d0                    mov     eax, edx
  0204B7  e8 04 ff ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  0204BC  85 c0                    test    eax, eax
  0204BE  75 04                    jnz     short loc_204C4
  0204C0  89 d3                    mov     ebx, edx
  0204C2  eb 06                    jmp     short loc_204CA
  0204C4  42                       inc     edx
  0204C5  83 fa 08                 cmp     edx, 8
  0204C8  7c eb                    jl      short loc_204B5
  0204CA  83 fb ff                 cmp     ebx, 0FFFFFFFFh
  0204CD  75 0d                    jnz     short loc_204DC
  0204CF  68 60 18 04 00           push    offset aZGetfreezoneNo; "Z_GetFreeZone: No inactive zones availa"...
  0204D4  e8 5b b7 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0204D9  83 c4 04                 add     esp, 4
  0204DC  89 d8                    mov     eax, ebx
  0204DE  5a                       pop     edx
  0204DF  5b                       pop     ebx
  0204E0  c3                       retn
  0204E1  8d 40 00                 lea     eax, [eax+0]

Z_Init_:  ; 204E4
  0204E4  53                       push    ebx
  0204E5  52                       push    edx
  0204E6  89 c2                    mov     edx, eax
  0204E8  e8 bf ff ff ff           call    Z_GetFreeZone_; P:\LIBMACT\zone.c
  0204ED  89 c3                    mov     ebx, eax
  0204EF  e8 50 ff ff ff           call    Z_AllocateZone_; P:\LIBMACT\zone.c
  0204F4  89 c2                    mov     edx, eax
  0204F6  89 d8                    mov     eax, ebx
  0204F8  e8 e7 fe ff ff           call    Z_SetZonePtr_; P:\LIBMACT\zone.c
  0204FD  89 d8                    mov     eax, ebx
  0204FF  5a                       pop     edx
  020500  5b                       pop     ebx
  020501  c3                       retn
  020502  8b c0                    mov     eax, eax

Z_ShutDownZone_:  ; 20504
  020504  53                       push    ebx
  020505  52                       push    edx
  020506  89 c3                    mov     ebx, eax
  020508  e8 b3 fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  02050D  85 c0                    test    eax, eax
  02050F  74 1c                    jz      short loc_2052D
  020511  89 d8                    mov     eax, ebx
  020513  e8 64 01 00 00           call    Z_FreeZone_; P:\LIBMACT\zone.c
  020518  89 d8                    mov     eax, ebx
  02051A  31 d2                    xor     edx, edx
  02051C  e8 9f fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020521  e8 fe 21 00 00           call    free_; nfree
  020526  89 d8                    mov     eax, ebx
  020528  e8 b7 fe ff ff           call    Z_SetZonePtr_; P:\LIBMACT\zone.c
  02052D  5a                       pop     edx
  02052E  5b                       pop     ebx
  02052F  c3                       retn

Z_ShutDown_:  ; 20530
  020530  53                       push    ebx
  020531  52                       push    edx
  020532  31 db                    xor     ebx, ebx
  020534  89 d8                    mov     eax, ebx
  020536  e8 85 fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  02053B  85 c0                    test    eax, eax
  02053D  74 1c                    jz      short loc_2055B
  02053F  89 d8                    mov     eax, ebx
  020541  e8 36 01 00 00           call    Z_FreeZone_; P:\LIBMACT\zone.c
  020546  89 d8                    mov     eax, ebx
  020548  31 d2                    xor     edx, edx
  02054A  e8 71 fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  02054F  e8 d0 21 00 00           call    free_; nfree
  020554  89 d8                    mov     eax, ebx
  020556  e8 89 fe ff ff           call    Z_SetZonePtr_; P:\LIBMACT\zone.c
  02055B  43                       inc     ebx
  02055C  83 fb 08                 cmp     ebx, 8
  02055F  7c d3                    jl      short loc_20534
  020561  5a                       pop     edx
  020562  5b                       pop     ebx
  020563  c3                       retn

Z_GetSize_:  ; 20564
  020564  52                       push    edx
  020565  8d 50 e8                 lea     edx, [eax-18h]
  020568  8b 42 02                 mov     eax, [edx+2]
  02056B  c1 f8 10                 sar     eax, 10h
  02056E  e8 4d fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020573  85 c0                    test    eax, eax
  020575  75 14                    jnz     short loc_2058B
  020577  8b 42 02                 mov     eax, [edx+2]
  02057A  c1 f8 10                 sar     eax, 10h
  02057D  50                       push    eax
  02057E  68 8c 18 04 00           push    offset aZGetsizeReceiv; "Z_GetSize: Received pointer to inactive"...
  020583  e8 ac b6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020588  83 c4 08                 add     esp, 8
  02058B  8b 42 08                 mov     eax, [edx+8]
  02058E  83 e8 18                 sub     eax, 18h
  020591  5a                       pop     edx
  020592  c3                       retn
  020593  90                       nop

Z_Free_:  ; 20594
  020594  53                       push    ebx
  020595  51                       push    ecx
  020596  52                       push    edx
  020597  56                       push    esi
  020598  8d 50 e8                 lea     edx, [eax-18h]
  02059B  8b 42 02                 mov     eax, [edx+2]
  02059E  c1 f8 10                 sar     eax, 10h
  0205A1  e8 1a fe ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  0205A6  89 c3                    mov     ebx, eax
  0205A8  85 c0                    test    eax, eax
  0205AA  75 14                    jnz     short loc_205C0
  0205AC  8b 42 02                 mov     eax, [edx+2]
  0205AF  c1 f8 10                 sar     eax, 10h
  0205B2  50                       push    eax
  0205B3  68 c0 18 04 00           push    (offset aAngzFreeTriedT+3); "Z_Free: Tried to free a pointer with in"...
  0205B8  e8 77 b6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0205BD  83 c4 08                 add     esp, 8
  0205C0  83 7a 0c 00              cmp     dword ptr [edx+0Ch], 0
  0205C4  75 0d                    jnz     short loc_205D3
  0205C6  68 f8 18 04 00           push    (offset aCzFreeFreedAFr+1); "Z_Free: freed a freed pointer"
  0205CB  e8 64 b6 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0205D0  83 c4 04                 add     esp, 4
  0205D3  8b 72 0c                 mov     esi, [edx+0Ch]
  0205D6  81 fe 00 01 00 00        cmp     esi, 100h
  0205DC  76 06                    jbe     short loc_205E4
  0205DE  c7 06 00 00 00 00        mov     dword ptr [esi], 0
  0205E4  8b 42 14                 mov     eax, [edx+14h]
  0205E7  c7 42 0c 00 00 00 00     mov     dword ptr [edx+0Ch], 0
  0205EE  83 78 0c 00              cmp     dword ptr [eax+0Ch], 0
  0205F2  75 19                    jnz     short loc_2060D
  0205F4  8b 4a 08                 mov     ecx, [edx+8]
  0205F7  01 48 08                 add     [eax+8], ecx
  0205FA  8b 4a 10                 mov     ecx, [edx+10h]
  0205FD  89 48 10                 mov     [eax+10h], ecx
  020600  89 41 14                 mov     [ecx+14h], eax
  020603  3b 53 1c                 cmp     edx, [ebx+1Ch]
  020606  75 03                    jnz     short loc_2060B
  020608  89 43 1c                 mov     [ebx+1Ch], eax
  02060B  89 c2                    mov     edx, eax
  02060D  8b 42 10                 mov     eax, [edx+10h]
  020610  83 78 0c 00              cmp     dword ptr [eax+0Ch], 0
  020614  75 17                    jnz     short loc_2062D
  020616  8b 48 08                 mov     ecx, [eax+8]
  020619  01 4a 08                 add     [edx+8], ecx
  02061C  8b 48 10                 mov     ecx, [eax+10h]
  02061F  89 4a 10                 mov     [edx+10h], ecx
  020622  89 51 14                 mov     [ecx+14h], edx
  020625  3b 43 1c                 cmp     eax, [ebx+1Ch]
  020628  75 03                    jnz     short loc_2062D
  02062A  89 53 1c                 mov     [ebx+1Ch], edx
  02062D  5e                       pop     esi
  02062E  5a                       pop     edx
  02062F  59                       pop     ecx
  020630  5b                       pop     ebx
  020631  c3                       retn
  020632  8b c0                    mov     eax, eax

Z_FreeTags_:  ; 20634
  020634  51                       push    ecx
  020635  56                       push    esi
  020636  57                       push    edi
  020637  89 d7                    mov     edi, edx
  020639  89 d9                    mov     ecx, ebx
  02063B  e8 80 fd ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020640  89 c6                    mov     esi, eax
  020642  85 c0                    test    eax, eax
  020644  74 30                    jz      short loc_20676
  020646  83 c6 04                 add     esi, 4
  020649  8b 40 14                 mov     eax, [eax+14h]
  02064C  39 f0                    cmp     eax, esi
  02064E  74 26                    jz      short loc_20676
  020650  8b 58 0c                 mov     ebx, [eax+0Ch]
  020653  8b 50 10                 mov     edx, [eax+10h]
  020656  85 db                    test    ebx, ebx
  020658  74 16                    jz      short loc_20670
  02065A  8b 58 04                 mov     ebx, [eax+4]
  02065D  c1 fb 10                 sar     ebx, 10h
  020660  39 fb                    cmp     ebx, edi
  020662  7c 0c                    jl      short loc_20670
  020664  39 cb                    cmp     ebx, ecx
  020666  7f 08                    jg      short loc_20670
  020668  83 c0 18                 add     eax, 18h
  02066B  e8 24 ff ff ff           call    Z_Free_; P:\LIBMACT\zone.c
  020670  89 d0                    mov     eax, edx
  020672  39 f2                    cmp     edx, esi
  020674  75 da                    jnz     short loc_20650
  020676  5f                       pop     edi
  020677  5e                       pop     esi
  020678  59                       pop     ecx
  020679  c3                       retn
  02067A  8b c0                    mov     eax, eax

Z_FreeZone_:  ; 2067C
  02067C  53                       push    ebx
  02067D  51                       push    ecx
  02067E  52                       push    edx
  02067F  56                       push    esi
  020680  57                       push    edi
  020681  89 c6                    mov     esi, eax
  020683  e8 38 fd ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020688  89 c1                    mov     ecx, eax
  02068A  85 c0                    test    eax, eax
  02068C  75 0e                    jnz     short loc_2069C
  02068E  56                       push    esi
  02068F  68 18 19 04 00           push    (offset aLzFreezoneTrie+2); "Z_FreeZone: Tried to free inactive Zone"...
  020694  e8 9b b5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020699  83 c4 08                 add     esp, 8
  02069C  8d 59 04                 lea     ebx, [ecx+4]
  02069F  8b 41 14                 mov     eax, [ecx+14h]
  0206A2  39 d8                    cmp     eax, ebx
  0206A4  74 18                    jz      short loc_206BE
  0206A6  8b 78 0c                 mov     edi, [eax+0Ch]
  0206A9  8b 50 10                 mov     edx, [eax+10h]
  0206AC  85 ff                    test    edi, edi
  0206AE  74 08                    jz      short loc_206B8
  0206B0  83 c0 18                 add     eax, 18h
  0206B3  e8 dc fe ff ff           call    Z_Free_; P:\LIBMACT\zone.c
  0206B8  89 d0                    mov     eax, edx
  0206BA  39 d8                    cmp     eax, ebx
  0206BC  75 e8                    jnz     short loc_206A6
  0206BE  66 c7 41 0a 01 00        mov     word ptr [ecx+0Ah], 1
  0206C4  8d 41 20                 lea     eax, [ecx+20h]
  0206C7  66 89 71 08              mov     [ecx+8], si
  0206CB  89 41 14                 mov     [ecx+14h], eax
  0206CE  89 41 18                 mov     [ecx+18h], eax
  0206D1  89 49 10                 mov     [ecx+10h], ecx
  0206D4  89 41 1c                 mov     [ecx+1Ch], eax
  0206D7  c7 40 0c 00 00 00 00     mov     dword ptr [eax+0Ch], 0
  0206DE  89 58 10                 mov     [eax+10h], ebx
  0206E1  89 58 14                 mov     [eax+14h], ebx
  0206E4  8b 11                    mov     edx, [ecx]
  0206E6  83 ea 20                 sub     edx, 20h ; ' '
  0206E9  66 89 70 04              mov     [eax+4], si
  0206ED  89 50 08                 mov     [eax+8], edx
  0206F0  5f                       pop     edi
  0206F1  5e                       pop     esi
  0206F2  5a                       pop     edx
  0206F3  59                       pop     ecx
  0206F4  5b                       pop     ebx
  0206F5  c3                       retn
  0206F6  8b c0                    mov     eax, eax

Z_Malloc_:  ; 206F8
  0206F8  56                       push    esi
  0206F9  57                       push    edi
  0206FA  55                       push    ebp
  0206FB  83 ec 0c                 sub     esp, 0Ch
  0206FE  89 c6                    mov     esi, eax
  020700  89 14 24                 mov     [esp+18h+var_18], edx
  020703  89 5c 24 08              mov     dword ptr [esp+18h+var_10], ebx
  020707  89 cd                    mov     ebp, ecx
  020709  89 d8                    mov     eax, ebx
  02070B  e8 b0 fc ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020710  89 44 24 04              mov     [esp+18h+var_14], eax
  020714  85 c0                    test    eax, eax
  020716  75 0f                    jnz     short loc_20727
  020718  53                       push    ebx
  020719  56                       push    esi
  02071A  68 44 19 04 00           push    offset aZMallocTriedTo; "Z_Malloc: Tried to allocate %i bytes fr"...
  02071F  e8 10 b5 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020724  83 c4 0c                 add     esp, 0Ch
  020727  8b 5c 24 04              mov     ebx, [esp+18h+var_14]
  02072B  8b 5b 1c                 mov     ebx, [ebx+1Ch]
  02072E  8b 43 14                 mov     eax, [ebx+14h]
  020731  8b 48 0c                 mov     ecx, [eax+0Ch]
  020734  83 c6 18                 add     esi, 18h
  020737  85 c9                    test    ecx, ecx
  020739  75 02                    jnz     short loc_2073D
  02073B  89 c3                    mov     ebx, eax
  02073D  89 d9                    mov     ecx, ebx
  02073F  8b 7b 14                 mov     edi, [ebx+14h]
  020742  31 d2                    xor     edx, edx
  020744  39 fa                    cmp     edx, edi
  020746  75 1a                    jnz     short loc_20762
  020748  ba c8 00 00 00           mov     edx, 0C8h
  02074D  31 c0                    xor     eax, eax
  02074F  e8 7c 02 00 00           call    Z_DumpHeap_; P:\LIBMACT\zone.c
  020754  56                       push    esi
  020755  68 80 19 04 00           push    offset aZMallocFailedO; "Z_Malloc: failed on allocation of %i by"...
  02075A  e8 d5 b4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  02075F  83 c4 08                 add     esp, 8
  020762  8b 41 0c                 mov     eax, [ecx+0Ch]
  020765  89 ca                    mov     edx, ecx
  020767  85 c0                    test    eax, eax
  020769  74 25                    jz      short loc_20790
  02076B  8b 41 04                 mov     eax, [ecx+4]
  02076E  c1 f8 10                 sar     eax, 10h
  020771  83 f8 64                 cmp     eax, 64h ; 'd'
  020774  7d 07                    jge     short loc_2077D
  020776  8b 59 10                 mov     ebx, [ecx+10h]
  020779  89 d9                    mov     ecx, ebx
  02077B  eb 16                    jmp     short loc_20793
  02077D  8d 41 18                 lea     eax, [ecx+18h]
  020780  8b 5b 14                 mov     ebx, [ebx+14h]
  020783  e8 0c fe ff ff           call    Z_Free_; P:\LIBMACT\zone.c
  020788  8b 5b 10                 mov     ebx, [ebx+10h]
  02078B  8b 4b 10                 mov     ecx, [ebx+10h]
  02078E  eb 03                    jmp     short loc_20793
  020790  8b 49 10                 mov     ecx, [ecx+10h]
  020793  83 7b 0c 00              cmp     dword ptr [ebx+0Ch], 0
  020797  75 ab                    jnz     short loc_20744
  020799  8b 43 08                 mov     eax, [ebx+8]
  02079C  39 c6                    cmp     esi, eax
  02079E  7f a4                    jg      short loc_20744
  0207A0  89 c2                    mov     edx, eax
  0207A2  29 f2                    sub     edx, esi
  0207A4  83 fa 40                 cmp     edx, 40h ; '@'
  0207A7  7e 2d                    jle     short loc_207D6
  0207A9  8d 04 33                 lea     eax, [ebx+esi]
  0207AC  c7 40 0c 00 00 00 00     mov     dword ptr [eax+0Ch], 0
  0207B3  66 c7 40 06 00 00        mov     word ptr [eax+6], 0
  0207B9  89 50 08                 mov     [eax+8], edx
  0207BC  89 58 14                 mov     [eax+14h], ebx
  0207BF  8b 54 24 08              mov     edx, dword ptr [esp+18h+var_10]
  0207C3  66 89 50 04              mov     [eax+4], dx
  0207C7  8b 53 10                 mov     edx, [ebx+10h]
  0207CA  89 50 10                 mov     [eax+10h], edx
  0207CD  89 42 14                 mov     [edx+14h], eax
  0207D0  89 43 10                 mov     [ebx+10h], eax
  0207D3  89 73 08                 mov     [ebx+8], esi
  0207D6  85 ed                    test    ebp, ebp
  0207D8  74 0b                    jz      short loc_207E5
  0207DA  8d 43 18                 lea     eax, [ebx+18h]
  0207DD  89 6b 0c                 mov     [ebx+0Ch], ebp
  0207E0  89 45 00                 mov     [ebp+0], eax
  0207E3  eb 1a                    jmp     short loc_207FF
  0207E5  83 3c 24 64              cmp     [esp+18h+var_18], 64h ; 'd'
  0207E9  7c 0d                    jl      short loc_207F8
  0207EB  68 ac 19 04 00           push    (offset aNzMallocAnOwne+1); "Z_Malloc: an owner is required for purg"...
  0207F0  e8 3f b4 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0207F5  83 c4 04                 add     esp, 4
  0207F8  c7 43 0c 02 00 00 00     mov     dword ptr [ebx+0Ch], 2
  0207FF  8b 04 24                 mov     eax, [esp+18h+var_18]
  020802  66 89 43 06              mov     [ebx+6], ax
  020806  8b 54 24 04              mov     edx, [esp+18h+var_14]
  02080A  8b 43 10                 mov     eax, [ebx+10h]
  02080D  89 42 1c                 mov     [edx+1Ch], eax
  020810  8d 43 18                 lea     eax, [ebx+18h]
  020813  c7 03 4d 3c 2b 1a        mov     dword ptr [ebx], 1A2B3C4Dh
  020819  83 c4 0c                 add     esp, 0Ch
  02081C  5d                       pop     ebp
  02081D  5f                       pop     edi
  02081E  5e                       pop     esi
  02081F  c3                       retn

Z_Realloc_:  ; 20820
  020820  53                       push    ebx
  020821  51                       push    ecx
  020822  56                       push    esi
  020823  57                       push    edi
  020824  55                       push    ebp
  020825  89 c5                    mov     ebp, eax
  020827  89 d6                    mov     esi, edx
  020829  8b 10                    mov     edx, [eax]
  02082B  8b 5a ea                 mov     ebx, [edx-16h]
  02082E  c1 fb 10                 sar     ebx, 10h
  020831  89 d8                    mov     eax, ebx
  020833  83 ea 18                 sub     edx, 18h
  020836  e8 85 fb ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  02083B  85 c0                    test    eax, eax
  02083D  75 14                    jnz     short loc_20853
  02083F  8b 42 02                 mov     eax, [edx+2]
  020842  c1 f8 10                 sar     eax, 10h
  020845  50                       push    eax
  020846  68 e0 19 04 00           push    (offset aTzReallocTried+1); "Z_Realloc: Tried to reallocate pointer "...
  02084B  e8 e4 b3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020850  83 c4 08                 add     esp, 8
  020853  8b 7a 08                 mov     edi, [edx+8]
  020856  8b 42 04                 mov     eax, [edx+4]
  020859  8b 4a 0c                 mov     ecx, [edx+0Ch]
  02085C  c1 f8 10                 sar     eax, 10h
  02085F  39 e9                    cmp     ecx, ebp
  020861  74 02                    jz      short loc_20865
  020863  31 c9                    xor     ecx, ecx
  020865  89 c2                    mov     edx, eax
  020867  89 f0                    mov     eax, esi
  020869  e8 8a fe ff ff           call    Z_Malloc_; P:\LIBMACT\zone.c
  02086E  89 f9                    mov     ecx, edi
  020870  8b 75 00                 mov     esi, [ebp+0]
  020873  89 c7                    mov     edi, eax
  020875  89 c2                    mov     edx, eax
  020877  57                       push    edi
  020878  89 c8                    mov     eax, ecx
  02087A  c1 e9 02                 shr     ecx, 2
  02087D  f2 a5                    repne movsd
  02087F  8a c8                    mov     cl, al
  020881  80 e1 03                 and     cl, 3
  020884  f2 a4                    repne movsb
  020886  5f                       pop     edi
  020887  8b 45 00                 mov     eax, [ebp+0]
  02088A  e8 05 fd ff ff           call    Z_Free_; P:\LIBMACT\zone.c
  02088F  89 55 00                 mov     [ebp+0], edx
  020892  5d                       pop     ebp
  020893  5f                       pop     edi
  020894  5e                       pop     esi
  020895  59                       pop     ecx
  020896  5b                       pop     ebx
  020897  c3                       retn

Z_ZoneUsed_:  ; 20898
  020898  53                       push    ebx
  020899  52                       push    edx
  02089A  57                       push    edi
  02089B  89 c2                    mov     edx, eax
  02089D  e8 1e fb ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  0208A2  89 c3                    mov     ebx, eax
  0208A4  85 c0                    test    eax, eax
  0208A6  75 0e                    jnz     short loc_208B6
  0208A8  52                       push    edx
  0208A9  68 1c 1a 04 00           push    offset aZZoneusedZoneD; "Z_ZoneUsed: Zone %d not active."
  0208AE  e8 81 b3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0208B3  83 c4 08                 add     esp, 8
  0208B6  83 c3 04                 add     ebx, 4
  0208B9  8b 43 10                 mov     eax, [ebx+10h]
  0208BC  31 d2                    xor     edx, edx
  0208BE  66 83 78 06 00           cmp     word ptr [eax+6], 0
  0208C3  7e 09                    jle     short loc_208CE
  0208C5  83 78 0c 00              cmp     dword ptr [eax+0Ch], 0
  0208C9  76 03                    jbe     short loc_208CE
  0208CB  03 50 08                 add     edx, [eax+8]
  0208CE  8b 78 10                 mov     edi, [eax+10h]
  0208D1  39 fb                    cmp     ebx, edi
  0208D3  74 04                    jz      short loc_208D9
  0208D5  89 f8                    mov     eax, edi
  0208D7  eb e5                    jmp     short loc_208BE
  0208D9  89 d0                    mov     eax, edx
  0208DB  5f                       pop     edi
  0208DC  5a                       pop     edx
  0208DD  5b                       pop     ebx
  0208DE  c3                       retn
  0208DF  90                       nop

Z_ZoneFree_:  ; 208E0
  0208E0  53                       push    ebx
  0208E1  52                       push    edx
  0208E2  56                       push    esi
  0208E3  57                       push    edi
  0208E4  89 c2                    mov     edx, eax
  0208E6  e8 d5 fa ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  0208EB  89 c3                    mov     ebx, eax
  0208ED  85 c0                    test    eax, eax
  0208EF  75 0e                    jnz     short loc_208FF
  0208F1  52                       push    edx
  0208F2  68 3c 1a 04 00           push    offset aZZoneusedZoneD_0; "Z_ZoneUsed: Zone %d not active."
  0208F7  e8 38 b3 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  0208FC  83 c4 08                 add     esp, 8
  0208FF  83 c3 04                 add     ebx, 4
  020902  8b 43 10                 mov     eax, [ebx+10h]
  020905  31 d2                    xor     edx, edx
  020907  83 78 0c 00              cmp     dword ptr [eax+0Ch], 0
  02090B  75 09                    jnz     short loc_20916
  02090D  8b 70 08                 mov     esi, [eax+8]
  020910  39 f2                    cmp     edx, esi
  020912  7d 02                    jge     short loc_20916
  020914  89 f2                    mov     edx, esi
  020916  8b 78 10                 mov     edi, [eax+10h]
  020919  39 fb                    cmp     ebx, edi
  02091B  74 04                    jz      short loc_20921
  02091D  89 f8                    mov     eax, edi
  02091F  eb e6                    jmp     short loc_20907
  020921  89 d0                    mov     eax, edx
  020923  5f                       pop     edi
  020924  5e                       pop     esi
  020925  5a                       pop     edx
  020926  5b                       pop     ebx
  020927  c3                       retn

Z_ZoneSize_:  ; 20928
  020928  53                       push    ebx
  020929  52                       push    edx
  02092A  89 c2                    mov     edx, eax
  02092C  e8 8f fa ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020931  89 c3                    mov     ebx, eax
  020933  85 c0                    test    eax, eax
  020935  75 0e                    jnz     short loc_20945
  020937  52                       push    edx
  020938  68 5c 1a 04 00           push    offset aZZonesizeZoneD; "Z_ZoneSize: Zone %d not active."
  02093D  e8 f2 b2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020942  83 c4 08                 add     esp, 8
  020945  8b 03                    mov     eax, [ebx]
  020947  5a                       pop     edx
  020948  5b                       pop     ebx
  020949  c3                       retn
  02094A  8b c0                    mov     eax, eax

Z_ChangeTag_:  ; 2094C
  02094C  53                       push    ebx
  02094D  89 d3                    mov     ebx, edx
  02094F  8d 50 e8                 lea     edx, [eax-18h]
  020952  8b 42 02                 mov     eax, [edx+2]
  020955  c1 f8 10                 sar     eax, 10h
  020958  e8 63 fa ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  02095D  85 c0                    test    eax, eax
  02095F  75 14                    jnz     short loc_20975
  020961  8b 42 02                 mov     eax, [edx+2]
  020964  c1 f8 10                 sar     eax, 10h
  020967  50                       push    eax
  020968  68 7c 1a 04 00           push    offset aZChangetagRece; "Z_ChangeTag: Received pointer to inacti"...
  02096D  e8 c2 b2 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020972  83 c4 08                 add     esp, 8
  020975  66 89 5a 06              mov     [edx+6], bx
  020979  5b                       pop     ebx
  02097A  c3                       retn
  02097B  90                       nop

Z_AvailHeap_:  ; 2097C
  02097C  53                       push    ebx
  02097D  51                       push    ecx
  02097E  52                       push    edx
  02097F  83 ec 28                 sub     esp, 28h
  020982  bb 0c 00 00 00           mov     ebx, 0Ch
  020987  8d 44 24 1c              lea     eax, [esp+34h+var_18]
  02098B  31 d2                    xor     edx, edx
  02098D  8d 4c 24 1c              lea     ecx, [esp+34h+var_18]
  020991  e8 7a b2 ff ff           call    memset_; set386
  020996  ba 00 05 00 00           mov     edx, 500h
  02099B  b8 b0 48 0e 00           mov     eax, offset _MemInfo; P:\LIBMACT\zone.c
  0209A0  89 14 24                 mov     [esp+34h+var_34], edx
  0209A3  8c da                    mov     edx, ds
  0209A5  bb b0 48 0e 00           mov     ebx, offset _MemInfo; P:\LIBMACT\zone.c
  0209AA  b8 31 00 00 00           mov     eax, 31h ; '1'
  0209AF  66 89 54 24 1c           mov     [esp+34h+var_18], dx
  0209B4  89 5c 24 14              mov     [esp+34h+var_20], ebx
  0209B8  89 e3                    mov     ebx, esp
  0209BA  89 e2                    mov     edx, esp
  0209BC  e8 79 35 00 00           call    int386x_; intx386
  0209C1  a1 b0 48 0e 00           mov     eax, _MemInfo; P:\LIBMACT\zone.c
  0209C6  83 c4 28                 add     esp, 28h
  0209C9  5a                       pop     edx
  0209CA  59                       pop     ecx
  0209CB  5b                       pop     ebx
  0209CC  c3                       retn
  0209CD  8d 40 00                 lea     eax, [eax+0]

Z_DumpHeap_:  ; 209D0
  0209D0  53                       push    ebx
  0209D1  51                       push    ecx
  0209D2  56                       push    esi
  0209D3  57                       push    edi
  0209D4  55                       push    ebp
  0209D5  83 ec 04                 sub     esp, 4
  0209D8  89 c6                    mov     esi, eax
  0209DA  89 d1                    mov     ecx, edx
  0209DC  31 d2                    xor     edx, edx
  0209DE  89 14 24                 mov     [esp+18h+var_18], edx
  0209E1  8b 04 24                 mov     eax, [esp+18h+var_18]
  0209E4  e8 d7 f9 ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  0209E9  89 c7                    mov     edi, eax
  0209EB  85 c0                    test    eax, eax
  0209ED  75 0e                    jnz     short loc_209FD
  0209EF  8b 14 24                 mov     edx, [esp+18h+var_18]
  0209F2  52                       push    edx
  0209F3  68 b0 1a 04 00           push    (offset aRzoneDNotActiv+1); "ZONE %d not active.\n"
  0209F8  e9 bd 00 00 00           jmp     loc_20ABA
  0209FD  8b 2c 24                 mov     ebp, [esp+18h+var_18]
  020A00  55                       push    ebp
  020A01  68 c8 1a 04 00           push    offset aZoneD; "ZONE %d\n"
  020A06  e8 19 d3 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A0B  83 c4 08                 add     esp, 8
  020A0E  57                       push    edi
  020A0F  8b 07                    mov     eax, [edi]
  020A11  50                       push    eax
  020A12  68 d4 1a 04 00           push    (offset aZonzoneSizeILo+3); "zone size: %i  location: %p\n"
  020A17  e8 08 d3 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A1C  83 c4 0c                 add     esp, 0Ch
  020A1F  51                       push    ecx
  020A20  56                       push    esi
  020A21  68 f4 1a 04 00           push    (offset aZontagRangeITo+3); "tag range: %i to %i\n"
  020A26  31 db                    xor     ebx, ebx
  020A28  83 c7 04                 add     edi, 4
  020A2B  e8 f4 d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A30  83 c4 0c                 add     esp, 0Ch
  020A33  8b 57 10                 mov     edx, [edi+10h]
  020A36  8b 42 04                 mov     eax, [edx+4]
  020A39  c1 f8 10                 sar     eax, 10h
  020A3C  39 f0                    cmp     eax, esi
  020A3E  7c 20                    jl      short loc_20A60
  020A40  39 c8                    cmp     eax, ecx
  020A42  7f 1c                    jg      short loc_20A60
  020A44  50                       push    eax
  020A45  8b 6a 0c                 mov     ebp, [edx+0Ch]
  020A48  55                       push    ebp
  020A49  8b 42 08                 mov     eax, [edx+8]
  020A4C  50                       push    eax
  020A4D  52                       push    edx
  020A4E  68 0c 1b 04 00           push    (offset aTivblockPSize7+3); "block:%p    size:%7i    user:%p    tag:"...
  020A53  e8 cc d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A58  8b 6a 08                 mov     ebp, [edx+8]
  020A5B  83 c4 14                 add     esp, 14h
  020A5E  01 eb                    add     ebx, ebp
  020A60  3b 7a 10                 cmp     edi, [edx+10h]
  020A63  74 4f                    jz      short loc_20AB4
  020A65  8b 42 08                 mov     eax, [edx+8]
  020A68  8b 6a 10                 mov     ebp, [edx+10h]
  020A6B  01 d0                    add     eax, edx
  020A6D  39 e8                    cmp     eax, ebp
  020A6F  74 0d                    jz      short loc_20A7E
  020A71  68 38 1b 04 00           push    offset aErrorBlockSize; "ERROR: block size does not touch the ne"...
  020A76  e8 a9 d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A7B  83 c4 04                 add     esp, 4
  020A7E  8b 42 10                 mov     eax, [edx+10h]
  020A81  3b 50 14                 cmp     edx, [eax+14h]
  020A84  74 0d                    jz      short loc_20A93
  020A86  68 6c 1b 04 00           push    (offset aDNerrorNextBlo+3); "ERROR: next block doesn't have proper b"...
  020A8B  e8 94 d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020A90  83 c4 04                 add     esp, 4
  020A93  83 7a 0c 00              cmp     dword ptr [edx+0Ch], 0
  020A97  75 16                    jnz     short loc_20AAF
  020A99  8b 42 10                 mov     eax, [edx+10h]
  020A9C  83 78 0c 00              cmp     dword ptr [eax+0Ch], 0
  020AA0  75 0d                    jnz     short loc_20AAF
  020AA2  68 a0 1b 04 00           push    (offset aLoerrorTwoCons+3); "ERROR: two consecutive free blocks\n"
  020AA7  e8 78 d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020AAC  83 c4 04                 add     esp, 4
  020AAF  8b 52 10                 mov     edx, [edx+10h]
  020AB2  eb 82                    jmp     short loc_20A36
  020AB4  53                       push    ebx
  020AB5  68 c4 1b 04 00           push    offset aTotalSizeOfBlo; "Total Size of blocks = %ld\n"
  020ABA  e8 65 d2 ff ff           call    SoftwareError_; P:\LIBMACT\file_lib.c
  020ABF  83 c4 08                 add     esp, 8
  020AC2  8b 1c 24                 mov     ebx, [esp+18h+var_18]
  020AC5  43                       inc     ebx
  020AC6  89 1c 24                 mov     [esp+18h+var_18], ebx
  020AC9  83 fb 08                 cmp     ebx, 8
  020ACC  0f 8c 0f ff ff ff        jl      loc_209E1
  020AD2  83 c4 04                 add     esp, 4
  020AD5  5d                       pop     ebp
  020AD6  5f                       pop     edi
  020AD7  5e                       pop     esi
  020AD8  59                       pop     ecx
  020AD9  5b                       pop     ebx
  020ADA  c3                       retn
  020ADB  90                       nop

Z_CheckHeap_:  ; 20ADC
  020ADC  53                       push    ebx
  020ADD  51                       push    ecx
  020ADE  52                       push    edx
  020ADF  56                       push    esi
  020AE0  57                       push    edi
  020AE1  55                       push    ebp
  020AE2  31 c9                    xor     ecx, ecx
  020AE4  bf e0 1b 04 00           mov     edi, offset aZCheckheapBloc; "Z_CheckHeap: block size does not touch "...
  020AE9  31 f6                    xor     esi, esi
  020AEB  89 c8                    mov     eax, ecx
  020AED  e8 ce f8 ff ff           call    Z_GetZonePtr_; P:\LIBMACT\zone.c
  020AF2  85 c0                    test    eax, eax
  020AF4  0f 84 7b 00 00 00        jz      loc_20B75
  020AFA  8b 50 14                 mov     edx, [eax+14h]
  020AFD  8d 58 04                 lea     ebx, [eax+4]
  020B00  3b 5a 10                 cmp     ebx, [edx+10h]
  020B03  0f 84 6c 00 00 00        jz      loc_20B75
  020B09  8b 42 08                 mov     eax, [edx+8]
  020B0C  8b 6a 10                 mov     ebp, [edx+10h]
  020B0F  01 d0                    add     eax, edx
  020B11  39 e8                    cmp     eax, ebp
  020B13  74 09                    jz      short loc_20B1E
  020B15  57                       push    edi
  020B16  e8 19 b1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020B1B  83 c4 04                 add     esp, 4
  020B1E  8b 42 10                 mov     eax, [edx+10h]
  020B21  3b 50 14                 cmp     edx, [eax+14h]
  020B24  74 0d                    jz      short loc_20B33
  020B26  68 18 1c 04 00           push    (offset aZCheckheapNext+1); "Z_CheckHeap: next block doesn't have pr"...
  020B2B  e8 04 b1 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020B30  83 c4 04                 add     esp, 4
  020B33  3b 72 0c                 cmp     esi, [edx+0Ch]
  020B36  75 15                    jnz     short loc_20B4D
  020B38  8b 42 10                 mov     eax, [edx+10h]
  020B3B  3b 70 0c                 cmp     esi, [eax+0Ch]
  020B3E  75 0d                    jnz     short loc_20B4D
  020B40  68 50 1c 04 00           push    (offset aZCheckheapTwoC+1); "Z_CheckHeap: two consecutive free block"...
  020B45  e8 ea b0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020B4A  83 c4 04                 add     esp, 4
  020B4D  66 3b 72 06              cmp     si, [edx+6]
  020B51  7d 1a                    jge     short loc_20B6D
  020B53  3b 72 0c                 cmp     esi, [edx+0Ch]
  020B56  73 15                    jnb     short loc_20B6D
  020B58  81 3a 4d 3c 2b 1a        cmp     dword ptr [edx], 1A2B3C4Dh
  020B5E  74 0d                    jz      short loc_20B6D
  020B60  68 7c 1c 04 00           push    (offset aLZCheckheapCor+2); "Z_CheckHeap: Corrupted pretag\n"
  020B65  e8 ca b0 ff ff           call    Error_; P:\LIBMACT\util_lib.c
  020B6A  83 c4 04                 add     esp, 4
  020B6D  8b 52 10                 mov     edx, [edx+10h]
  020B70  3b 5a 10                 cmp     ebx, [edx+10h]
  020B73  75 94                    jnz     short loc_20B09
  020B75  41                       inc     ecx
  020B76  83 f9 08                 cmp     ecx, 8
  020B79  0f 8c 6c ff ff ff        jl      loc_20AEB
  020B7F  5d                       pop     ebp
  020B80  5f                       pop     edi
  020B81  5e                       pop     esi
  020B82  5a                       pop     edx
  020B83  59                       pop     ecx
  020B84  5b                       pop     ebx
  020B85  c3                       retn
  020B86  00 00 00 00 00 00 00 00 00 00 align 10h
