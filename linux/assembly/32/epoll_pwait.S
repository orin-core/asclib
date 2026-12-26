.section .text
.global __asc_epoll_pwait

__asc_epoll_pwait:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 319: epoll_pwait
   movl $319, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret