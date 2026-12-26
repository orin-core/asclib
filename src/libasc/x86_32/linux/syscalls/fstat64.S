.section .text
.global __asc_fstat64

__asc_fstat64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 197: fstat64
   movl $197, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret