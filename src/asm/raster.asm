; raster.asm - self-modifying inner loops for block shading / surface building.
; The 12345678h immediates are patched by the Prep code before each run.
        .386p
        .model flat

        extrn   _RASTER_srcptr      : dword
        extrn   _RASTER_vlookup     : dword
        extrn   _RASTER_uand        : dword
        extrn   _RASTER_vand        : dword
        extrn   _RASTER_vshift      : dword
        extrn   _RASTER_shademap    : dword
        extrn   _RASTER_shadeshift  : dword
        extrn   _RASTER_fracshift   : dword
        extrn   _RASTER_ustep       : dword
        extrn   _RASTER_vstep       : dword
        extrn   _RASTER_ufrac       : dword
        extrn   _RASTER_vfrac       : dword
        extrn   _RASTER_destptr     : dword
        extrn   _RASTER_colormap    : dword
        extrn   _RASTER_count       : dword

        public  RASTER_DrawBlockPrep_
        public  RASTER_DrawBlockLine_
        public  RASTER_DrawSurfaceLine_

_SMCTEXT segment para public use32 'SMC'
        assume  cs:_SMCTEXT, ds:FLAT

RASTER_DrawBlockPrep_ proc near
        mov     eax, _RASTER_srcptr
        mov     ebx, _RASTER_vlookup
        mov     ecx, _RASTER_uand
        mov     edx, _RASTER_vand
        mov     dword ptr bl_src, eax
        mov     dword ptr bl_vlookup, ebx
        mov     dword ptr bl_uand, ecx
        mov     dword ptr bl_vand, edx
        mov     eax, _RASTER_vshift
        mov     ebx, _RASTER_shademap
        mov     ecx, _RASTER_shadeshift
        mov     edx, _RASTER_fracshift
        mov     byte ptr bl_vshift, al
        mov     dword ptr bl_shademap, ebx
        mov     byte ptr bl_shadeshift1, cl
        mov     byte ptr bl_shadeshift2, cl
        mov     byte ptr bl_fracshift2, dl
        mov     byte ptr bl_fracshift1, dl
        ret
RASTER_DrawBlockPrep_ endp

        align   16

RASTER_DrawBlockLine_ proc near
        push    ebp
        mov     esi, _RASTER_ustep
        mov     edi, _RASTER_vstep
        mov     eax, _RASTER_ufrac
        mov     ebx, _RASTER_vfrac
        mov     dword ptr bl_ustep, esi
        mov     dword ptr bl_vstep, edi
        mov     ebp, _RASTER_destptr
        mov     esi, eax
        mov     edi, ebx
bl_loop:
        db      0C1h, 0EBh              ; shr ebx, fracshift
bl_fracshift1 db 1Fh
        nop
        db      0C1h, 0E8h              ; shr eax, fracshift
bl_fracshift2 db 1Fh
        db      081h, 0C6h              ; add esi, ustep
bl_ustep dd     12345678h
        mov     edx, ebx
        db      081h, 0C7h              ; add edi, vstep
bl_vstep dd     12345678h
        db      0C1h, 0EBh              ; shr ebx, shadeshift
bl_shadeshift1 db 1Fh
        mov     ecx, eax
        db      0C1h, 0E8h              ; shr eax, shadeshift
bl_shadeshift2 db 1Fh
        db      081h, 0E2h              ; and edx, vand
bl_vand dd      12345678h
        db      08Bh, 01Ch, 09Dh        ; mov ebx, [ebx*4 + vlookup]
bl_vlookup dd   12345678h
        db      081h, 0E1h              ; and ecx, uand
bl_uand dd      12345678h
        db      0C1h, 0E2h              ; shl edx, vshift
bl_vshift db    1Fh
        add     ebx, eax
        db      083h, 0C5h, 001h        ; add ebp, 1
        mov     eax, _RASTER_colormap
        db      002h, 0A3h              ; add ah, [ebx + shademap]
bl_shademap dd  12345678h
        db      08Ah, 084h, 00Ah        ; mov al, [edx + ecx + src]
bl_src  dd      12345678h
        dec     _RASTER_count
        nop
        mov     dl, [eax]
        mov     ebx, edi
        mov     eax, esi
        nop
        db      088h, 055h, 000h        ; mov [ebp+0], dl
        jnz     bl_loop
        pop     ebp
        ret
RASTER_DrawBlockLine_ endp

        align   16

RASTER_DrawSurfaceLine_ proc near
        push    ebp
        mov     eax, _RASTER_ustep
        mov     ebx, _RASTER_vstep
        mov     esi, _RASTER_srcptr
        mov     dword ptr sl_ustep, eax
        mov     edi, _RASTER_destptr
        mov     dword ptr sl_vstep, ebx
        mov     ecx, _RASTER_ufrac
        mov     edx, _RASTER_vfrac
        mov     ebp, _RASTER_count
sl_loop:
        mov     al, [esi]
        db      081h, 0C1h              ; add ecx, ustep
sl_ustep dd     12345678h
        sbb     ebx, ebx
        nop
        db      081h, 0C2h              ; add edx, vstep
sl_vstep dd     12345678h
        mov     [edi], al
        sbb     eax, eax
        and     ebx, 4
        and     eax, 8
        db      083h, 0C7h, 001h        ; add edi, 1
        db      003h, 0B4h, 018h        ; add esi, [eax + ebx + steptable]
        dd      12345678h
        dec     ebp
        jnz     sl_loop
        pop     ebp
        ret
RASTER_DrawSurfaceLine_ endp

        align   16

_SMCTEXT ends
        end
