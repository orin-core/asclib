.section .text
.global __asc_listen

__asc_listen:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 363: listen
   movl $363, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret