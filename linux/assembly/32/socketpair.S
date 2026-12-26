.section .text
.global __asc_socketpair

__asc_socketpair:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 360: socketpair
   movl $360, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret