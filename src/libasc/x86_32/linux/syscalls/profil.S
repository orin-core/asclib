.section .text
.global __asc_profil

__asc_profil:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 98: profil
   movl $98, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret