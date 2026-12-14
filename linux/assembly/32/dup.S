.section .text
.global __asc_dup

__asc_dup:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 41: dup
   movl $41, %eax

   # syscall
   int $0x80

   # return
   ret
