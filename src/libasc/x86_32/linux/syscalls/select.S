.section .text
.global __asc_select

__asc_select:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 82: select
   movl $82, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret