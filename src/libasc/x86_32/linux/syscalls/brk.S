.section .text
.global __asc_brk

__asc_brk:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 45: brk
   movl $45, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret