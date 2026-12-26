.section .text
.global __asc_fstatfs64

__asc_fstatfs64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 269: fstatfs64
   movl $269, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret