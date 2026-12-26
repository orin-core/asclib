.section .text
.global __asc_query_module

__asc_query_module:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 167: query_module
   movl $167, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret