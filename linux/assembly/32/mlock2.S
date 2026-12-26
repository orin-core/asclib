.section .text
.global __asc_mlock2

__asc_mlock2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 376: mlock2
   movl $376, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret