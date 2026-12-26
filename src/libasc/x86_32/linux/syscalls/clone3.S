.section .text
.global __asc_clone3

__asc_clone3:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 435: clone3
   movl $435, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret