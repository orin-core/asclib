.section .text
.global __asc_mmap

__asc_mmap:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 90: mmap
   movl $90, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret