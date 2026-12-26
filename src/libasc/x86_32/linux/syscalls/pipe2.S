.section .text
.global __asc_pipe2

__asc_pipe2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 331: pipe2
   movl $331, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret