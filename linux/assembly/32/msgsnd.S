.section .text
.global __asc_msgsnd

__asc_msgsnd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 400: msgsnd
   movl $400, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret