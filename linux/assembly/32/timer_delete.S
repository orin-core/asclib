.section .text
.global __asc_timer_delete

__asc_timer_delete:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 263: timer_delete
   movl $263, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret