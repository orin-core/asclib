.section .text
.global __asc_link

__asc_link:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 9: link
   movl $9, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret