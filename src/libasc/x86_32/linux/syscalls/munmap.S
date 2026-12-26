.section .text
.global __asc_munmap

__asc_munmap:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 91: munmap
   movl $91, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret