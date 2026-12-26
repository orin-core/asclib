.section .text
.global __asc_unshare

__asc_unshare:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 310: unshare
   movl $310, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret