.section .text
.global __asc__newselect

__asc__newselect:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 142: _newselect
   movl $142, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret