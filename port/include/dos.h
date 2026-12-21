/* dos.h - Windows port stand-in for Watcom's dos.h */
#ifndef PREY_PORT_DOS_H
#define PREY_PORT_DOS_H

#include "i86.h"

struct dostime_t
   {
   unsigned char hour;
   unsigned char minute;
   unsigned char second;
   unsigned char hsecond;
   };

void _dos_gettime( struct dostime_t *time );
void _dos_setdrive( unsigned drive, unsigned *total );
void _dos_getdrive( unsigned *drive );
void ( *_dos_getvect( unsigned intno ) )( void );
void _dos_setvect( unsigned intno, void ( *handler )( void ) );

#endif
