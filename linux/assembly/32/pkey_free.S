.section .text
.global __asc_pkey_free

__asc_pkey_free:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 382: pkey_free
   movl $382, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret