.section .text
.global __asc_sendmsg

__asc_sendmsg:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 370: sendmsg
   movl $370, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret