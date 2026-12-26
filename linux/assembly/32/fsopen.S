.section .text
.global __asc_fsopen

__asc_fsopen:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 430: fsopen
   movl $430, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret