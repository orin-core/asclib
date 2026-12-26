.section .text
.global __asc_ptrace

__asc_ptrace:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 26: ptrace
   movl $26, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret