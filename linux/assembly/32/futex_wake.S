.section .text
.global __asc_futex_wake

__asc_futex_wake:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 454: futex_wake
   movl $454, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret