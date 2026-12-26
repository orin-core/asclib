.section .text
.global __asc_truncate

__asc_truncate:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 92: truncate
   movl $92, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret