.section .text
.global __asc_connect

__asc_connect:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 362: connect
   movl $362, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret