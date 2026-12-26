.section .text
.global __asc_setfsuid

__asc_setfsuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 138: setfsuid
   movl $138, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret