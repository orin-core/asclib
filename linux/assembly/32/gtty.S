.section .text
.global __asc_gtty

__asc_gtty:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 32: gtty
   movl $32, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret