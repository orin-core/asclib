.section .text
.global __asc_io_pgetevents_time64

__asc_io_pgetevents_time64:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 416: io_pgetevents_time64
   movl $416, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret