.section .text
.global __asc_ustat

__asc_ustat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 62: ustat
   movl $62, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret