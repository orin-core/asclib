.section .text
.global __asc_sendfile

__asc_sendfile:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 187: sendfile
   movl $187, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret