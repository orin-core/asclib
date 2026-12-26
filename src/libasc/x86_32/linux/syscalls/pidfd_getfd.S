.section .text
.global __asc_pidfd_getfd

__asc_pidfd_getfd:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 438: pidfd_getfd
   movl $438, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret