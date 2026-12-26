.section .text
.global __asc_preadv2

__asc_preadv2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 378: preadv2
   movl $378, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret