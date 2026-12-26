.section .text
.global __asc_setresgid

__asc_setresgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 170: setresgid
   movl $170, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret