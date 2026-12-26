.section .text
.global __asc_pipe

__asc_pipe:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 42: pipe
   movl $42, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret