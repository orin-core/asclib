.section .text
.global __asc_mseal

__asc_mseal:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 462: mseal
   movl $462, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret