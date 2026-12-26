.section .text
.global __asc_getcwd

__asc_getcwd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 183: getcwd
   movl $183, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret