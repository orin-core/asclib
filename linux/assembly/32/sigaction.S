.section .text
.global __asc_sigaction

__asc_sigaction:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 67: sigaction
   movl $67, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret