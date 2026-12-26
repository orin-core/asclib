.section .text
.global __asc_getrusage

__asc_getrusage:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 77: getrusage
   movl $77, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret