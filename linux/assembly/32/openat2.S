.section .text
.global __asc_openat2

__asc_openat2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 437: openat2
   movl $437, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret