.section .text
.global __asc_ulimit

__asc_ulimit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 58: ulimit
   movl $58, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret