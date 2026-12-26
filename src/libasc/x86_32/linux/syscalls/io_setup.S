.section .text
.global __asc_io_setup

__asc_io_setup:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 245: io_setup
   movl $245, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret