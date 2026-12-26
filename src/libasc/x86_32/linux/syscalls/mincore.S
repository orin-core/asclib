.section .text
.global __asc_mincore

__asc_mincore:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 218: mincore
   movl $218, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret