/* conio.h - Windows port stand-in for Watcom's conio.h: no I/O ports exist here */
#ifndef PREY_PORT_CONIO_H
#define PREY_PORT_CONIO_H

/* compat.h renames inp to prey_inp (outp is never called by the compiled files) */
unsigned inp( unsigned port );

#endif