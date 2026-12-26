.section .text
.global __asc_getsid

__asc_getsid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 147: getsid
   movl $147, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret