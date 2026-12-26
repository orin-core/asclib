.section .text
.global __asc_msync

__asc_msync:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 144: msync
   movl $144, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret