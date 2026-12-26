.section .text
.global __asc_gettimeofday

__asc_gettimeofday:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 78: gettimeofday
   movl $78, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret