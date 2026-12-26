.section .text
.global __asc_mlockall

__asc_mlockall:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 152: mlockall
   movl $152, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret