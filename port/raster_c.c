/*
 * raster_c.c - C version of raster.asm for the Windows port.
 * The original inner loops patch their own immediates (self-modifying code);
 * here the patched values are just read from the RASTER_* globals.
 */
#include <stdint.h>

typedef unsigned char byte;

extern byte *RASTER_srcptr;
extern int  *RASTER_vlookup;
extern int   RASTER_uand;
extern int   RASTER_vand;
extern int   RASTER_vshift;
extern byte *RASTER_shademap;
extern int   RASTER_shadeshift;
extern int   RASTER_fracshift;
extern int   RASTER_ustep;
extern int   RASTER_vstep;
extern int   RASTER_ufrac;
extern int   RASTER_vfrac;
extern byte *RASTER_destptr;
extern byte *RASTER_colormap;
extern int   RASTER_count;
extern int   RASTER_srcaddlookup[ 4 ];

/* The original copies the globals into the code; nothing to do here. */
void RASTER_DrawBlockPrep( void )
   {
   }

/*
 * Texture + light-map span. Per pixel (u, v are 32-bit fixed point):
 *   texel = src[ ( (v >> fs) & vand ) << vshift + ( (u >> fs) & uand ) ]
 *   shade = shademap[ vlookup[ v >> fs >> ss ] + ( u >> fs >> ss ) ]
 *   dest  = colormap[ shade * 256 + texel ]  (the shade is added to AH of the
 *           colormap pointer, so it wraps inside that byte)
 * Writes RASTER_count pixels starting at RASTER_destptr + 1.
 */
void RASTER_DrawBlockLine( void )
   {
   uint32_t u = ( uint32_t )RASTER_ufrac;
   uint32_t v = ( uint32_t )RASTER_vfrac;
   uint32_t fs = ( uint32_t )RASTER_fracshift & 31;
   uint32_t ss = ( uint32_t )RASTER_shadeshift & 31;
   uint32_t vs = ( uint32_t )RASTER_vshift & 31;
   uint32_t cmap = ( uint32_t )( uintptr_t )RASTER_colormap;
   byte    *dest = RASTER_destptr;
   int      count = RASTER_count;

   do
      {
      uint32_t vi = v >> fs;
      uint32_t ui = u >> fs;
      uint32_t texofs = ( ( vi & ( uint32_t )RASTER_vand ) << vs ) + ( ui & ( uint32_t )RASTER_uand );
      uint32_t shadeofs = ( uint32_t )RASTER_vlookup[ vi >> ss ] + ( ui >> ss );
      uint32_t hi = ( ( cmap >> 8 ) + RASTER_shademap[ shadeofs ] ) & 0xff;
      byte    *row = ( byte * )( uintptr_t )( ( cmap & ~0xff00u ) | ( hi << 8 ) );

      u += ( uint32_t )RASTER_ustep;
      v += ( uint32_t )RASTER_vstep;
      dest++;
      *dest = row[ RASTER_srcptr[ texofs ] ];
      }
   while ( --count != 0 );

   RASTER_count = 0;
   }

/*
 * Surface builder span: copy a texel, then step the source by the lookup
 * entry chosen by the carries out of the u and v fraction adds.
 * Not called by this build of the game; kept for completeness.
 */
void RASTER_DrawSurfaceLine( void )
   {
   byte    *src = RASTER_srcptr;
   byte    *dest = RASTER_destptr;
   uint32_t ufrac = ( uint32_t )RASTER_ufrac;
   uint32_t vfrac = ( uint32_t )RASTER_vfrac;
   int      count = RASTER_count;

   do
      {
      uint32_t nu = ufrac + ( uint32_t )RASTER_ustep;
      uint32_t nv = vfrac + ( uint32_t )RASTER_vstep;
      int      cu = nu < ufrac;
      int      cv = nv < vfrac;

      *dest++ = *src;
      ufrac = nu;
      vfrac = nv;
      src += RASTER_srcaddlookup[ cu + cv * 2 ];
      }
   while ( --count != 0 );
   }
