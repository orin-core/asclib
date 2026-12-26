.section .text
.global __asc_getgroups32

__asc_getgroups32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 205: getgroups32
   movl $205, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret