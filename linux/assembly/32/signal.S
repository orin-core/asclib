.section .text
.global __asc_signal

__asc_signal:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 48: signal
   movl $48, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret