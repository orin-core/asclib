.section .text
.global __asc_rseq

__asc_rseq:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 386: rseq
   movl $386, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret