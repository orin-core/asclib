.section .text
.global __asc_stat

__asc_stat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 106: stat
   movl $106, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret