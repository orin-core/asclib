.section .text
.global __asc_setfsgid

__asc_setfsgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 139: setfsgid
   movl $139, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret