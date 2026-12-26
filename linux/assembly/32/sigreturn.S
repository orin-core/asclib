.section .text
.global __asc_sigreturn

__asc_sigreturn:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 119: sigreturn
   movl $119, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret