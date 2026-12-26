.section .text
.global __asc_wait4

__asc_wait4:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 114: wait4
   movl $114, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret