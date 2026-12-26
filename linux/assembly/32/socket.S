.section .text
.global __asc_socket

__asc_socket:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 359: socket
   movl $359, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret