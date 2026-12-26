.section .text
.global __asc_oldfstat

__asc_oldfstat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 28: oldfstat
   movl $28, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret