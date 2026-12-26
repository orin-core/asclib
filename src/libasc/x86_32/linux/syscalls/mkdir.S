.section .text
.global __asc_mkdir

__asc_mkdir:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 39: mkdir
   movl $39, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret