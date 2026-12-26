.section .text
.global __asc_getuid

__asc_getuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 24: getuid
   movl $24, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret