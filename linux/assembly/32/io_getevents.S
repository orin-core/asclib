.section .text
.global __asc_io_getevents

__asc_io_getevents:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 247: io_getevents
   movl $247, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret