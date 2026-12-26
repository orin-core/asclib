.section .text
.global __asc_fspick

__asc_fspick:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 433: fspick
   movl $433, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret