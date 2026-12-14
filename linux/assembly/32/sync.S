.section .text
.global __asc_sync

__asc_sync:
   # syscall 36: sync
   movl $36, %eax

   # syscall
   int $0x80

   # return
   ret
