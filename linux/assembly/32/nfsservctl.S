.section .text
.global __asc_nfsservctl

__asc_nfsservctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 169: nfsservctl
   movl $169, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret