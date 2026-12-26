.section .text
.global __asc_pidfd_open

__asc_pidfd_open:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 434: pidfd_open
   movl $434, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret