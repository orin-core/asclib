.section .text
.global __asc_clock_gettime

__asc_clock_gettime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 265: clock_gettime
   movl $265, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret