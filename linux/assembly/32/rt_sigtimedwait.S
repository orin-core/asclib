.section .text
.global __asc_rt_sigtimedwait

__asc_rt_sigtimedwait:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 177: rt_sigtimedwait
   movl $177, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret