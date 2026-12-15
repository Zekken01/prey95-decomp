#ifndef _lbmlib_h
#define _lbmlib_h

typedef unsigned char  byte;
typedef unsigned char  UBYTE;
typedef short          WORD;
typedef unsigned short UWORD;
typedef long           LONG;
typedef short          int16;
typedef long           int32;
typedef int            boolean;

#define false 0
#define true  1

typedef enum
   {
   ms_none,
   ms_mask,
   ms_transcolor,
   ms_lasso
   } mask_t;

typedef enum
   {
   cm_none,
   cm_rle1
   } compress_t;

typedef struct
   {
   UWORD w, h;
   WORD  x, y;
   UBYTE nPlanes;
   UBYTE masking;
   UBYTE compression;
   UBYTE pad1;
   UWORD transparentColor;
   UBYTE xAspect, yAspect;
   WORD  pageWidth, pageHeight;
   } bmhd_t;

#define FORMID ( 'F' + ( 'O' << 8 ) + ( ( int )'R' << 16 ) + ( ( int )'M' << 24 ) )
#define ILBMID ( 'I' + ( 'L' << 8 ) + ( ( int )'B' << 16 ) + ( ( int )'M' << 24 ) )
#define PBMID  ( 'P' + ( 'B' << 8 ) + ( ( int )'M' << 16 ) + ( ( int )' ' << 24 ) )
#define BMHDID ( 'B' + ( 'M' << 8 ) + ( ( int )'H' << 16 ) + ( ( int )'D' << 24 ) )
#define BODYID ( 'B' + ( 'O' << 8 ) + ( ( int )'D' << 16 ) + ( ( int )'Y' << 24 ) )
#define CMAPID ( 'C' + ( 'M' << 8 ) + ( ( int )'A' << 16 ) + ( ( int )'P' << 24 ) )

#define BPLANESIZE 128

void  Error( char *error, ... );
int16 MotoShort( int16 l );
int32 MotoLong( int32 l );

#endif
