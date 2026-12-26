.section .text
.global __asc_getpid

__asc_getpid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 20: getpid
   movl $20, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret