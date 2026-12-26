.section .text
.global __asc_setresuid32

__asc_setresuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 208: setresuid32
   movl $208, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret