.section .text
.global __asc_clock_adjtime

__asc_clock_adjtime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 343: clock_adjtime
   movl $343, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret