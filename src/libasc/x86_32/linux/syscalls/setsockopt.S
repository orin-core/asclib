.section .text
.global __asc_setsockopt

__asc_setsockopt:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 366: setsockopt
   movl $366, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret