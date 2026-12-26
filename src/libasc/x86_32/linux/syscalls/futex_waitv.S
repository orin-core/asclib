.section .text
.global __asc_futex_waitv

__asc_futex_waitv:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 449: futex_waitv
   movl $449, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret