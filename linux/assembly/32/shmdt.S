.section .text
.global __asc_shmdt

__asc_shmdt:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 398: shmdt
   movl $398, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret