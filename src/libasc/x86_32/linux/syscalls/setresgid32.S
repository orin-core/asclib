.section .text
.global __asc_setresgid32

__asc_setresgid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 210: setresgid32
   movl $210, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret