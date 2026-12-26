.section .text
.global __asc_settimeofday

__asc_settimeofday:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 79: settimeofday
   movl $79, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret