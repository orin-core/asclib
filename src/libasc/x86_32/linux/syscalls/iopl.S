.section .text
.global __asc_iopl

__asc_iopl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 110: iopl
   movl $110, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret