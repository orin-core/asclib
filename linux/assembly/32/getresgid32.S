.section .text
.global __asc_getresgid32

__asc_getresgid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 211: getresgid32
   movl $211, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret