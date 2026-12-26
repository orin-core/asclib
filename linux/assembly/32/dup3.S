.section .text
.global __asc_dup3

__asc_dup3:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 330: dup3
   movl $330, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret