.section .text
.global __asc_symlinkat

__asc_symlinkat:
   # save some stuff
   pushl %ebx
   # rc a1
   # .  04

    movl 4(%esp), %ebx

   # syscall 304: symlinkat
   movl $304, %eax

   # syscall
   int $0x80

   popl %ebx

   # return
   ret