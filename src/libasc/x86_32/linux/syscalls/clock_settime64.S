.section .text
.global __asc_clock_settime64

__asc_clock_settime64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 404: clock_settime64
   movl $404, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret