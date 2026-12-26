.section .text
.global __asc_openat

__asc_openat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 295: openat
   movl $295, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret