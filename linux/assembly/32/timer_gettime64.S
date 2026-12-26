.section .text
.global __asc_timer_gettime64

__asc_timer_gettime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 408: timer_gettime64
   movl $408, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret