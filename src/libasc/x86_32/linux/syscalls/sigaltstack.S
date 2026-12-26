.section .text
.global __asc_sigaltstack

__asc_sigaltstack:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 186: sigaltstack
   movl $186, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret