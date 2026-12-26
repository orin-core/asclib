.section .text
.global __asc_afs_syscall

__asc_afs_syscall:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 137: afs_syscall
   movl $137, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret