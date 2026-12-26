.section .text
.global __asc_utimensat

__asc_utimensat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 320: utimensat
   movl $320, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret