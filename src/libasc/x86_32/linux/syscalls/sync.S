.section .text
.global __asc_sync

__asc_sync:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 36: sync
   movl $36, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret