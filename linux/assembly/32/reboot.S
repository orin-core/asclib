.section .text
.global __asc_reboot

__asc_reboot:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 88: reboot
   movl $88, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret