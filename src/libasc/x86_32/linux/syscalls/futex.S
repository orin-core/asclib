.section .text
.global __asc_futex

__asc_futex:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 240: futex
   movl $240, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret