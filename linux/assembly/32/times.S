.section .text
.global __asc_times

__asc_times:
   # rc a1
   # .  0

    movl 4(%esp), %ebx

   # syscall 43: times
   movl $43, %eax

   # syscall
   int $0x80

   # return
   ret
