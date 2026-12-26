.section .text
.global __asc_syslog

__asc_syslog:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 103: syslog
   movl $103, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret