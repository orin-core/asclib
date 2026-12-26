.section .text
.global __asc_eventfd

__asc_eventfd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 323: eventfd
   movl $323, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret