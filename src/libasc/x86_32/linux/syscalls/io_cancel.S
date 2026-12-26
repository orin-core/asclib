.section .text
.global __asc_io_cancel

__asc_io_cancel:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 249: io_cancel
   movl $249, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret