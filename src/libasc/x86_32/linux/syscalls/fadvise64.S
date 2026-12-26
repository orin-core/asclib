.section .text
.global __asc_fadvise64

__asc_fadvise64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 250: fadvise64
   movl $250, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret