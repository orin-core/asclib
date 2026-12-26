.section .text
.global __asc_lstat64

__asc_lstat64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 196: lstat64
   movl $196, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret