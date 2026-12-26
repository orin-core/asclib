.section .text
.global __asc_rt_sigtimedwait_time64

__asc_rt_sigtimedwait_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 421: rt_sigtimedwait_time64
   movl $421, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret