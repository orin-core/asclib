.section .text
.global __asc_mq_timedreceive

__asc_mq_timedreceive:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 280: mq_timedreceive
   movl $280, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret