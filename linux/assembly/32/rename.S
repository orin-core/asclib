.section .text
.global __asc_rename

__asc_rename:
   # rc a1 a2
   # .  0 0

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx

   # syscall 38: rename
   movl $38, %eax

   # syscall
   int $0x80

   # return
   ret
