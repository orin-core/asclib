.section .text
.global __asc_pkey_alloc

__asc_pkey_alloc:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 381: pkey_alloc
   movl $381, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret