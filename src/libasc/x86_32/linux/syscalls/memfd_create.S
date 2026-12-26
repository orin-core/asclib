.section .text
.global __asc_memfd_create

__asc_memfd_create:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 356: memfd_create
   movl $356, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret