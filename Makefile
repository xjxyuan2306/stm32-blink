TARGET = blink
CC = arm-none-eabi-gcc
AS = arm-none-eabi-as
OBJCOPY = arm-none-eabi-objcopy

CFLAGS = -mcpu=cortex-m3 -mthumb -Wall -O2 -nostdlib -ffreestanding
LDFLAGS = -T linker.ld -nostartfiles -Wl,--gc-sections

all: $(TARGET).bin

$(TARGET).elf: main.c startup.s
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@

flash: $(TARGET).bin
	st-flash write $< 0x08000000

clean:
	rm -f $(TARGET).elf $(TARGET).bin

.PHONY: all flash clean
