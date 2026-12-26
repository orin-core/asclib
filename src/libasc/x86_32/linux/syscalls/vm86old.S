.section .text
.global __asc_vm86old

__asc_vm86old:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 113: vm86old
   movl $113, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret