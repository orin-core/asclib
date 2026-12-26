.section .text
.global __asc_timer_create

__asc_timer_create:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 259: timer_create
   movl $259, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret