.section .text
.global __asc_fchmodat

__asc_fchmodat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 306: fchmodat
   movl $306, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret