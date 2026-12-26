.section .text
.global __asc_times

__asc_times:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 43: times
   movl $43, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret