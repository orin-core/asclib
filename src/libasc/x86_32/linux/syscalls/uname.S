.section .text
.global __asc_uname

__asc_uname:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 122: uname
   movl $122, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret