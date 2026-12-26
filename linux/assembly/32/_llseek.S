.section .text
.global __asc__llseek

__asc__llseek:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 140: _llseek
   movl $140, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret