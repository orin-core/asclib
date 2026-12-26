.section .text
.global __asc_bdflush

__asc_bdflush:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 134: bdflush
   movl $134, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret