.section .text
.global __asc_execve

__asc_execve:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 11: execve
   movl $11, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret