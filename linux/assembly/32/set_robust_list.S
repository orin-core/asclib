.section .text
.global __asc_set_robust_list

__asc_set_robust_list:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 311: set_robust_list
   movl $311, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret