.section .text
.global __asc_statfs

__asc_statfs:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 99: statfs
   movl $99, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret