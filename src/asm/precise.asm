; precise.asm - switch the x87 precision control between 64-bit and 24-bit mantissa.
        .386p
        .387
        .model flat

        public  PRECISION_High_
        public  PRECISION_Low_

_DATA   segment dword public use32 'DATA'
cw      dd      0
_DATA   ends

_SMCTEXT segment para public use32 'SMC'
        assume  cs:_SMCTEXT, ds:FLAT

PRECISION_High_ proc near
        fclex
        fstcw   word ptr cw
        and     word ptr cw, 0FCFFh
        or      word ptr cw, 0300h
        fldcw   word ptr cw
        ret
PRECISION_High_ endp

PRECISION_Low_ proc near
        fclex
        fstcw   word ptr cw
        and     word ptr cw, 0FCFFh
        fldcw   word ptr cw
        ret
PRECISION_Low_ endp

_SMCTEXT ends
        end
