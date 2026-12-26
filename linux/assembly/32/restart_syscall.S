.section .text
.global __asc_restart_syscall

__asc_restart_syscall:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 0: restart_syscall
   movl $0, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret