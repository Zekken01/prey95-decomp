//-------------------------------------------------------------------------
// vidmsdos.c - MS-DOS mode 13h video and mouse services
//-------------------------------------------------------------------------

#include <i86.h>
#include <conio.h>

typedef unsigned char byte;
typedef short int16;
typedef long int32;
typedef int boolean;

#define false 0
#define true  1

#define PEL_READ_ADR  0x3c7
#define PEL_WRITE_ADR 0x3c8
#define PEL_DATA      0x3c9

#define SCREENWIDTH   320
#define SCREENHEIGHT  200

typedef struct
   {
   byte  *buffer;
   byte  *screen;       // guess
   int32  numpages;     // guess
   int32  bytesperline; // guess
   int32  width;
   int32  height;
   float  aspect;       // guess
   int32  bitsperpixel; // guess
   int32  numcolors;    // guess
   } vidinfo_t;         // guess

void VID_SetPalette( byte *pal );

void VidCopy( byte *dest, byte *src );    // guess
#pragma aux VidCopy =  \
   "cld",              \
   "mov ecx,32000",    \
   "rep movsw"         \
   parm [ edi ] [ esi ] modify [ ecx ];

void VidClear( byte *dest, int color );  // guess
#pragma aux VidClear = \
   "cld",              \
   "mov ecx,eax",      \
   "shl ecx,8",        \
   "add eax,ecx",      \
   "mov ecx,32000",    \
   "rep stosw"         \
   parm [ edi ] [ eax ] modify [ ecx ];

static byte display_buffer[ SCREENWIDTH * SCREENHEIGHT ];

boolean   vid_flushall;
vidinfo_t vid;

/*
=================
=
= VID_Init
=
=================
*/

void VID_Init
   (
   byte *palette,
   int   videotype,
   int   videosize
   )

   {
   union REGS regs;

   regs.w.ax = 0x13;
   int386( 0x10, &regs, &regs );

   VID_SetPalette( palette );

   vid_flushall = true;
   vid.width = SCREENWIDTH;
   vid.height = SCREENHEIGHT;
   vid.aspect = 1.2f;
   vid.numpages = 1;
   vid.bytesperline = SCREENWIDTH;
   vid.bitsperpixel = 8;
   vid.numcolors = 256;
   vid.buffer = display_buffer;
   }

/*
=================
=
= VID_Shutdown
=
=================
*/

void VID_Shutdown
   (
   void
   )

   {
   union REGS regs;

   regs.w.ax = 0x3;
   int386( 0x10, &regs, &regs );
   }

void VID_GetBuffer
   (
   void
   )

   {
   }

/*
=================
=
= VID_Update
=
=================
*/

void VID_Update
   (
   int x,
   int y
   )

   {
   vid_flushall = false;
   VidCopy( ( byte * )0xa0000, vid.buffer );
   }

/*
=================
=
= VID_UpdateScreen
=
=================
*/

void VID_UpdateScreen
   (
   void
   )

   {
   VID_Update( 0, 0 );
   }

/*
=================
=
= VID_NormalizePalette
=
=================
*/

void VID_NormalizePalette
   (
   byte *pal
   )

   {
   int16 i;

   for ( i = 0; i < 768; i++ )
      {
      pal[ i ] = pal[ i ] >> 2;
      }
   }

/*
=================
=
= VID_GetPalette
=
=================
*/

void VID_GetPalette
   (
   byte *pal
   )

   {
   int16 i;

   outp( PEL_READ_ADR, 0 );
   for ( i = 0; i < 768; i++ )
      {
      pal[ i ] = inp( PEL_DATA ) << 2;
      }
   }

/*
=================
=
= VID_SetPalette
=
=================
*/

void VID_SetPalette
   (
   byte *pal
   )

   {
   int16 i;

   outp( PEL_WRITE_ADR, 0 );
   for ( i = 0; i < 768; i++ )
      {
      outp( PEL_DATA, pal[ i ] >> 2 );
      }
   }

/*
=================
=
= VID_ClearViewBuffer
=
=================
*/

void VID_ClearViewBuffer
   (
   int color
   )

   {
   VidClear( vid.buffer, color );
   }

void ServiceEvents
   (
   void
   )

   {
   }

/*
=================
=
= MOUSE_GetPosition
=
=================
*/

void MOUSE_GetPosition
   (
   int32 *x,
   int32 *y
   )

   {
   union REGS inregs;
   union REGS outregs;

   inregs.w.ax = 3;
   int386( 0x33, &inregs, &outregs );

   *x = ( int16 )outregs.w.cx;
   *y = ( int16 )outregs.w.dx;
   }

/*
=================
=
= MOUSE_GetDelta
=
=================
*/

void MOUSE_GetDelta
   (
   int32 *x,
   int32 *y
   )

   {
   union REGS inregs;
   union REGS outregs;

   inregs.w.ax = 0xb;
   int386( 0x33, &inregs, &outregs );

   *x = ( int16 )outregs.w.cx;
   *y = ( int16 )outregs.w.dx;
   }

/*
=================
=
= MOUSE_GetButtons
=
=================
*/

int32 MOUSE_GetButtons
   (
   void
   )

   {
   union REGS inregs;
   union REGS outregs;

   inregs.w.ax = 3;
   int386( 0x33, &inregs, &outregs );

   return( outregs.h.bl );
   }

/*
=================
=
= MOUSE_Init
=
=================
*/

boolean MOUSE_Init
   (
   void
   )

   {
   union REGS inregs;
   union REGS outregs;

   inregs.w.ax = 0;
   int386( 0x33, &inregs, &outregs );

   return( outregs.w.ax == 0xffff );
   }
