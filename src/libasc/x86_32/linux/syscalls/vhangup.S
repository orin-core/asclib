.section .text
.global __asc_vhangup

__asc_vhangup:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 111: vhangup
   movl $111, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret