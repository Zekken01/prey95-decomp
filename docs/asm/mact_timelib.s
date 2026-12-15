
I_Time_:  ; 20B90
  020B90  53                       push    ebx
  020B91  52                       push    edx
  020B92  83 ec 04                 sub     esp, 4
  020B95  89 e0                    mov     eax, esp
  020B97  e8 d3 33 00 00           call    _dos_gettime_; gtime386
  020B9C  31 c0                    xor     eax, eax
  020B9E  8a 04 24                 mov     al, [esp+0Ch+var_C]
  020BA1  69 d0 80 ee 36 00        imul    edx, eax, 36EE80h
  020BA7  31 db                    xor     ebx, ebx
  020BA9  8a 5c 24 01              mov     bl, [esp+0Ch+var_B]
  020BAD  89 d8                    mov     eax, ebx
  020BAF  c1 e0 05                 shl     eax, 5
  020BB2  29 d8                    sub     eax, ebx
  020BB4  c1 e0 02                 shl     eax, 2
  020BB7  01 d8                    add     eax, ebx
  020BB9  c1 e0 05                 shl     eax, 5
  020BBC  89 c3                    mov     ebx, eax
  020BBE  c1 e0 04                 shl     eax, 4
  020BC1  29 d8                    sub     eax, ebx
  020BC3  31 db                    xor     ebx, ebx
  020BC5  8a 5c 24 02              mov     bl, [esp+0Ch+var_A]
  020BC9  01 c2                    add     edx, eax
  020BCB  89 d8                    mov     eax, ebx
  020BCD  c1 e0 05                 shl     eax, 5
  020BD0  29 d8                    sub     eax, ebx
  020BD2  c1 e0 02                 shl     eax, 2
  020BD5  01 d8                    add     eax, ebx
  020BD7  31 db                    xor     ebx, ebx
  020BD9  c1 e0 03                 shl     eax, 3
  020BDC  8a 5c 24 03              mov     bl, [esp+0Ch+var_9]
  020BE0  01 c2                    add     edx, eax
  020BE2  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  020BE9  01 d8                    add     eax, ebx
  020BEB  01 c0                    add     eax, eax
  020BED  01 d0                    add     eax, edx
  020BEF  83 c4 04                 add     esp, 4
  020BF2  5a                       pop     edx
  020BF3  5b                       pop     ebx
  020BF4  c3                       retn
  020BF5  8d 40 00                 lea     eax, [eax+0]

TIMELIB_StartTiming_:  ; 20BF8
  020BF8  53                       push    ebx
  020BF9  52                       push    edx
  020BFA  83 ec 04                 sub     esp, 4
  020BFD  89 e0                    mov     eax, esp
  020BFF  e8 6b 33 00 00           call    _dos_gettime_; gtime386
  020C04  31 c0                    xor     eax, eax
  020C06  8a 04 24                 mov     al, [esp+0Ch+var_C]
  020C09  69 d0 80 ee 36 00        imul    edx, eax, 36EE80h
  020C0F  31 db                    xor     ebx, ebx
  020C11  8a 5c 24 01              mov     bl, [esp+0Ch+var_B]
  020C15  89 d8                    mov     eax, ebx
  020C17  c1 e0 05                 shl     eax, 5
  020C1A  29 d8                    sub     eax, ebx
  020C1C  c1 e0 02                 shl     eax, 2
  020C1F  01 d8                    add     eax, ebx
  020C21  c1 e0 05                 shl     eax, 5
  020C24  89 c3                    mov     ebx, eax
  020C26  c1 e0 04                 shl     eax, 4
  020C29  29 d8                    sub     eax, ebx
  020C2B  31 db                    xor     ebx, ebx
  020C2D  8a 5c 24 02              mov     bl, [esp+0Ch+var_A]
  020C31  01 c2                    add     edx, eax
  020C33  89 d8                    mov     eax, ebx
  020C35  c1 e0 05                 shl     eax, 5
  020C38  29 d8                    sub     eax, ebx
  020C3A  c1 e0 02                 shl     eax, 2
  020C3D  01 d8                    add     eax, ebx
  020C3F  31 db                    xor     ebx, ebx
  020C41  c1 e0 03                 shl     eax, 3
  020C44  8a 5c 24 03              mov     bl, [esp+0Ch+var_9]
  020C48  01 c2                    add     edx, eax
  020C4A  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  020C51  01 d8                    add     eax, ebx
  020C53  01 c0                    add     eax, eax
  020C55  01 c2                    add     edx, eax
  020C57  89 15 e4 48 0e 00        mov     _starttics, edx; P:\LIBMACT\timelib.c
  020C5D  83 c4 04                 add     esp, 4
  020C60  5a                       pop     edx
  020C61  5b                       pop     ebx
  020C62  c3                       retn
  020C63  90                       nop

TIMELIB_StopTiming_:  ; 20C64
  020C64  53                       push    ebx
  020C65  52                       push    edx
  020C66  83 ec 04                 sub     esp, 4
  020C69  89 e0                    mov     eax, esp
  020C6B  e8 ff 32 00 00           call    _dos_gettime_; gtime386
  020C70  31 c0                    xor     eax, eax
  020C72  8a 04 24                 mov     al, [esp+0Ch+var_C]
  020C75  69 d0 80 ee 36 00        imul    edx, eax, 36EE80h
  020C7B  31 db                    xor     ebx, ebx
  020C7D  8a 5c 24 01              mov     bl, [esp+0Ch+var_B]
  020C81  89 d8                    mov     eax, ebx
  020C83  c1 e0 05                 shl     eax, 5
  020C86  29 d8                    sub     eax, ebx
  020C88  c1 e0 02                 shl     eax, 2
  020C8B  01 d8                    add     eax, ebx
  020C8D  c1 e0 05                 shl     eax, 5
  020C90  89 c3                    mov     ebx, eax
  020C92  c1 e0 04                 shl     eax, 4
  020C95  29 d8                    sub     eax, ebx
  020C97  31 db                    xor     ebx, ebx
  020C99  8a 5c 24 02              mov     bl, [esp+0Ch+var_A]
  020C9D  01 c2                    add     edx, eax
  020C9F  89 d8                    mov     eax, ebx
  020CA1  c1 e0 05                 shl     eax, 5
  020CA4  29 d8                    sub     eax, ebx
  020CA6  c1 e0 02                 shl     eax, 2
  020CA9  01 d8                    add     eax, ebx
  020CAB  31 db                    xor     ebx, ebx
  020CAD  c1 e0 03                 shl     eax, 3
  020CB0  8a 5c 24 03              mov     bl, [esp+0Ch+var_9]
  020CB4  01 c2                    add     edx, eax
  020CB6  8d 04 9d 00 00 00 00     lea     eax, ds:0[ebx*4]
  020CBD  01 d8                    add     eax, ebx
  020CBF  01 c0                    add     eax, eax
  020CC1  01 c2                    add     edx, eax
  020CC3  8b 1d e4 48 0e 00        mov     ebx, _starttics; P:\LIBMACT\timelib.c
  020CC9  89 d0                    mov     eax, edx
  020CCB  89 15 e0 48 0e 00        mov     _stoptics, edx; P:\LIBMACT\timelib.c
  020CD1  29 d8                    sub     eax, ebx
  020CD3  83 c4 04                 add     esp, 4
  020CD6  5a                       pop     edx
  020CD7  5b                       pop     ebx
  020CD8  c3                       retn
  020CD9  00 00 00 00 00 00 00     align 10h
