.section .text
.global __asc_sysinfo

__asc_sysinfo:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 116: sysinfo
   movl $116, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret