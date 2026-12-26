.section .text
.global __asc_fstat

__asc_fstat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 108: fstat
   movl $108, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret