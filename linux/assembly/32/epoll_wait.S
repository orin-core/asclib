.section .text
.global __asc_epoll_wait

__asc_epoll_wait:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 256: epoll_wait
   movl $256, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret