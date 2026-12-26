.section .text
.global __asc_setsid

__asc_setsid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 66: setsid
   movl $66, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret