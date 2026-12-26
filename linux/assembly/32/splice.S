.section .text
.global __asc_splice

__asc_splice:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 313: splice
   movl $313, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret