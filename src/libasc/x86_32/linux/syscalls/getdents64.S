.section .text
.global __asc_getdents64

__asc_getdents64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 220: getdents64
   movl $220, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret