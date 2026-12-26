.section .text
.global __asc_chroot

__asc_chroot:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 61: chroot
   movl $61, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret