.section .text
.global __asc_pidfd_send_signal

__asc_pidfd_send_signal:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 424: pidfd_send_signal
   movl $424, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret