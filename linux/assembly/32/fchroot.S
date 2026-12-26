.section .text
.global __asc_fchroot

__asc_fchroot:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 472: fchroot
   movl $472, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret