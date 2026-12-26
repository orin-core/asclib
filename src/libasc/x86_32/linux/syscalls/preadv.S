.section .text
.global __asc_preadv

__asc_preadv:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 333: preadv
   movl $333, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret