.section .text
.global __asc_fchmod

__asc_fchmod:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 94: fchmod
   movl $94, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret