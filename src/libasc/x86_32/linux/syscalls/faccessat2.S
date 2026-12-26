.section .text
.global __asc_faccessat2

__asc_faccessat2:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 439: faccessat2
   movl $439, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret