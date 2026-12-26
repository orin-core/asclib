.section .text
.global __asc_setns

__asc_setns:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 346: setns
   movl $346, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret