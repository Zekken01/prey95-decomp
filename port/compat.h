/*
 * compat.h - force-included into every source file of the Windows port.
 * Supplies the Watcom C 10.0a keywords and names that the DOS sources use,
 * so the decompiled files compile unchanged under MSVC (32-bit).
 */
#ifndef PREY_PORT_COMPAT_H
#define PREY_PORT_COMPAT_H

#define PREY_PORT 1

#define _CRT_SECURE_NO_WARNINGS 1
#define _CRT_NONSTDC_NO_WARNINGS 1

#include <stdint.h>   /* uintptr_t for the few PREY_PORT pointer fixes */

/* Watcom calling-convention / segment keywords: meaningless in a flat Win32 build */
#define __interrupt
#define __far
#define __near
#define __loadds
#define __saveregs

/* MSVC warns about Watcom's "#pragma aux"; the functions are provided in watcom_aux.c */
#pragma warning( disable : 4068 )

/* Watcom's global argv; set from the CRT's __argv before main runs (compat.c) */
extern char **_argv;

/* MSVC treats inp/outp as intrinsics. Only control.c calls inp(); outp is
   engine.c's FILE * for clip.dat, so it just gets a name of its own. */
#define inp  prey_inp
#define outp prey_clipfile

/* Watcom's io.h has access() modes; MSVC's has the function only */
#define F_OK 0
#define R_OK 4
#define W_OK 2

/* Functions called before their definition. Watcom assumed int and warned;
   MSVC rejects the later void definition. Unprototyped declarations fix it
   without touching the shared sources. */
void AdjustVelocity();
void InitScanConversion();

#endif
