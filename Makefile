# Компілятор та інструменти
CC = arm-none-eabi-gcc
LD = arm-none-eabi-ld
OBJCOPY = arm-none-eabi-objcopy
GDB = arm-none-eabi-gdb
QEMU = qemu-system-arm

# Цільовий файл
TARGET = firmware
LSCRIPT = lscript.ld

# Вихідні файли
START_S = start.S
MAIN_S = lab1.S

# Правила
all: $(TARGET).elf

# Компіляція та лінковка
$(TARGET).elf: $(START_S) $(MAIN_S)
	$(CC) -mthumb -mcpu=cortex-m4 -nostdlib -T $(LSCRIPT) -o $@ $^

# Запуск QEMU в режимі очікування GDB
qemu: $(TARGET).elf
	$(QEMU) -M lm3s6965evb -nographic -kernel $(TARGET).elf -s -S

# Очищення
clean:
	rm -f $(TARGET).elf

# Запуск GDB
gdb: $(TARGET).elf
	$(GDB) $^
