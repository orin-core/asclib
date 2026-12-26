.section .text
.global __asc_memfd_secret

__asc_memfd_secret:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 447: memfd_secret
   movl $447, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret