.section .text
.global __asc_write

__asc_write:
   # syscall 1: write
   movq $1, %rax

   # syscall
   syscall

   # return
   ret