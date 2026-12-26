.section .text
.global __asc_lchown32

__asc_lchown32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 198: lchown32
   movl $198, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret