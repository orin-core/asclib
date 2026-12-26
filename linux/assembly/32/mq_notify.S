.section .text
.global __asc_mq_notify

__asc_mq_notify:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 281: mq_notify
   movl $281, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret