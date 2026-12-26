.section .text
.global __asc_rt_sigreturn

__asc_rt_sigreturn:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 173: rt_sigreturn
   movl $173, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret