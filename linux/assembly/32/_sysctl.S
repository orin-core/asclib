.section .text
.global __asc__sysctl

__asc__sysctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 149: _sysctl
   movl $149, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret