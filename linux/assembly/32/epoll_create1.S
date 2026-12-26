.section .text
.global __asc_epoll_create1

__asc_epoll_create1:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 329: epoll_create1
   movl $329, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret