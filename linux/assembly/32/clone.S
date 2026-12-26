.section .text
.global __asc_clone

__asc_clone:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 120: clone
   movl $120, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret