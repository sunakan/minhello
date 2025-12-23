.intel_syntax noprefix
.global _start

_start:
    # write(1, msg, 10)
    mov rax, 1          # __NR_write
    mov rdi, 1          # fd = stdout
    lea rsi, [rip+msg]  # buf
    mov rdx, 10         # len
    syscall

    # exit(0)
    mov rax, 60         # __NR_exit
    xor rdi, rdi        # status = 0
    syscall

msg:
    .ascii "helloworld"
