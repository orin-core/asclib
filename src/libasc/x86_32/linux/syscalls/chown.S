.section .text
.global __asc_chown

__asc_chown:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 182: chown
   movl $182, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret