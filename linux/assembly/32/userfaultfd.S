.section .text
.global __asc_userfaultfd

__asc_userfaultfd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 374: userfaultfd
   movl $374, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret