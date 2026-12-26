.section .text
.global __asc_flock

__asc_flock:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 143: flock
   movl $143, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret