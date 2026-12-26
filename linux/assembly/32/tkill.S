.section .text
.global __asc_tkill

__asc_tkill:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 238: tkill
   movl $238, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret