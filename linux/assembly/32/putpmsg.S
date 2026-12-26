.section .text
.global __asc_putpmsg

__asc_putpmsg:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 189: putpmsg
   movl $189, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret