.section .text
.global __asc_waitid

__asc_waitid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 284: waitid
   movl $284, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret