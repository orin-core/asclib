.section .text
.global __asc_ftruncate

__asc_ftruncate:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 93: ftruncate
   movl $93, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret