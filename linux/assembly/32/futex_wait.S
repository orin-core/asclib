.section .text
.global __asc_futex_wait

__asc_futex_wait:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 455: futex_wait
   movl $455, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret