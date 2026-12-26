.section .text
.global __asc_mknodat

__asc_mknodat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 297: mknodat
   movl $297, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret