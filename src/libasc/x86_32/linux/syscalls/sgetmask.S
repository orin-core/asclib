.section .text
.global __asc_sgetmask

__asc_sgetmask:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 68: sgetmask
   movl $68, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret