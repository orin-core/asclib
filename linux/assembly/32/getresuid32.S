.section .text
.global __asc_getresuid32

__asc_getresuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 209: getresuid32
   movl $209, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret