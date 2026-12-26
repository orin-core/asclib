.section .text
.global __asc_io_uring_register

__asc_io_uring_register:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 427: io_uring_register
   movl $427, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret