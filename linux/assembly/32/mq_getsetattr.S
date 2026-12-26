.section .text
.global __asc_mq_getsetattr

__asc_mq_getsetattr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 282: mq_getsetattr
   movl $282, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret