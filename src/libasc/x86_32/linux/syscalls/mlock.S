.section .text
.global __asc_mlock

__asc_mlock:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 150: mlock
   movl $150, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret