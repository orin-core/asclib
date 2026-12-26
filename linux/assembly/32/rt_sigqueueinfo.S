.section .text
.global __asc_rt_sigqueueinfo

__asc_rt_sigqueueinfo:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 178: rt_sigqueueinfo
   movl $178, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret