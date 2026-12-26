.section .text
.global __asc_pwrite64

__asc_pwrite64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 181: pwrite64
   movl $181, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret