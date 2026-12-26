.section .text
.global __asc_setresuid

__asc_setresuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 164: setresuid
   movl $164, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret