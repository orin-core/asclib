.section .text
.global __asc_waitpid

__asc_waitpid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 7: waitpid
   movl $7, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret