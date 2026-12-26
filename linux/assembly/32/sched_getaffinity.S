.section .text
.global __asc_sched_getaffinity

__asc_sched_getaffinity:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 242: sched_getaffinity
   movl $242, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret