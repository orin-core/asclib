.section .text
.global __asc_bind

__asc_bind:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 361: bind
   movl $361, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret