.section .text
.global __asc_eventfd2

__asc_eventfd2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 328: eventfd2
   movl $328, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret