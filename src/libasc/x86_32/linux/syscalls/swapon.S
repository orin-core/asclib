.section .text
.global __asc_swapon

__asc_swapon:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 87: swapon
   movl $87, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret