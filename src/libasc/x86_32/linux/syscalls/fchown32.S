.section .text
.global __asc_fchown32

__asc_fchown32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 207: fchown32
   movl $207, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret