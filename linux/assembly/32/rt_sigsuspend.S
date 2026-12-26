.section .text
.global __asc_rt_sigsuspend

__asc_rt_sigsuspend:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 179: rt_sigsuspend
   movl $179, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret