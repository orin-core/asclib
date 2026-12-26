.section .text
.global __asc_sigprocmask

__asc_sigprocmask:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 126: sigprocmask
   movl $126, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret