.section .text
.global __asc_epoll_create

__asc_epoll_create:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 254: epoll_create
   movl $254, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret