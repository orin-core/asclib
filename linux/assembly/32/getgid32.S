.section .text
.global __asc_getgid32

__asc_getgid32:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 200: getgid32
   movl $200, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret