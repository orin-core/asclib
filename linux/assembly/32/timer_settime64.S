.section .text
.global __asc_timer_settime64

__asc_timer_settime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 409: timer_settime64
   movl $409, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret