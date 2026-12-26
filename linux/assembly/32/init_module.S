.section .text
.global __asc_init_module

__asc_init_module:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 128: init_module
   movl $128, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret