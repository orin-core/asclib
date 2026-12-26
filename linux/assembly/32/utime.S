.section .text
.global __asc_utime

__asc_utime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 30: utime
   movl $30, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret