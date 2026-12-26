.section .text
.global __asc_utimensat_time64

__asc_utimensat_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 412: utimensat_time64
   movl $412, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret