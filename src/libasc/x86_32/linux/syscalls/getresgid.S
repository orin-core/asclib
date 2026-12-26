.section .text
.global __asc_getresgid

__asc_getresgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 171: getresgid
   movl $171, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret