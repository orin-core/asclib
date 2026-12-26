.section .text
.global __asc_linkat

__asc_linkat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 303: linkat
   movl $303, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret