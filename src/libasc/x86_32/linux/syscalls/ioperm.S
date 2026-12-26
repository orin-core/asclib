.section .text
.global __asc_ioperm

__asc_ioperm:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 101: ioperm
   movl $101, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret