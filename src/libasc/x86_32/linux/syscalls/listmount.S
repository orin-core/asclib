.section .text
.global __asc_listmount

__asc_listmount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 458: listmount
   movl $458, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret