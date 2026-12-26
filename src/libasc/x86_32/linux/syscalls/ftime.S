.section .text
.global __asc_ftime

__asc_ftime:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 35: ftime
   movl $35, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret