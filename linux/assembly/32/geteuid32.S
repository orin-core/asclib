.section .text
.global __asc_geteuid32

__asc_geteuid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 201: geteuid32
   movl $201, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret