.section .text
.global __asc_getuid

__asc_getuid:
   # syscall 24: getuid
   movl $24, %eax

   # syscall
   int $0x80

   # return
   ret
