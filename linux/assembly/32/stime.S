.section .text
.global __asc_stime

__asc_stime:
   # syscall 25: stime
   movl $25, %eax

   # syscall
   int $0x80

   # return
   ret
