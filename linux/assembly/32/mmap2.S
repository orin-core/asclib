.section .text
.global __asc_mmap2

__asc_mmap2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 192: mmap2
   movl $192, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret