.section .text
.global __asc_ugetrlimit

__asc_ugetrlimit:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 191: ugetrlimit
   movl $191, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret