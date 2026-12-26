.section .text
.global __asc_setreuid32

__asc_setreuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 203: setreuid32
   movl $203, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret