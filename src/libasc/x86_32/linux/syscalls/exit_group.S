.section .text
.global __asc_exit_group

__asc_exit_group:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 252: exit_group
   movl $252, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret