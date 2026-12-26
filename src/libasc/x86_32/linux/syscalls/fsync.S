.section .text
.global __asc_fsync

__asc_fsync:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 118: fsync
   movl $118, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret