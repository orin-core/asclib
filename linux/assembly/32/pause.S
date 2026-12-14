.section .text
.global __asc_pause

__asc_pause:
   # syscall 29: pause
   movl $29, %eax

   # syscall
   int $0x80

   # return
   ret
