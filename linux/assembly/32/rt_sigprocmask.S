.section .text
.global __asc_rt_sigprocmask

__asc_rt_sigprocmask:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 175: rt_sigprocmask
   movl $175, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret