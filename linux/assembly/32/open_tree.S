.section .text
.global __asc_open_tree

__asc_open_tree:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 428: open_tree
   movl $428, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret