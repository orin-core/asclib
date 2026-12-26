.section .text
.global __asc_sendmmsg

__asc_sendmmsg:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 345: sendmmsg
   movl $345, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret