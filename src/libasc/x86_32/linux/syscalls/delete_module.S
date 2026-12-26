.section .text
.global __asc_delete_module

__asc_delete_module:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 129: delete_module
   movl $129, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret