.section .text
.global __asc_fallocate

__asc_fallocate:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 324: fallocate
   movl $324, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret