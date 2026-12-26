.section .text
.global __asc_umount2

__asc_umount2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 52: umount2
   movl $52, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret