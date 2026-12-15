#ifndef _scriplib_h
#define _scriplib_h

typedef long int32;
typedef int32 boolean;

#define true  1
#define false 0

#define MAXSCRIPTFILES 20
#define MAXSTRINGLENGTH 80   // guess

#define SCRIPTSECTIONSTART ('[')
#define SCRIPTSECTIONEND   (']')
#define SCRIPTENTRYSEPARATOR ('=')
#define SCRIPTCOMMENTSTART (';')
#define SCRIPTEOL ('\n')
#define SCRIPTSTRINGSEPARATOR ('"')
#define SCRIPTDEFAULTVALUE ('~')
#define SCRIPTHEXFIRST ('0')
#define SCRIPTHEXSECOND ('x')

enum
   {
   linetype_comment,
   linetype_section,
   linetype_entry
   };

typedef struct scriptline
   {
   int32 type;
   void * ptr;
   struct scriptline *nextline;
   struct scriptline *prevline;
   } ScriptLineType;

typedef struct scriptentry
   {
   char * name;
   char * value;
   struct scriptentry *nextentry;
   struct scriptentry *preventry;
   } ScriptEntryType;

typedef struct scriptsection
   {
   char * name;
   ScriptEntryType *entries;
   ScriptLineType *lastline;
   struct scriptsection *nextsection;
   struct scriptsection *prevsection;
   } ScriptSectionType;

typedef struct
   {
   ScriptSectionType * apScript;
   ScriptSectionType * lastsection;
   ScriptLineType    * scriptlines;
   char scriptfilename[128];
   } script;

#define NewNode(type) ((type *)SafeMalloc(sizeof(type)))

#define LL_CreateNewLinkedList(rootnode,type,next,prev) \
   {                                          \
   (rootnode) = NewNode(type);                \
   (rootnode)->prev = (rootnode);             \
   (rootnode)->next = (rootnode);             \
   }

#define LL_AddNode(rootnode, newnode, next, prev) \
   {                                              \
   (newnode)->next = (rootnode);                  \
   (newnode)->prev = (rootnode)->prev;            \
   (rootnode)->prev->next = (newnode);            \
   (rootnode)->prev = (newnode);                  \
   }

#define LL_RemoveNode(node,next,prev) \
   {                                  \
   (node)->prev->next = (node)->next; \
   (node)->next->prev = (node)->prev; \
   (node)->next = (node);             \
   (node)->prev = (node);             \
   }

#define LL_New      LL_CreateNewLinkedList
#define LL_Add      LL_AddNode
#define LL_Remove   LL_RemoveNode

// util_lib / file_lib / tokenlib
void   Error (char *error, ...);
void * SafeMalloc (int32 size);
void   SafeFree (void * ptr);
boolean SafeFileExists (char * filename);
int32  LoadFile (char * filename, void **bufferptr);
int32  SafeOpenWrite (char * filename, int32 filetype);
void   SafeWrite (int32 handle, void * buffer, int32 count);
void   SafeClose (int32 handle);

int32  TOKEN_Parse (char * data, int32 length, char * name);
void   TOKEN_Reset (int32 tokenhandle);
boolean TOKEN_CommentAvailable (int32 tokenhandle, boolean crossline);
void   TOKEN_GetRaw (int32 tokenhandle);
void   TOKEN_Free (int32 tokenhandle);
extern char token[];

#define filetype_text 1   // guess

#define SC(s) (scriptfiles[s])

void SCRIPT_DecodeToken ( int32 scripthandle, char * str );

#endif
