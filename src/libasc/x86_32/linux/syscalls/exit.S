.section .text
.global __asc_exit

__asc_exit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 1: exit
   movl $1, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret