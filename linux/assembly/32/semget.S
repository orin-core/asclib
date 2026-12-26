.section .text
.global __asc_semget

__asc_semget:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 393: semget
   movl $393, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret