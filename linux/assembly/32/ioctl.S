.section .text
.global __asc_ioctl

__asc_ioctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 54: ioctl
   movl $54, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret