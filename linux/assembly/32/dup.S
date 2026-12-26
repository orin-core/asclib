.section .text
.global __asc_dup

__asc_dup:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 41: dup
   movl $41, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret