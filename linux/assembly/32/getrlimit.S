.section .text
.global __asc_getrlimit

__asc_getrlimit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 76: getrlimit
   movl $76, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret