.section .text
.global __asc_mbind

__asc_mbind:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 274: mbind
   movl $274, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret