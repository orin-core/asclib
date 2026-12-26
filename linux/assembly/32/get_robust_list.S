.section .text
.global __asc_get_robust_list

__asc_get_robust_list:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 312: get_robust_list
   movl $312, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret