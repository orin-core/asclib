.section .text
.global __asc_epoll_ctl

__asc_epoll_ctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 255: epoll_ctl
   movl $255, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret