.section .text
.global __asc_mq_timedsend

__asc_mq_timedsend:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 279: mq_timedsend
   movl $279, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret