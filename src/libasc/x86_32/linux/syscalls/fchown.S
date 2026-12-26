.section .text
.global __asc_fchown

__asc_fchown:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 95: fchown
   movl $95, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret