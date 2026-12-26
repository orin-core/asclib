.section .text
.global __asc_write

__asc_write:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 4: write
   movl $4, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret