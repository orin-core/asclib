.section .text
.global __asc_time

__asc_time:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 13: time
   movl $13, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret