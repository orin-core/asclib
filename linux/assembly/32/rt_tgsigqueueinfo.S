.section .text
.global __asc_rt_tgsigqueueinfo

__asc_rt_tgsigqueueinfo:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 335: rt_tgsigqueueinfo
   movl $335, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret