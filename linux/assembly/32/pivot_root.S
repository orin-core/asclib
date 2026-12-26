.section .text
.global __asc_pivot_root

__asc_pivot_root:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 217: pivot_root
   movl $217, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret