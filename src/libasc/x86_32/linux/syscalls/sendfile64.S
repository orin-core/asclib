.section .text
.global __asc_sendfile64

__asc_sendfile64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 239: sendfile64
   movl $239, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret