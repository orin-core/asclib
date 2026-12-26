.section .text
.global __asc_olduname

__asc_olduname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 109: olduname
   movl $109, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret