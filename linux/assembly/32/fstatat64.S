.section .text
.global __asc_fstatat64

__asc_fstatat64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 300: fstatat64
   movl $300, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret