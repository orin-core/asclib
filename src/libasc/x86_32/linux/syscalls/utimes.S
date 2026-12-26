.section .text
.global __asc_utimes

__asc_utimes:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 271: utimes
   movl $271, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret