.section .text
.global __asc_process_mrelease

__asc_process_mrelease:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 448: process_mrelease
   movl $448, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret