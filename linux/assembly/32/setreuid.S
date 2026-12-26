.section .text
.global __asc_setreuid

__asc_setreuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 70: setreuid
   movl $70, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret