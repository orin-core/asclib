.section .text
.global __asc_shmctl

__asc_shmctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 396: shmctl
   movl $396, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret