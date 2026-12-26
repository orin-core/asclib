.section .text
.global __asc_capget

__asc_capget:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 184: capget
   movl $184, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret