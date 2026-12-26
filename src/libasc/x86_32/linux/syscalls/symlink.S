.section .text
.global __asc_symlink

__asc_symlink:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 83: symlink
   movl $83, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret