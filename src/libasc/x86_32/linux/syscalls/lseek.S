.section .text
.global __asc_lseek

__asc_lseek:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 19: lseek
   movl $19, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret