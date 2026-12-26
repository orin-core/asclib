.section .text
.global __asc_fchdir

__asc_fchdir:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 133: fchdir
   movl $133, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret