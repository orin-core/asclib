.section .text
.global __asc_set_tid_address

__asc_set_tid_address:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 258: set_tid_address
   movl $258, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret