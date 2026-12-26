.section .text
.global __asc_mq_open

__asc_mq_open:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 277: mq_open
   movl $277, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret