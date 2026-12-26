.section .text
.global __asc_read

__asc_read:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 3: read
   movl $3, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret