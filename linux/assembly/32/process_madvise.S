.section .text
.global __asc_process_madvise

__asc_process_madvise:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 440: process_madvise
   movl $440, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret