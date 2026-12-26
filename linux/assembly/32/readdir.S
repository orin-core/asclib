.section .text
.global __asc_readdir

__asc_readdir:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 89: readdir
   movl $89, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret