.section .text
.global __asc_stty

__asc_stty:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 31: stty
   movl $31, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret