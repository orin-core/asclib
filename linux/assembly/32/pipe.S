.section .text
.global __asc_pipe

__asc_pipe:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 42: pipe
   movl $42, %eax

   # syscall
   int $0x80

   # return
   ret
