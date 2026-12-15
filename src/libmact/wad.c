/*
   wad.c - WAD file management (3D Realms MACT library, P:\LIBMACT\wad.c)
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include <io.h>
typedef int boolean;
typedef unsigned char byte;
#define true  1
#define false 0
void   Error( char *error, ... );
void  *SafeMalloc( int size );
void   SafeRealloc( void **ptr, int newsize );
void   SafeFree( void *ptr );
long   IntelLong( long l );
int    SafeOpenRead( char *filename, int filetype );
int    SafeOpenWrite( char *filename, int filetype );
void   SafeClose( int handle );
int    SafeFileLength( int handle );
void   SafeRead( int handle, void *buffer, int count );
void   SafeWrite( int handle, void *buffer, int count );
void   ExtractFileBase( char *path, char *dest );
void   DefaultExtension( char *path, char *extension );
int    CalculateCRC( void *source, int size );  // guess
void  *Z_Malloc( int size, int tag, int zonenum, void *user );
void   Z_ChangeTag( void *ptr, int tag );
#define filetype_binary 0
#define MAXLUMPS        4096
typedef struct
   {
   char identification[ 4 ];     // should be IWAD
   long numlumps;
   long infotableofs;
   } wadinfo_t;
typedef struct
   {
   long filepos;
   long size;
   long type;
   char name[ 8 ];
   } filelump_t;
typedef struct
   {
   char  name[ 8 ];
   short handle;
   short type;
   int   position;
   int   size;
   } lumpinfo_t;
typedef struct  // guess
   {
   int         handle;
   int         numlumps;
   filelump_t *lumps;
   } wadheader_t;
static boolean wadfileopened = false;
static char   *lumptypenames[] =
   {
   "unknown",
   "pic",
   "lpic",
   "post",
   "post_raw",
   "raw",
   "patch255",
   "patch",
   "palette",
   "patch255_all",
   "patch_all",
   "mipmap",
   "font",
   "color_font",
   "intensity_font",
   "sound",
   "<LABEL>",
   "colormap"
   };
static char        wadfilename[ 128 ];
static void      **lumpcache;
static filelump_t *table_p;
static filelump_t *table;
static lumpinfo_t *lumpinfo;
static int         numlumps;
static int         wadhandle;
void WAD_WriteWadLump( void *data, int size, char *name, int type, boolean quiet );
/*
====================
= WAD_ReadHeader
====================
*/
wadheader_t *WAD_ReadHeader
   (
   char *filename
   )
   {
   wadheader_t *wad;
   wadinfo_t    header;
   int          length;
   wad = SafeMalloc( sizeof( wadheader_t ) );
   wad->handle = SafeOpenRead( filename, filetype_binary );

   if ( stricmp( filename + strlen( filename ) - 3, "wad" ) )
      {
      // single lump file
      wad->lumps = SafeMalloc( sizeof( filelump_t ) );
      wad->lumps->filepos = 0;
      wad->lumps->size = IntelLong( SafeFileLength( wad->handle ) );
      wad->lumps->type = 0;
      wad->numlumps = 1;
      ExtractFileBase( filename, wad->lumps->name );
      }
   else
      {
      // WAD file



      SafeRead( wad->handle, &header, sizeof( header ) );
      if ( strncmp( header.identification, "IWAD", 4 ) )
         {
         Error( "Wad file %s doesn't have IWAD id\n", filename );
         }

      header.numlumps = IntelLong( header.numlumps );
      header.infotableofs = IntelLong( header.infotableofs );
      length = header.numlumps * sizeof( filelump_t );
      wad->lumps = SafeMalloc( length );
      wad->numlumps = header.numlumps;
      lseek( wad->handle, header.infotableofs, SEEK_SET );
      SafeRead( wad->handle, wad->lumps, length );
      }
   return( wad );
   }

/*
====================
=
= WAD_AddFile
=
====================
*/





void WAD_AddFile
   (
   char *filename
   )

   {
   wadheader_t *wad;
   lumpinfo_t  *lump_p;
   int          i;

   wad = WAD_ReadHeader( filename );
   printf( "    Adding %s.\n", filename );



   SafeRealloc( ( void ** )&lumpinfo,
      ( wad->numlumps + numlumps ) * sizeof( lumpinfo_t ) );

   lump_p = &lumpinfo[ numlumps ];
   for( i = 0; i < wad->numlumps; i++ )
      {
      lump_p->handle   = wad->handle;
      lump_p->position = IntelLong( wad->lumps->filepos );
      lump_p->size     = IntelLong( wad->lumps->size );
      lump_p->type     = IntelLong( wad->lumps->type );
      strncpy( lump_p->name, wad->lumps->name, 8 );

      lump_p++;
      wad->lumps++;
      }
   numlumps += wad->numlumps;
   SafeFree( wad );
   }

/*
====================
=
= WAD_GetWADCRC
=
====================
*/



int WAD_GetWADCRC
   (
   void
   )

   {


   return( CalculateCRC( lumpinfo, numlumps * sizeof( lumpinfo_t ) ) );

   }

/*
====================
=
= WAD_InitMultipleFiles
=
====================
*/














void WAD_InitMultipleFiles
   (
   char **filenames
   )

   {



   numlumps = 0;


   lumpinfo = SafeMalloc( 1000 );

   while ( *filenames )
      {
      WAD_AddFile( *filenames );
      filenames++;
      }

   if ( !numlumps )
      {
      Error( "WAD_InitFiles: no files found" );
      }




   lumpcache = calloc( numlumps, sizeof( *lumpcache ) );
   if ( !lumpcache )
      {
      Error( "WAD_InitFiles: lumpcache malloc failed size=%ld\n",
         numlumps * sizeof( *lumpcache ) );
      }

   printf( "Wad: Wad Manager Started NUMLUMPS=%ld\n", numlumps );





   }

/*
====================
=
= WAD_InitFile
=
====================
*/





void WAD_InitFile
   (
   char *filename
   )

   {
   char *names[ 2 ];

   names[ 0 ] = filename;
   names[ 1 ] = NULL;
   WAD_InitMultipleFiles( names );
   }

/*
====================
=
= WAD_NumLumps
=
====================
*/



int WAD_NumLumps
   (
   void
   )

   {
   return( numlumps );
   }

/*
====================
=
= WAD_CheckNumForName
=
====================
*/








int WAD_CheckNumForName
   (
   char *name
   )

   {
   char        name8[ 9 ];

   int         i;
   lumpinfo_t *lump_p;
   lumpinfo_t *endlump;
   int         v1;
   int         v2;

   // make the name into two integers for easy compares

   memset( name8, 0, sizeof( name8 ) );


   strncpy( name8, name, 8 );


   i = 0;
   while( name8[ i ] && ( i < 9 ) )
      {
      name8[ i ] = toupper( name8[ i ] );
      i++;
      }

   v1 = *( int * )&name8[ 0 ];
   v2 = *( int * )&name8[ 4 ];




   endlump = lumpinfo + numlumps;
   for( lump_p = lumpinfo; lump_p < endlump; lump_p++ )
      {




      if ( ( *( int * )&lump_p->name[ 0 ] == v1 ) &&
         ( *( int * )&lump_p->name[ 4 ] == v2 ) )
         {
         return( lump_p - lumpinfo );
         }
      }

   return( -1 );
   }

/*
====================
=
= WAD_GetNumForName
=
====================
*/




int WAD_GetNumForName
   (
   char *name
   )

   {
   int i;

   i = WAD_CheckNumForName( name );
   if ( i == -1 )
      {
      Error( "WAD_GetNumForName: %s not found!", name );
      }

   return( i );
   }

/*
====================
=
= WAD_LumpLength
=
====================
*/




int WAD_LumpLength
   (
   int lump
   )

   {
   if ( lump >= numlumps )
      {
      Error( "WAD_LumpLength: %ld >= numlumps", lump );
      }

   return( lumpinfo[ lump ].size );
   }

/*
====================
=
= WAD_GetNameForNum
=
====================
*/

char *WAD_GetNameForNum
   (
   int lump
   )

   {
   if ( lump >= numlumps )
      {
      Error( "WAD_GetNameForNum: %ld >= numlumps", lump );
      }

   return( lumpinfo[ lump ].name );
   }

/*
====================
=
= WAD_GetTypeForNum
=
====================
*/

int WAD_GetTypeForNum
   (
   int lump
   )

   {
   if ( lump >= numlumps )
      {
      Error( "WAD_GetTypeForNum: %ld >= numlumps", lump );
      }

   return( lumpinfo[ lump ].type );
   }

/*
====================
=
= WAD_GetTypeForName
=
====================
*/

int WAD_GetTypeForName
   (
   char *name
   )

   {
   int lump;

   lump = WAD_GetNumForName( name );
   return( lumpinfo[ lump ].type );
   }

/*
====================
=
= WAD_GetLumpNumsOfType
=
====================
*/

int WAD_CountType( int type );



int WAD_GetLumpNumsOfType
   (
   int type,
   int **list
   )

   {
   int         count;
   int         i;
   int        *ptr;
   lumpinfo_t *lump_p;
   lumpinfo_t *endlump;

   count = WAD_CountType( type );
   ptr = SafeMalloc( ( count + 1 ) * sizeof( int ) );
   *list = ptr;

   i = 0;
   endlump = lumpinfo + numlumps;
   for( lump_p = lumpinfo; lump_p < endlump; lump_p++, i++ )
      {
      if ( lump_p->type == type )
         {
         *ptr = i;
         ptr++;
         }

      }
   *ptr = -1;

   return( count );
   }

/*
====================
=
= WAD_CountType
=
====================
*/

int WAD_CountType
   (
   int type
   )

   {
   int         count;
   lumpinfo_t *lump_p;
   lumpinfo_t *endlump;

   count = 0;


   endlump = lumpinfo + numlumps;
   for( lump_p = lumpinfo; lump_p < endlump; lump_p++ )
      {
      if ( lump_p->type == type )
         {
         count++;
         }
      }

   return( count );
   }

/*
====================
=
= WAD_ReadLump
=
====================
*/




void WAD_ReadLump
   (
   int lump,
   void *dest
   )

   {
   lumpinfo_t *l;

   if ( lump >= numlumps )
      {
      Error( "WAD_ReadLump: %ld >= numlumps", lump );
      }

   l = lumpinfo + lump;

   lseek( l->handle, l->position, SEEK_SET );
   SafeRead( l->handle, dest, l->size );
   }

/*
====================
=
= WAD_WriteLump
=
====================
*/




void WAD_WriteLump
   (
   int lump,
   void *src
   )

   {
   lumpinfo_t *l;

   if ( lump >= numlumps )
      {
      Error( "WAD_WriteLump: %ld >= numlumps", lump );
      }

   l = lumpinfo + lump;

   lseek( l->handle, l->position, SEEK_SET );
   SafeWrite( l->handle, src, l->size );
   }

/*
====================
=
= WAD_CacheLumpNum
=
====================
*/

void *WAD_CacheLumpNum
   (
   int lump,
   int zonenum,
   int tag
   )

   {
   int length;

   if ( lump >= numlumps )
      {
      Error( "WAD_CacheLumpNum: %ld >= numlumps", lump );
      }

   length = WAD_LumpLength( lump );

   if ( !lumpcache[ lump ] )
      {
      // read the lump in
      Z_Malloc( length, tag, zonenum, &lumpcache[ lump ] );
      WAD_ReadLump( lump, lumpcache[ lump ] );
      }
   else
      {
















































































































      Z_ChangeTag( lumpcache[ lump ], tag );
      }



   return( lumpcache[ lump ] );
   }

/*
====================
=
= WAD_CacheLumpName
=
====================
*/


void *WAD_CacheLumpName
   (
   char *name,
   int zonenum,
   int tag
   )

   {
   int lump;

   lump = WAD_GetNumForName( name );

   return( WAD_CacheLumpNum( lump, zonenum, tag ) );
   }

/*
====================
=
= WAD_CacheLumpDec
=
====================
*/




void *WAD_CacheLumpDec
   (
   char *name,
   long num,
   int zonenum,
   int tag
   )

   {
   char numstr[ 12 ];
   char lumpname[ 8 ];
   int lump;


   strcpy( lumpname, name );
   sprintf( numstr, "%ld", num );
   if ( strlen( numstr ) + strlen( lumpname ) > 8 )
      {
      Error( "WAD_CacheLumpDec : Combined length of '%s' and '%s' > %d.\n",
         lumpname, numstr, 8 );
      }
   strcat( lumpname, numstr );

   lump = WAD_GetNumForName( lumpname );
   return( WAD_CacheLumpNum( lump, zonenum, tag ) );


   }

/*
====================
=
= WAD_CacheLumpHex
=
====================
*/


void *WAD_CacheLumpHex
   (
   char *name,
   long num,
   int zonenum,
   int tag
   )

   {
   char numstr[ 12 ];
   char lumpname[ 8 ];


   strcpy( lumpname, name );
   sprintf( numstr, "%lx", num );
   if ( strlen( numstr ) + strlen( lumpname ) > 8 )
      {
      Error( "WAD_CacheLumpHex : Combined length of '%s' and '%s' > %d.\n",
         lumpname, numstr, 8 );
      }
   strcat( lumpname, numstr );

   return( WAD_CacheLumpNum( WAD_GetNumForName( lumpname ), zonenum, tag ) );


   }

/*
====================
=
= WAD_LumptypeToString
=
====================
*/

char *WAD_LumptypeToString ( int type )
   {
   return( lumptypenames[ type ] );
   }

/*
====================
=
= WAD_ShootWAD
=
====================
*/
void WAD_ShootWAD
   (
   char *filename,
   boolean quiet
   )

   {
   char         name[ 1025 ];
   char         ext[ 20 ];
   wadheader_t *wad;
   byte        *buffer;
   int          i;

   strcpy( name, filename );
   strcpy( ext, "." );
   strcat( ext, "wad" );
   DefaultExtension( name, ext );

   buffer = SafeMalloc( 0x40000 );
   wad = WAD_ReadHeader( name );



   for( i = 0; i < wad->numlumps; i++ )
      {
      lseek( wad->handle, wad->lumps->filepos, SEEK_SET );
      SafeRead( wad->handle, buffer, wad->lumps->size );
      WAD_WriteWadLump( buffer, wad->lumps->size, wad->lumps->name,
         wad->lumps->type, quiet );






      wad->lumps++;
      }
   SafeFree( wad );
   SafeFree( buffer );
   }

/*
====================
=
= WAD_OpenWadFile
=
====================
*/



void WAD_OpenWadFile ( char *filename, boolean quiet ) {
   char name[ 1025 ];
   char ext[ 20 ];
   int  i;
   if ( wadfileopened )
      Error( "OpenWadFile: Wad file already open\n" );
   wadfileopened = true;
   table_p = table = malloc( MAXLUMPS * sizeof( filelump_t ) );
   strcpy( name, filename );
   strcpy( ext, "." );
   strcat( ext, "wad" );
   DefaultExtension( name, ext );
   wadhandle = SafeOpenWrite( name, filetype_binary );
   strcpy( wadfilename, name );
   lseek( wadhandle, sizeof( wadinfo_t ), SEEK_SET );
   if ( !quiet )
      {


      printf( "\n" );
      printf( "WAD file    : %s\n", name );
      printf( "\n" );
      printf( "lump name" );
      for( i = 0; i < 4; i++ )
         printf( "%c", ' ' );
      printf( " size   lumptype\n" );
      printf( "---- " );
      for( i = 0; i < 8; i++ )
         printf( "%c", '-' );
      printf( " ------ --------\n" );
      }
   }

/*
====================
=
= WAD_WriteWadTable
=
====================
*/



void WAD_WriteWadTable ( void )
   {
   wadinfo_t header;
   int       pos;
   int       size;
   pos = lseek( wadhandle, 0, SEEK_CUR );
   size = ( table_p - table ) * sizeof( filelump_t );
   SafeWrite( wadhandle, table, size );
   lseek( wadhandle, 0, SEEK_SET );
   header.numlumps = IntelLong( table_p - table );
   header.infotableofs = IntelLong( pos );
   strncpy( header.identification, "IWAD", 4 );
   SafeWrite( wadhandle, &header, sizeof( header ) );
   }

/*
====================
=
= WAD_WriteWadLump
=
====================
*/



void WAD_WriteWadLump ( void *data, int size, char *name, int type, boolean quiet )
   {
   char buf[ 20 ];
   int  i;





   if ( table_p - table == MAXLUMPS )
      Error( "Too many lumps grabbed for %s!", wadfilename );
   table_p->filepos = IntelLong( lseek( wadhandle, 0, SEEK_CUR ) );
   table_p->size = IntelLong( size );
   table_p->type = type;
   strncpy( table_p->name, name, 8 );
   if ( !quiet )
      {



      memset( buf, 0, sizeof( buf ) );
      buf[ 8 ] = 0;
      strncpy( buf, name, 8 );
      i = 7;
      while( ( i >= 0 ) && ( buf[ i ] == 0 ) ) {
         buf[ i ] = ' ';
         i--; }

      printf( "%4ld %s %6ld %s\n", table_p - table, buf, table_p->size,
         lumptypenames[ table_p->type ] );
      }






   table_p++;
   if ( size > 0 )
      SafeWrite( wadhandle, data, size );
   }

/*
====================
=
= WAD_CloseWadFile
=
====================
*/



void WAD_CloseWadFile ( boolean quiet )
   {
   if ( !wadfileopened )
      Error( "CloseWadFile: Wad file not open\n" );
   wadfileopened = false;
   WAD_WriteWadTable();
   SafeClose( wadhandle );
   SafeFree( table );
   if ( !quiet )
      {
      printf( "Total Lumps in file: %ld\n", table_p - table );
      }
   table_p = table = NULL;
   }
