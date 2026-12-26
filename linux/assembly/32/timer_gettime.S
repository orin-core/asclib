.section .text
.global __asc_timer_gettime

__asc_timer_gettime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 261: timer_gettime
   movl $261, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret