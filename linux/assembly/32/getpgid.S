.section .text
.global __asc_getpgid

__asc_getpgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 132: getpgid
   movl $132, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret