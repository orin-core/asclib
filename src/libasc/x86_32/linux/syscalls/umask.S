.section .text
.global __asc_umask

__asc_umask:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 60: umask
   movl $60, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret