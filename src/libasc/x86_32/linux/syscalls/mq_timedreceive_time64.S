.section .text
.global __asc_mq_timedreceive_time64

__asc_mq_timedreceive_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 419: mq_timedreceive_time64
   movl $419, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret