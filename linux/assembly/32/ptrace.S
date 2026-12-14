.section .text
.global __asc_ptrace

__asc_ptrace:
   # rc a1 a2 a3 a4
   # .  0 0 12 16

    movl 4(%esp), %ebx
    movl 8(%esp), %ecx
    movl 12(%esp), %edi
    movl 16(%esp), %esi

   # syscall 26: ptrace
   movl $26, %eax

   # syscall
   int $0x80

   # return
   ret
