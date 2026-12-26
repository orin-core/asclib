.section .text
.global __asc_modify_ldt

__asc_modify_ldt:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 123: modify_ldt
   movl $123, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret