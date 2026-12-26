.section .text
.global __asc_readahead

__asc_readahead:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 225: readahead
   movl $225, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret