.section .text
.global __asc_io_uring_enter

__asc_io_uring_enter:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 426: io_uring_enter
   movl $426, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret