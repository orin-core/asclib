.section .text
.global __asc_io_uring_setup

__asc_io_uring_setup:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 425: io_uring_setup
   movl $425, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret