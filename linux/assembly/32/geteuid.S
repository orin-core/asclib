.section .text
.global __asc_geteuid

__asc_geteuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 49: geteuid
   movl $49, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret