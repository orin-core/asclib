.section .text
.global __asc_msgctl

__asc_msgctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 402: msgctl
   movl $402, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret