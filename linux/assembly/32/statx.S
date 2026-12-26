.section .text
.global __asc_statx

__asc_statx:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 383: statx
   movl $383, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret