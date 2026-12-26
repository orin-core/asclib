#include "../types.h"

#ifdef __cplusplus
	#define Extern extern "C"
#endif


// Remove later
#define C_LINUX_64


// 64 bit linux
#ifdef C_LINUX_64

Extern uint64 __asc_read(uint64 fd, char* buf, uint64 count);
Extern uint64 __asc_write(uint64 fd, char* buf, uint64 count);
Extern uint64 __asc_open(const char* filename, int32 flags, uint64 mode);
Extern uint64 __asc_close(uint64 fd);
Extern none	  __asc_exit(uint8 ExitCode);
Extern uint64 __asc_stat(const char* filename, void* statbuf);


#endif
