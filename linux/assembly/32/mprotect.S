.section .text
.global __asc_mprotect

__asc_mprotect:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 125: mprotect
   movl $125, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret