# 🧠 ARM Assembly Build (WSL + QEMU)

## ⚠️ Reminder

Run everything inside **WSL (Ubuntu/Linux)**, not Windows CMD or PowerShell.

---

# ⚙️ Assemble

```bash
arm-linux-gnueabi-as <assembly file>.asm -o hello.o   (output: object file)
```

📌 Why this file exists:

* Converts your `.asm` source into **machine code**
* Produces `hello.o`, which is a **relocatable object file**
* Not executable yet (no entry point, no final memory layout)

---

# 🔗 Link

```bash
arm-linux-gnueabi-ld hello.o -o hello   (output: executable binary)
```

📌 Why this step exists:

* Takes `.o` file and builds a full program
* Resolves addresses and entry point (`_start`)
* Produces final **ELF executable**

---

# 🚀 Run

```bash
qemu-arm ./hello
```

📌 Why this works:

* QEMU emulates an ARM CPU
* Executes the ARM ELF binary on your x86 WSL system
