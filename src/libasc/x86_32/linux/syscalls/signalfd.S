.section .text
.global __asc_signalfd

__asc_signalfd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 321: signalfd
   movl $321, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret