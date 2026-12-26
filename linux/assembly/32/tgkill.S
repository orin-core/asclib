.section .text
.global __asc_tgkill

__asc_tgkill:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 270: tgkill
   movl $270, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret