.section .text
.global __asc_getresuid

__asc_getresuid:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 165: getresuid
   movl $165, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret