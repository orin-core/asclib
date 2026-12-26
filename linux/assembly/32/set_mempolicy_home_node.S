.section .text
.global __asc_set_mempolicy_home_node

__asc_set_mempolicy_home_node:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 450: set_mempolicy_home_node
   movl $450, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret