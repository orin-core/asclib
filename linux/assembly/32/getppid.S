.section .text
.global __asc_getppid

__asc_getppid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 64: getppid
   movl $64, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret