.section .text
.global __asc_pread64

__asc_pread64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 180: pread64
   movl $180, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret