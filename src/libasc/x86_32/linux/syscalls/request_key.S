.section .text
.global __asc_request_key

__asc_request_key:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 287: request_key
   movl $287, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret