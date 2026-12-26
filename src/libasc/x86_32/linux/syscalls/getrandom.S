.section .text
.global __asc_getrandom

__asc_getrandom:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 355: getrandom
   movl $355, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret