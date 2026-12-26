.section .text
.global __asc_oldolduname

__asc_oldolduname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 59: oldolduname
   movl $59, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret