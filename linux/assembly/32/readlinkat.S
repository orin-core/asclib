.section .text
.global __asc_readlinkat

__asc_readlinkat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 305: readlinkat
   movl $305, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret