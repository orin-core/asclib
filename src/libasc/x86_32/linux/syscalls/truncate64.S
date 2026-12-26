.section .text
.global __asc_truncate64

__asc_truncate64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 193: truncate64
   movl $193, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret