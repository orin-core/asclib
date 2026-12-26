.section .text
.global __asc_socketcall

__asc_socketcall:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 102: socketcall
   movl $102, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret