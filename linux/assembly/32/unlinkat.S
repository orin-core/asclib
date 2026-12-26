.section .text
.global __asc_unlinkat

__asc_unlinkat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 301: unlinkat
   movl $301, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret