.section .text
.global __asc_sched_setaffinity

__asc_sched_setaffinity:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 241: sched_setaffinity
   movl $241, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret