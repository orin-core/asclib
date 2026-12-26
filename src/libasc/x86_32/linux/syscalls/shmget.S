.section .text
.global __asc_shmget

__asc_shmget:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 395: shmget
   movl $395, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret