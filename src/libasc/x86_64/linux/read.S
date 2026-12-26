.section .text
.global __asc_read

__asc_read:
   # syscall 0: read
   movq $0, %rax

   # syscall
   syscall

   # return
   ret