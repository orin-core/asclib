.section .text
.global __asc_shmat

__asc_shmat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 397: shmat
   movl $397, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret