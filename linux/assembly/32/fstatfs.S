.section .text
.global __asc_fstatfs

__asc_fstatfs:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 100: fstatfs
   movl $100, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret