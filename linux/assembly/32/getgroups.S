.section .text
.global __asc_getgroups

__asc_getgroups:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 80: getgroups
   movl $80, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret