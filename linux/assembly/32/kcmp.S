.section .text
.global __asc_kcmp

__asc_kcmp:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 349: kcmp
   movl $349, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret