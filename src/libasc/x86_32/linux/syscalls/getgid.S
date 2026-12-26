.section .text
.global __asc_getgid

__asc_getgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 47: getgid
   movl $47, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret