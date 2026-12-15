
IncrementCounter_:  ; 20CE0
  020CE0  8b 40 0c                 mov     eax, [eax+0Ch]
  020CE3  ff 00                    inc     dword ptr [eax]
  020CE5  c3                       retn
  020CE6  8b c0                    mov     eax, eax

TIME_AddTimer_:  ; 20CE8
  020CE8  53                       push    ebx
  020CE9  51                       push    ecx
  020CEA  56                       push    esi
  020CEB  57                       push    edi
  020CEC  55                       push    ebp
  020CED  89 c7                    mov     edi, eax
  020CEF  89 d1                    mov     ecx, edx
  020CF1  83 3d 6c 2d 04 00 00     cmp     _TimeStarted, 0; P:\LIBMACT\time_dos.c
  020CF8  75 1c                    jnz     short loc_20D16
  020CFA  31 c0                    xor     eax, eax
  020CFC  83 c0 08                 add     eax, 8
  020CFF  31 db                    xor     ebx, ebx
  020D01  89 98 ec 48 0e 00        mov     dword_E48EC[eax], ebx
  020D07  83 f8 50                 cmp     eax, 50h ; 'P'
  020D0A  75 f0                    jnz     short loc_20CFC
  020D0C  c7 05 6c 2d 04 00 01 00 00 00 mov     _TimeStarted, 1; P:\LIBMACT\time_dos.c
  020D16  be ff ff ff ff           mov     esi, 0FFFFFFFFh
  020D1B  8b 2d f4 48 0e 00        mov     ebp, dword_E48F4
  020D21  31 d2                    xor     edx, edx
  020D23  31 c0                    xor     eax, eax
  020D25  85 ed                    test    ebp, ebp
  020D27  75 04                    jnz     short loc_20D2D
  020D29  89 d6                    mov     esi, edx
  020D2B  eb 14                    jmp     short loc_20D41
  020D2D  83 c0 08                 add     eax, 8
  020D30  42                       inc     edx
  020D31  83 f8 50                 cmp     eax, 50h ; 'P'
  020D34  7d 0b                    jge     short loc_20D41
  020D36  83 b8 f4 48 0e 00 00     cmp     dword_E48F4[eax], 0
  020D3D  74 ea                    jz      short loc_20D29
  020D3F  eb ec                    jmp     short loc_20D2D
  020D41  83 fe ff                 cmp     esi, 0FFFFFFFFh
  020D44  74 26                    jz      short loc_20D6C
  020D46  bd 01 00 00 00           mov     ebp, 1
  020D4B  b8 e0 0c 02 00           mov     eax, offset IncrementCounter_; P:\LIBMACT\time_dos.c
  020D50  89 fa                    mov     edx, edi
  020D52  89 eb                    mov     ebx, ebp
  020D54  89 2c f5 f4 48 0e 00     mov     dword_E48F4[esi*8], ebp
  020D5B  e8 98 34 00 00           call    TS_ScheduleTask_; P:\LIBMACT\task_man.c
  020D60  89 04 f5 f0 48 0e 00     mov     _Timer_0[esi*8], eax; P:\LIBMACT\time_dos.c
  020D67  e8 44 36 00 00           call    TS_Dispatch_; P:\LIBMACT\task_man.c
  020D6C  89 f0                    mov     eax, esi
  020D6E  5d                       pop     ebp
  020D6F  5f                       pop     edi
  020D70  5e                       pop     esi
  020D71  59                       pop     ecx
  020D72  5b                       pop     ebx
  020D73  c3                       retn

TIME_RemoveTimer_:  ; 20D74
  020D74  51                       push    ecx
  020D75  52                       push    edx
  020D76  85 c0                    test    eax, eax
  020D78  7c 47                    jl      short loc_20DC1
  020D7A  83 f8 0a                 cmp     eax, 0Ah
  020D7D  7d 42                    jge     short loc_20DC1
  020D7F  8d 14 c5 00 00 00 00     lea     edx, ds:0[eax*8]
  020D86  83 ba f4 48 0e 00 00     cmp     dword_E48F4[edx], 0
  020D8D  74 32                    jz      short loc_20DC1
  020D8F  8b 82 f0 48 0e 00        mov     eax, _Timer_0[edx]; P:\LIBMACT\time_dos.c
  020D95  e8 a6 35 00 00           call    TS_Terminate_; P:\LIBMACT\task_man.c
  020D9A  31 c9                    xor     ecx, ecx
  020D9C  31 c0                    xor     eax, eax
  020D9E  89 8a f4 48 0e 00        mov     dword_E48F4[edx], ecx
  020DA4  31 d2                    xor     edx, edx
  020DA6  83 b8 f4 48 0e 00 00     cmp     dword_E48F4[eax], 0
  020DAD  74 01                    jz      short loc_20DB0
  020DAF  42                       inc     edx
  020DB0  83 c0 08                 add     eax, 8
  020DB3  83 f8 50                 cmp     eax, 50h ; 'P'
  020DB6  75 ee                    jnz     short loc_20DA6
  020DB8  85 d2                    test    edx, edx
  020DBA  75 05                    jnz     short loc_20DC1
  020DBC  e8 cf 33 00 00           call    TS_Shutdown_; P:\LIBMACT\task_man.c
  020DC1  5a                       pop     edx
  020DC2  59                       pop     ecx
  020DC3  c3                       retn
