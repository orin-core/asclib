.section .text
.global __asc_sigpending

__asc_sigpending:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 73: sigpending
   movl $73, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret