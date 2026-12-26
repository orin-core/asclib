.section .text
.global __asc_futex_time64

__asc_futex_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 422: futex_time64
   movl $422, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret