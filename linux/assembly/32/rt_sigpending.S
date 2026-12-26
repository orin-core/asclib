.section .text
.global __asc_rt_sigpending

__asc_rt_sigpending:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 176: rt_sigpending
   movl $176, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret