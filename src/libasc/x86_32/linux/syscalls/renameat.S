.section .text
.global __asc_renameat

__asc_renameat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 302: renameat
   movl $302, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret