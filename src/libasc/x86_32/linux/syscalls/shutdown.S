.section .text
.global __asc_shutdown

__asc_shutdown:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 373: shutdown
   movl $373, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret