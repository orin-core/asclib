.section .text
.global __asc_add_key

__asc_add_key:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 286: add_key
   movl $286, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret