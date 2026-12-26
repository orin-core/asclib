.section .text
.global __asc_tee

__asc_tee:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 315: tee
   movl $315, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret