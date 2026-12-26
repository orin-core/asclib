.section .text
.global __asc_semctl

__asc_semctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 394: semctl
   movl $394, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret