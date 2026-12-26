.section .text
.global __asc_open_tree_attr

__asc_open_tree_attr:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 467: open_tree_attr
   movl $467, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret