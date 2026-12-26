.section .text
.global __asc_clock_adjtime64

__asc_clock_adjtime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 405: clock_adjtime64
   movl $405, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret