; joystick.asm - read the analog game port at 201h.
        .386p
        .model flat

        public  _Joy_xb, _Joy_yb, _Joy_xs, _Joy_ys, _Joy_x, _Joy_y
        public  JoyStick_Vals_

_DATA   segment dword public use32 'DATA'
_Joy_xb db      0
_Joy_yb db      0
_Joy_xs db      0
_Joy_ys db      0
_Joy_x  dw      0
_Joy_y  dw      0
_DATA   ends

_TEXT   segment dword public use32 'CODE'
        assume  cs:_TEXT, ds:FLAT

JoyStick_Vals_ proc near
        pushf
        push    ebp
        cli
        mov     dx, 201h
        in      al, dx
        out     dx, al
        mov     ah, _Joy_xb
        mov     ch, _Joy_yb
        xor     si, si
        xor     di, di
        xor     bh, bh
        mov     ebp, 5000
readloop:
        in      al, dx
        dec     ebp
        jz      done
        mov     bl, al
        and     bl, ah
        add     si, bx
        mov     cl, bl
        mov     bl, al
        and     bl, ch
        add     di, bx
        add     cl, bl
        jnz     readloop
done:
        mov     cl, _Joy_xs
        shr     si, cl
        mov     cl, _Joy_ys
        shr     di, cl
        mov     _Joy_x, si
        mov     _Joy_y, di
        pop     ebp
        popf
        ret
JoyStick_Vals_ endp

_TEXT   ends
        end
