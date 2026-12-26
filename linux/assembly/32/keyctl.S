.section .text
.global __asc_keyctl

__asc_keyctl:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 288: keyctl
   movl $288, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret