.section .text
.global __asc_create_module

__asc_create_module:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 127: create_module
   movl $127, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret