.section .text
.global __asc_madvise

__asc_madvise:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 219: madvise
   movl $219, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret