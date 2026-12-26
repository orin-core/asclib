.section .text
.global __asc_setpgid

__asc_setpgid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 57: setpgid
   movl $57, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret