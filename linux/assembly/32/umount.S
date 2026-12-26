.section .text
.global __asc_umount

__asc_umount:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 22: umount
   movl $22, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret