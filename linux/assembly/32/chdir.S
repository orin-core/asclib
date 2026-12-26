.section .text
.global __asc_chdir

__asc_chdir:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 12: chdir
   movl $12, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret