.section .text
.global __asc_rt_sigaction

__asc_rt_sigaction:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 174: rt_sigaction
   movl $174, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret