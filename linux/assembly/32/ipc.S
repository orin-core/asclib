.section .text
.global __asc_ipc

__asc_ipc:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 117: ipc
   movl $117, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret