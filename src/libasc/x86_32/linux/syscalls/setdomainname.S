.section .text
.global __asc_setdomainname

__asc_setdomainname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 121: setdomainname
   movl $121, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret