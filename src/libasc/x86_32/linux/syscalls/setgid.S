.section .text
.global __asc_setgid

__asc_setgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 46: setgid
   movl $46, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret