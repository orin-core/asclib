.section .text
.global __asc_capset

__asc_capset:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 185: capset
   movl $185, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret