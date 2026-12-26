.section .text
.global __asc_seccomp

__asc_seccomp:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 354: seccomp
   movl $354, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret