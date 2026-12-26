.section .text
.global __asc_epoll_pwait2

__asc_epoll_pwait2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 441: epoll_pwait2
   movl $441, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret