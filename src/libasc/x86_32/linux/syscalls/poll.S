.section .text
.global __asc_poll

__asc_poll:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 168: poll
   movl $168, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret