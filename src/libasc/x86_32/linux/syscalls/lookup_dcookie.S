.section .text
.global __asc_lookup_dcookie

__asc_lookup_dcookie:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 253: lookup_dcookie
   movl $253, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret