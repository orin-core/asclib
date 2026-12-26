.section .text
.global __asc_listns

__asc_listns:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 470: listns
   movl $470, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret