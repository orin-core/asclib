.section .text
.global __asc_sysfs

__asc_sysfs:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 135: sysfs
   movl $135, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret