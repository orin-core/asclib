.section .text
.global __asc_accept4

__asc_accept4:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 364: accept4
   movl $364, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret