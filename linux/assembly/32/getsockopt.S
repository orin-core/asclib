.section .text
.global __asc_getsockopt

__asc_getsockopt:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 365: getsockopt
   movl $365, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret