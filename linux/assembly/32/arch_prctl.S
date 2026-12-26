.section .text
.global __asc_arch_prctl

__asc_arch_prctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 384: arch_prctl
   movl $384, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret