.section .text
.global __asc_vfork

__asc_vfork:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 190: vfork
   movl $190, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret