.section .text
.global __asc_mq_unlink

__asc_mq_unlink:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 278: mq_unlink
   movl $278, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret