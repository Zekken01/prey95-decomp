/* conio.h - Windows port stand-in for Watcom's conio.h: no I/O ports exist here */
#ifndef PREY_PORT_CONIO_H
#define PREY_PORT_CONIO_H

unsigned inp( unsigned port );
unsigned outp( unsigned port, unsigned value );

#endif
