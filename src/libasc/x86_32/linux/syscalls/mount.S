.section .text
.global __asc_mount

__asc_mount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 21: mount
   movl $21, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret