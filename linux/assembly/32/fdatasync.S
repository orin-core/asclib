.section .text
.global __asc_fdatasync

__asc_fdatasync:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 148: fdatasync
   movl $148, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret