.section .text
.global __asc_io_pgetevents

__asc_io_pgetevents:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 385: io_pgetevents
   movl $385, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret