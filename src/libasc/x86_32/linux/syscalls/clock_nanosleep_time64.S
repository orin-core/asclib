.section .text
.global __asc_clock_nanosleep_time64

__asc_clock_nanosleep_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 407: clock_nanosleep_time64
   movl $407, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret