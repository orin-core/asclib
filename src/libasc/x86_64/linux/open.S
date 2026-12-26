.section .text
.global __asc_open

__asc_open:
   # syscall 2: open
   movq $2, %rax

   # syscall
   syscall

   # return
   ret