.section .text
.global __asc_clock_settime

__asc_clock_settime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 264: clock_settime
   movl $264, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret