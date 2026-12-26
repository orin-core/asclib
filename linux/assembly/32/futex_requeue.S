.section .text
.global __asc_futex_requeue

__asc_futex_requeue:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 456: futex_requeue
   movl $456, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret