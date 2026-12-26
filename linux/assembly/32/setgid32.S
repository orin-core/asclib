.section .text
.global __asc_setgid32

__asc_setgid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 214: setgid32
   movl $214, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret