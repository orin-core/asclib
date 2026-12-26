.section .text
.global __asc_statmount

__asc_statmount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 457: statmount
   movl $457, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret