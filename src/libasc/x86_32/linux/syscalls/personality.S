.section .text
.global __asc_personality

__asc_personality:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 136: personality
   movl $136, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret