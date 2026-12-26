.section .text
.global __asc_access

__asc_access:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 33: access
   movl $33, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret