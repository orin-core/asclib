.section .text
.global __asc_kill

__asc_kill:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 37: kill
   movl $37, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret