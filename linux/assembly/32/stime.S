.section .text
.global __asc_stime

__asc_stime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 25: stime
   movl $25, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret