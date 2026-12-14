.section .text
.global __asc_getegid

__asc_getegid:
   # syscall 50: getegid
   movl $50, %eax

   # syscall
   int $0x80

   # return
   ret
