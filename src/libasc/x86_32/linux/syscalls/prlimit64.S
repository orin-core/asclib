.section .text
.global __asc_prlimit64

__asc_prlimit64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 340: prlimit64
   movl $340, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret