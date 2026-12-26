.section .text
.global __asc_mq_timedsend_time64

__asc_mq_timedsend_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 418: mq_timedsend_time64
   movl $418, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret