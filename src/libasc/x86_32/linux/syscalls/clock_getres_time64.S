.section .text
.global __asc_clock_getres_time64

__asc_clock_getres_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 406: clock_getres_time64
   movl $406, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret