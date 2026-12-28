.global __asc_argc
.global __asc_argv
.global __asc_envp
.global __asc_auxv

__asc_argc:
    .long 0

__asc_argv:
    .long 0

__asc_envp:
    .long 0

__asc_auxv:
    .long 0

.section .text
.global _start

_start:
    

    call Main