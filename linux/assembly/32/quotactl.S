.section .text
.global __asc_quotactl

__asc_quotactl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 131: quotactl
   movl $131, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret