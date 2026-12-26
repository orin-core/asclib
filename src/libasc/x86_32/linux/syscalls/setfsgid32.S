.section .text
.global __asc_setfsgid32

__asc_setfsgid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 216: setfsgid32
   movl $216, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret