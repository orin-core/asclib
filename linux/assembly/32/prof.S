.section .text
.global __asc_prof

__asc_prof:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 44: prof
   movl $44, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret