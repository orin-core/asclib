.section .text
.global __asc_prctl

__asc_prctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 172: prctl
   movl $172, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret