.section .text
.global __asc_lchown

__asc_lchown:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 16: lchown
   movl $16, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret