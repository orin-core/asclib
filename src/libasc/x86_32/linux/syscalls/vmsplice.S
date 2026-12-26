.section .text
.global __asc_vmsplice

__asc_vmsplice:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 316: vmsplice
   movl $316, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret