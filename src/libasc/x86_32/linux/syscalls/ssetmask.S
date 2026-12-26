.section .text
.global __asc_ssetmask

__asc_ssetmask:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 69: ssetmask
   movl $69, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret