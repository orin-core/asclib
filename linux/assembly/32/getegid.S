.section .text
.global __asc_getegid

__asc_getegid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 50: getegid
   movl $50, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret