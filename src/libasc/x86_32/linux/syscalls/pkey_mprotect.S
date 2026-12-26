.section .text
.global __asc_pkey_mprotect

__asc_pkey_mprotect:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 380: pkey_mprotect
   movl $380, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret