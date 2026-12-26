.section .text
.global __asc_quotactl_fd

__asc_quotactl_fd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 443: quotactl_fd
   movl $443, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret