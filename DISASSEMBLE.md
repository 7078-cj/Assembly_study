# 🧭 Minimal Disassembly Commands

## 🧱 Build (ARM example)

```bash
arm-linux-gnueabi-as program.s -o program.o
arm-linux-gnueabi-ld program.o -o program
```

---

## 🔍 Disassemble (objdump)

```bash
objdump -d program
```

ARM-specific:

```bash
arm-linux-gnueabi-objdump -d program
```

---

## 🐞 Check GDB Version

```bash
gdb --version
```

Multi-arch GDB (recommended):

```bash
gdb-multiarch --version
```

---

## 🐞 Debug (GDB multi-arch)

```bash
gdb-multiarch program
```

Inside GDB:

```gdb
set architecture arm
disassemble _start
```

---

## ▶️ Run ARM binary

```bash
qemu-arm ./program
```

---

## 🔗 Remote debug (QEMU + GDB)

Terminal 1:

```bash
qemu-arm -g 1234 ./program
```

Terminal 2:

```bash
gdb-multiarch program
```

Inside GDB:

```gdb
target remote localhost:1234
```
