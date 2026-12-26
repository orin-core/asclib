.section .text
.global __asc_fadvise64_64

__asc_fadvise64_64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 272: fadvise64_64
   movl $272, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret