
TS_FreeTaskList_:  ; 23F90
  023F90  53                       push    ebx
  023F91  51                       push    ecx
  023F92  52                       push    edx
  023F93  9c                       pushf
  023F94  58                       pop     eax
  023F95  fa                       cli
  023F96  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  023F9C  89 c3                    mov     ebx, eax
  023F9E  8b 02                    mov     eax, [edx]
  023FA0  39 d0                    cmp     eax, edx
  023FA2  74 13                    jz      short loc_23FB7
  023FA4  8b 10                    mov     edx, [eax]
  023FA6  e8 f1 7f ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  023FAB  8b 0d 24 30 04 00        mov     ecx, _TaskList; P:\LIBMACT\task_man.c
  023FB1  89 d0                    mov     eax, edx
  023FB3  39 ca                    cmp     edx, ecx
  023FB5  75 ed                    jnz     short loc_23FA4
  023FB7  a1 24 30 04 00           mov     eax, _TaskList; P:\LIBMACT\task_man.c
  023FBC  89 00                    mov     [eax], eax
  023FBE  89 40 04                 mov     [eax+4], eax
  023FC1  89 d8                    mov     eax, ebx
  023FC3  50                       push    eax
  023FC4  9d                       popf
  023FC5  5a                       pop     edx
  023FC6  59                       pop     ecx
  023FC7  5b                       pop     ebx
  023FC8  c3                       retn
  023FC9  8d 40 00                 lea     eax, [eax+0]

TS_SetClockSpeed_:  ; 23FCC
  023FCC  53                       push    ebx
  023FCD  52                       push    edx
  023FCE  89 c2                    mov     edx, eax
  023FD0  9c                       pushf
  023FD1  58                       pop     eax
  023FD2  fa                       cli
  023FD3  89 c3                    mov     ebx, eax
  023FD5  85 d2                    test    edx, edx
  023FD7  7e 10                    jle     short loc_23FE9
  023FD9  81 fa 00 00 01 00        cmp     edx, offset sub_10000
  023FDF  7d 08                    jge     short loc_23FE9
  023FE1  89 15 28 30 04 00        mov     _TaskServiceRate, edx; P:\LIBMACT\task_man.c
  023FE7  eb 0a                    jmp     short loc_23FF3
  023FE9  c7 05 28 30 04 00 00 00 01 00 mov     _TaskServiceRate, offset sub_10000; P:\LIBMACT\task_man.c
  023FF3  b0 36                    mov     al, 36h ; '6'
  023FF5  ba 43 00 00 00           mov     edx, 43h ; 'C'
  023FFA  ee                       out     dx, al; Timer 8253-5 (AT: 8254.2).
  023FFB  a1 28 30 04 00           mov     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  024000  ba 40 00 00 00           mov     edx, 40h ; '@'
  024005  ee                       out     dx, al; Timer 8253-5 (AT: 8254.2).
  024006  a1 28 30 04 00           mov     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  02400B  c1 f8 08                 sar     eax, 8
  02400E  ee                       out     dx, al; Timer 8253-5 (AT: 8254.2).
  02400F  89 d8                    mov     eax, ebx
  024011  50                       push    eax
  024012  9d                       popf
  024013  5a                       pop     edx
  024014  5b                       pop     ebx
  024015  c3                       retn
  024016  8b c0                    mov     eax, eax

TS_SetTimer_:  ; 24018
  024018  53                       push    ebx
  024019  52                       push    edx
  02401A  89 c3                    mov     ebx, eax
  02401C  b8 5e 30 12 00           mov     eax, 12305Eh
  024021  89 c2                    mov     edx, eax
  024023  c1 fa 1f                 sar     edx, 1Fh
  024026  f7 fb                    idiv    ebx
  024028  89 c2                    mov     edx, eax
  02402A  3b 05 28 30 04 00        cmp     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  024030  7d 05                    jge     short loc_24037
  024032  e8 95 ff ff ff           call    TS_SetClockSpeed_; P:\LIBMACT\task_man.c
  024037  89 d0                    mov     eax, edx
  024039  5a                       pop     edx
  02403A  5b                       pop     ebx
  02403B  c3                       retn

TS_SetTimerToMaxTaskRate_:  ; 2403C
  02403C  53                       push    ebx
  02403D  52                       push    edx
  02403E  56                       push    esi
  02403F  57                       push    edi
  024040  8b 1d 24 30 04 00        mov     ebx, _TaskList; P:\LIBMACT\task_man.c
  024046  9c                       pushf
  024047  58                       pop     eax
  024048  fa                       cli
  024049  8b 1d 24 30 04 00        mov     ebx, _TaskList; P:\LIBMACT\task_man.c
  02404F  89 c6                    mov     esi, eax
  024051  8b 03                    mov     eax, [ebx]
  024053  ba 00 00 01 00           mov     edx, offset sub_10000
  024058  39 d8                    cmp     eax, ebx
  02405A  74 0f                    jz      short loc_2406B
  02405C  8b 78 10                 mov     edi, [eax+10h]
  02405F  39 fa                    cmp     edx, edi
  024061  7e 02                    jle     short loc_24065
  024063  89 fa                    mov     edx, edi
  024065  8b 00                    mov     eax, [eax]
  024067  39 d8                    cmp     eax, ebx
  024069  75 f1                    jnz     short loc_2405C
  02406B  89 1d 24 30 04 00        mov     _TaskList, ebx; P:\LIBMACT\task_man.c
  024071  3b 15 28 30 04 00        cmp     edx, _TaskServiceRate; P:\LIBMACT\task_man.c
  024077  74 07                    jz      short loc_24080
  024079  89 d0                    mov     eax, edx
  02407B  e8 4c ff ff ff           call    TS_SetClockSpeed_; P:\LIBMACT\task_man.c
  024080  89 f0                    mov     eax, esi
  024082  50                       push    eax
  024083  9d                       popf
  024084  8b 1d 24 30 04 00        mov     ebx, _TaskList; P:\LIBMACT\task_man.c
  02408A  5f                       pop     edi
  02408B  5e                       pop     esi
  02408C  5a                       pop     edx
  02408D  5b                       pop     ebx
  02408E  c3                       retn
  02408F  90                       nop

TS_ServiceSchedule_:  ; 24090
  024090  60                       pusha
  024091  1e                       push    ds
  024092  06                       push    es
  024093  0f a0                    push    fs
  024095  0f a8                    push    gs
  024097  89 e5                    mov     ebp, esp
  024099  fc                       cld
  02409A  e8 f1 cf ff ff           call    __GETDS
  02409F  c7 05 34 30 04 00 01 00 00 00 mov     _TS_InInterrupt, 1; P:\LIBMACT\task_man.c
  0240A9  a1 24 30 04 00           mov     eax, _TaskList; P:\LIBMACT\task_man.c
  0240AE  8b 10                    mov     edx, [eax]
  0240B0  39 c2                    cmp     edx, eax
  0240B2  74 2f                    jz      short loc_240E3
  0240B4  8b 42 1c                 mov     eax, [edx+1Ch]
  0240B7  8b 1a                    mov     ebx, [edx]
  0240B9  85 c0                    test    eax, eax
  0240BB  74 1a                    jz      short loc_240D7
  0240BD  a1 28 30 04 00           mov     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  0240C2  01 42 14                 add     [edx+14h], eax
  0240C5  8b 42 14                 mov     eax, [edx+14h]
  0240C8  8b 72 10                 mov     esi, [edx+10h]
  0240CB  39 f0                    cmp     eax, esi
  0240CD  7c 08                    jl      short loc_240D7
  0240CF  29 72 14                 sub     [edx+14h], esi
  0240D2  89 d0                    mov     eax, edx
  0240D4  ff 52 08                 call    dword ptr [edx+8]
  0240D7  8b 0d 24 30 04 00        mov     ecx, _TaskList; P:\LIBMACT\task_man.c
  0240DD  89 da                    mov     edx, ebx
  0240DF  39 cb                    cmp     ebx, ecx
  0240E1  75 d1                    jnz     short loc_240B4
  0240E3  a1 28 30 04 00           mov     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  0240E8  01 05 2c 30 04 00        add     _TaskServiceCount, eax; P:\LIBMACT\task_man.c
  0240EE  81 3d 2c 30 04 00 ff ff 00 00 cmp     _TaskServiceCount, 0FFFFh; P:\LIBMACT\task_man.c
  0240F8  7e 1b                    jle     short loc_24115
  0240FA  81 25 2c 30 04 00 ff ff 00 00 and     _TaskServiceCount, 0FFFFh; P:\LIBMACT\task_man.c
  024104  66 8b 15 d8 49 0e 00     mov     dx, word_E49D8
  02410B  a1 d4 49 0e 00           mov     eax, _OldInt8; P:\LIBMACT\task_man.c
  024110  e8 9d 28 00 00           call    near ptr _chain_intr_; chint386
  024115  b0 20                    mov     al, 20h ; ' '
  024117  ba 20 00 00 00           mov     edx, 20h ; ' '
  02411C  31 ed                    xor     ebp, ebp
  02411E  ee                       out     dx, al; Interrupt controller, 8259A.
  02411F  89 2d 34 30 04 00        mov     _TS_InInterrupt, ebp; P:\LIBMACT\task_man.c
  024125  0f a9                    pop     gs
  024127  0f a1                    pop     fs
  024129  07                       pop     es
  02412A  1f                       pop     ds
  02412B  61                       popa
  02412C  cf                       iret
  02412D  8d 40 00                 lea     eax, [eax+0]

TS_Startup_:  ; 24130
  024130  53                       push    ebx
  024131  51                       push    ecx
  024132  52                       push    edx
  024133  80 3d 30 30 04 00 00     cmp     _TS_Installed, 0; P:\LIBMACT\task_man.c
  02413A  75 4c                    jnz     short loc_24188
  02413C  a1 24 30 04 00           mov     eax, _TaskList; P:\LIBMACT\task_man.c
  024141  89 00                    mov     [eax], eax
  024143  ba 00 00 01 00           mov     edx, offset sub_10000
  024148  89 40 04                 mov     [eax+4], eax
  02414B  89 15 28 30 04 00        mov     _TaskServiceRate, edx; P:\LIBMACT\task_man.c
  024151  31 db                    xor     ebx, ebx
  024153  89 1d 2c 30 04 00        mov     _TaskServiceCount, ebx; P:\LIBMACT\task_man.c
  024159  b8 08 00 00 00           mov     eax, 8
  02415E  bb 90 40 02 00           mov     ebx, offset TS_ServiceSchedule_; P:\LIBMACT\task_man.c
  024163  e8 a8 ec ff ff           call    _dos_getvect_; d_getvec
  024168  8c c9                    mov     ecx, cs
  02416A  66 89 15 d8 49 0e 00     mov     word_E49D8, dx
  024171  a3 d4 49 0e 00           mov     _OldInt8, eax; P:\LIBMACT\task_man.c
  024176  b8 08 00 00 00           mov     eax, 8
  02417B  b2 01                    mov     dl, 1
  02417D  e8 c2 ec ff ff           call    _dos_setvect_; d_setvec
  024182  88 15 30 30 04 00        mov     _TS_Installed, dl; P:\LIBMACT\task_man.c
  024188  31 c0                    xor     eax, eax
  02418A  5a                       pop     edx
  02418B  59                       pop     ecx
  02418C  5b                       pop     ebx
  02418D  c3                       retn
  02418E  8b c0                    mov     eax, eax

TS_Shutdown_:  ; 24190
  024190  53                       push    ebx
  024191  51                       push    ecx
  024192  52                       push    edx
  024193  80 3d 30 30 04 00 00     cmp     _TS_Installed, 0; P:\LIBMACT\task_man.c
  02419A  74 58                    jz      short loc_241F4
  02419C  9c                       pushf
  02419D  58                       pop     eax
  02419E  fa                       cli
  02419F  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  0241A5  89 c3                    mov     ebx, eax
  0241A7  8b 02                    mov     eax, [edx]
  0241A9  39 d0                    cmp     eax, edx
  0241AB  74 13                    jz      short loc_241C0
  0241AD  8b 10                    mov     edx, [eax]
  0241AF  e8 e8 7d ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  0241B4  8b 0d 24 30 04 00        mov     ecx, _TaskList; P:\LIBMACT\task_man.c
  0241BA  89 d0                    mov     eax, edx
  0241BC  39 ca                    cmp     edx, ecx
  0241BE  75 ed                    jnz     short loc_241AD
  0241C0  a1 24 30 04 00           mov     eax, _TaskList; P:\LIBMACT\task_man.c
  0241C5  89 00                    mov     [eax], eax
  0241C7  89 40 04                 mov     [eax+4], eax
  0241CA  89 d8                    mov     eax, ebx
  0241CC  50                       push    eax
  0241CD  9d                       popf
  0241CE  31 c0                    xor     eax, eax
  0241D0  e8 f7 fd ff ff           call    TS_SetClockSpeed_; P:\LIBMACT\task_man.c
  0241D5  b8 08 00 00 00           mov     eax, 8
  0241DA  66 8b 0d d8 49 0e 00     mov     cx, word_E49D8
  0241E1  8b 1d d4 49 0e 00        mov     ebx, _OldInt8; P:\LIBMACT\task_man.c
  0241E7  30 d2                    xor     dl, dl
  0241E9  e8 56 ec ff ff           call    _dos_setvect_; d_setvec
  0241EE  88 15 30 30 04 00        mov     _TS_Installed, dl; P:\LIBMACT\task_man.c
  0241F4  5a                       pop     edx
  0241F5  59                       pop     ecx
  0241F6  5b                       pop     ebx
  0241F7  c3                       retn

TS_ScheduleTask_:  ; 241F8
  0241F8  56                       push    esi
  0241F9  57                       push    edi
  0241FA  55                       push    ebp
  0241FB  83 ec 0c                 sub     esp, 0Ch
  0241FE  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  024204  89 c5                    mov     ebp, eax
  024206  89 54 24 08              mov     [esp+18h+var_10], edx
  02420A  89 1c 24                 mov     [esp+18h+var_18], ebx
  02420D  89 4c 24 04              mov     [esp+18h+var_14], ecx
  024211  b8 20 00 00 00           mov     eax, 20h ; ' '
  024216  e8 39 7d ff ff           call    SafeMalloc_; P:\LIBMACT\util_lib.c
  02421B  89 c7                    mov     edi, eax
  02421D  85 c0                    test    eax, eax
  02421F  0f 84 d4 00 00 00        jz      loc_242F9
  024225  8a 25 30 30 04 00        mov     ah, _TS_Installed; P:\LIBMACT\task_man.c
  02422B  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  024231  84 e4                    test    ah, ah
  024233  75 4f                    jnz     short loc_24284
  024235  75 4d                    jnz     short loc_24284
  024237  89 36                    mov     [esi], esi
  024239  ba 00 00 01 00           mov     edx, offset sub_10000
  02423E  89 76 04                 mov     [esi+4], esi
  024241  89 15 28 30 04 00        mov     _TaskServiceRate, edx; P:\LIBMACT\task_man.c
  024247  31 db                    xor     ebx, ebx
  024249  89 1d 2c 30 04 00        mov     _TaskServiceCount, ebx; P:\LIBMACT\task_man.c
  02424F  b8 08 00 00 00           mov     eax, 8
  024254  bb 90 40 02 00           mov     ebx, offset TS_ServiceSchedule_; P:\LIBMACT\task_man.c
  024259  e8 b2 eb ff ff           call    _dos_getvect_; d_getvec
  02425E  8c c9                    mov     ecx, cs
  024260  66 89 15 d8 49 0e 00     mov     word_E49D8, dx
  024267  a3 d4 49 0e 00           mov     _OldInt8, eax; P:\LIBMACT\task_man.c
  02426C  b8 08 00 00 00           mov     eax, 8
  024271  b6 01                    mov     dh, 1
  024273  e8 cc eb ff ff           call    _dos_setvect_; d_setvec
  024278  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  02427E  88 35 30 30 04 00        mov     _TS_Installed, dh; P:\LIBMACT\task_man.c
  024284  8b 44 24 04              mov     eax, [esp+18h+var_14]
  024288  89 47 0c                 mov     [edi+0Ch], eax
  02428B  b8 5e 30 12 00           mov     eax, 12305Eh
  024290  89 c2                    mov     edx, eax
  024292  8b 4c 24 08              mov     ecx, [esp+18h+var_10]
  024296  c1 fa 1f                 sar     edx, 1Fh
  024299  f7 f9                    idiv    ecx
  02429B  89 35 24 30 04 00        mov     _TaskList, esi; P:\LIBMACT\task_man.c
  0242A1  89 6f 08                 mov     [edi+8], ebp
  0242A4  89 c2                    mov     edx, eax
  0242A6  3b 05 28 30 04 00        cmp     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  0242AC  7d 05                    jge     short loc_242B3
  0242AE  e8 19 fd ff ff           call    TS_SetClockSpeed_; P:\LIBMACT\task_man.c
  0242B3  89 57 10                 mov     [edi+10h], edx
  0242B6  c7 47 14 00 00 00 00     mov     dword ptr [edi+14h], 0
  0242BD  8b 04 24                 mov     eax, [esp+18h+var_18]
  0242C0  c7 47 1c 00 00 00 00     mov     dword ptr [edi+1Ch], 0
  0242C7  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  0242CD  89 47 18                 mov     [edi+18h], eax
  0242D0  8b 06                    mov     eax, [esi]
  0242D2  89 fb                    mov     ebx, edi
  0242D4  39 f0                    cmp     eax, esi
  0242D6  74 0e                    jz      short loc_242E6
  0242D8  8b 53 18                 mov     edx, [ebx+18h]
  0242DB  3b 50 18                 cmp     edx, [eax+18h]
  0242DE  7e 06                    jle     short loc_242E6
  0242E0  8b 00                    mov     eax, [eax]
  0242E2  39 f0                    cmp     eax, esi
  0242E4  75 f2                    jnz     short loc_242D8
  0242E6  89 03                    mov     [ebx], eax
  0242E8  8b 50 04                 mov     edx, [eax+4]
  0242EB  89 53 04                 mov     [ebx+4], edx
  0242EE  89 1a                    mov     [edx], ebx
  0242F0  89 35 24 30 04 00        mov     _TaskList, esi; P:\LIBMACT\task_man.c
  0242F6  89 58 04                 mov     [eax+4], ebx
  0242F9  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  0242FF  89 f8                    mov     eax, edi
  024301  83 c4 0c                 add     esp, 0Ch
  024304  5d                       pop     ebp
  024305  5f                       pop     edi
  024306  5e                       pop     esi
  024307  c3                       retn

TS_AddTask_:  ; 24308
  024308  53                       push    ebx
  024309  51                       push    ecx
  02430A  52                       push    edx
  02430B  8b 0d 24 30 04 00        mov     ecx, _TaskList; P:\LIBMACT\task_man.c
  024311  89 c3                    mov     ebx, eax
  024313  8b 01                    mov     eax, [ecx]
  024315  39 c8                    cmp     eax, ecx
  024317  74 0e                    jz      short loc_24327
  024319  8b 53 18                 mov     edx, [ebx+18h]
  02431C  3b 50 18                 cmp     edx, [eax+18h]
  02431F  7e 06                    jle     short loc_24327
  024321  8b 00                    mov     eax, [eax]
  024323  39 c8                    cmp     eax, ecx
  024325  75 f2                    jnz     short loc_24319
  024327  89 03                    mov     [ebx], eax
  024329  8b 50 04                 mov     edx, [eax+4]
  02432C  89 53 04                 mov     [ebx+4], edx
  02432F  89 1a                    mov     [edx], ebx
  024331  89 58 04                 mov     [eax+4], ebx
  024334  89 0d 24 30 04 00        mov     _TaskList, ecx; P:\LIBMACT\task_man.c
  02433A  5a                       pop     edx
  02433B  59                       pop     ecx
  02433C  5b                       pop     ebx
  02433D  c3                       retn
  02433E  8b c0                    mov     eax, eax

TS_Terminate_:  ; 24340
  024340  53                       push    ebx
  024341  51                       push    ecx
  024342  52                       push    edx
  024343  56                       push    esi
  024344  89 c3                    mov     ebx, eax
  024346  9c                       pushf
  024347  58                       pop     eax
  024348  fa                       cli
  024349  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  02434F  89 c1                    mov     ecx, eax
  024351  8b 02                    mov     eax, [edx]
  024353  39 d0                    cmp     eax, edx
  024355  74 48                    jz      short loc_2439F
  024357  8b 35 24 30 04 00        mov     esi, _TaskList; P:\LIBMACT\task_man.c
  02435D  8b 10                    mov     edx, [eax]
  02435F  39 d8                    cmp     eax, ebx
  024361  75 36                    jnz     short loc_24399
  024363  8b 43 04                 mov     eax, [ebx+4]
  024366  8b 13                    mov     edx, [ebx]
  024368  89 10                    mov     [eax], edx
  02436A  8b 43 04                 mov     eax, [ebx+4]
  02436D  89 42 04                 mov     [edx+4], eax
  024370  89 1b                    mov     [ebx], ebx
  024372  89 5b 04                 mov     [ebx+4], ebx
  024375  c7 03 00 00 00 00        mov     dword ptr [ebx], 0
  02437B  89 d8                    mov     eax, ebx
  02437D  c7 43 04 00 00 00 00     mov     dword ptr [ebx+4], 0
  024384  e8 13 7c ff ff           call    SafeFree_; P:\LIBMACT\util_lib.c
  024389  e8 ae fc ff ff           call    TS_SetTimerToMaxTaskRate_; P:\LIBMACT\task_man.c
  02438E  89 c8                    mov     eax, ecx
  024390  50                       push    eax
  024391  9d                       popf
  024392  31 c0                    xor     eax, eax
  024394  5e                       pop     esi
  024395  5a                       pop     edx
  024396  59                       pop     ecx
  024397  5b                       pop     ebx
  024398  c3                       retn
  024399  89 d0                    mov     eax, edx
  02439B  39 f2                    cmp     edx, esi
  02439D  75 be                    jnz     short loc_2435D
  02439F  89 c8                    mov     eax, ecx
  0243A1  50                       push    eax
  0243A2  9d                       popf
  0243A3  b8 fe ff ff ff           mov     eax, 0FFFFFFFEh
  0243A8  5e                       pop     esi
  0243A9  5a                       pop     edx
  0243AA  59                       pop     ecx
  0243AB  5b                       pop     ebx
  0243AC  c3                       retn
  0243AD  8d 40 00                 lea     eax, [eax+0]

TS_Dispatch_:  ; 243B0
  0243B0  51                       push    ecx
  0243B1  52                       push    edx
  0243B2  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  0243B8  9c                       pushf
  0243B9  58                       pop     eax
  0243BA  fa                       cli
  0243BB  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  0243C1  89 c1                    mov     ecx, eax
  0243C3  8b 02                    mov     eax, [edx]
  0243C5  39 d0                    cmp     eax, edx
  0243C7  74 0d                    jz      short loc_243D6
  0243C9  c7 40 1c 01 00 00 00     mov     dword ptr [eax+1Ch], 1
  0243D0  8b 00                    mov     eax, [eax]
  0243D2  39 d0                    cmp     eax, edx
  0243D4  75 f3                    jnz     short loc_243C9
  0243D6  89 c8                    mov     eax, ecx
  0243D8  89 15 24 30 04 00        mov     _TaskList, edx; P:\LIBMACT\task_man.c
  0243DE  50                       push    eax
  0243DF  9d                       popf
  0243E0  8b 15 24 30 04 00        mov     edx, _TaskList; P:\LIBMACT\task_man.c
  0243E6  5a                       pop     edx
  0243E7  59                       pop     ecx
  0243E8  c3                       retn
  0243E9  8d 40 00                 lea     eax, [eax+0]

TS_SetTaskRate_:  ; 243EC
  0243EC  53                       push    ebx
  0243ED  51                       push    ecx
  0243EE  56                       push    esi
  0243EF  89 c3                    mov     ebx, eax
  0243F1  89 d1                    mov     ecx, edx
  0243F3  9c                       pushf
  0243F4  58                       pop     eax
  0243F5  fa                       cli
  0243F6  89 c6                    mov     esi, eax
  0243F8  b8 5e 30 12 00           mov     eax, 12305Eh
  0243FD  89 c2                    mov     edx, eax
  0243FF  c1 fa 1f                 sar     edx, 1Fh
  024402  f7 f9                    idiv    ecx
  024404  89 c2                    mov     edx, eax
  024406  3b 05 28 30 04 00        cmp     eax, _TaskServiceRate; P:\LIBMACT\task_man.c
  02440C  7d 05                    jge     short loc_24413
  02440E  e8 b9 fb ff ff           call    TS_SetClockSpeed_; P:\LIBMACT\task_man.c
  024413  89 53 10                 mov     [ebx+10h], edx
  024416  e8 21 fc ff ff           call    TS_SetTimerToMaxTaskRate_; P:\LIBMACT\task_man.c
  02441B  89 f0                    mov     eax, esi
  02441D  50                       push    eax
  02441E  9d                       popf
  02441F  5e                       pop     esi
  024420  59                       pop     ecx
  024421  5b                       pop     ebx
  024422  c3                       retn
