.section .text
.global __asc_vm86

__asc_vm86:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 166: vm86
   movl $166, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret