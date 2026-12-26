.section .text
.global __asc_ppoll

__asc_ppoll:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 309: ppoll
   movl $309, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret