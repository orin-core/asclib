.section .text
.global __asc_fsconfig

__asc_fsconfig:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 431: fsconfig
   movl $431, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret