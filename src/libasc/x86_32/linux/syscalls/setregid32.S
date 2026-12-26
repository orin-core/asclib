.section .text
.global __asc_setregid32

__asc_setregid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 204: setregid32
   movl $204, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret