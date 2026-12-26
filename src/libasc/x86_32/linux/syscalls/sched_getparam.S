.section .text
.global __asc_sched_getparam

__asc_sched_getparam:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 155: sched_getparam
   movl $155, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret