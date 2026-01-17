CC = clang
ARCH_FLAGS = -mcpu=cortex-m0plus -mthumb
CFLAGS = --target=arm-none-eabi $(ARCH_FLAGS) -Wall -ffreestanding -nostdlib \
         -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables \
         -Ihw/cmsis -Ihw/samd21 -D__SAMD21G18A__

LDFLAGS = -T samd21.ld -nostdlib -Wl,--section-start=.text=0x00002000 -fuse-ld=lld

# Get libgcc path from arm-none-eabi-gcc
LIBGCC_PATH = $(shell arm-none-eabi-gcc -mcpu=cortex-m0plus -mthumb -print-libgcc-file-name)

C_SOURCES = startup_samd21.c hal.c runtime.c main.c clock.c
MLIR_SOURCES = uiua.mlir
OBJECTS = $(C_SOURCES:.c=.o) $(MLIR_SOURCES:.mlir=.o)

all: blink.bin

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.mlir
	mlir-opt --convert-func-to-llvm --convert-arith-to-llvm $< | \
	  mlir-translate --mlir-to-llvmir | \
	  $(CC) $(CFLAGS) -c -x ir - -o $@.tmp
	arm-none-eabi-objcopy -R .ARM.exidx -R .ARM.extab $@.tmp $@
	rm -f $@.tmp

blink.elf: $(OBJECTS)
	$(CC) --target=arm-none-eabi $(ARCH_FLAGS) $(LDFLAGS) $(OBJECTS) $(LIBGCC_PATH) -o $@

blink.bin: blink.elf
	arm-none-eabi-objcopy -O binary $< $@

clean:
	rm -f *.o *.elf *.bin *.ll *.tmp

.PHONY: all clean
