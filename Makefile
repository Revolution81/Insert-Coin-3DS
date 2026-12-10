# Insert Coin - 3DS edition.
#   make            build/InsertCoin.3dsx  (needs devkitPro: devkitARM, libctru, 3dstools)
#   make cia        build/InsertCoin.cia   (also makerom and bannertool)
# The shared code is the engine/ submodule (Insert-Coin-Consoles):
#   git clone --recursive ...   or   git submodule update --init
IC        := engine
include $(IC)/common.mk

DEVKITPRO ?= /opt/devkitpro
export DEVKITPRO
CTRULIB   ?= $(DEVKITPRO)/libctru
TOOLS     := $(DEVKITPRO)/tools/bin
ARM       := $(DEVKITPRO)/devkitARM/bin/arm-none-eabi-
OUT       := build

ARCH3    := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft
CFLAGS3  := -g -O2 -mword-relocations -ffunction-sections -fno-strict-aliasing $(ARCH3) $(WARN) \
            -D__3DS__ -DIC_3DS -DIC_ARGON2_WORKERS $(LIBDEFS) -I$(CTRULIB)/include $(INCS)
LDFLAGS3 := -specs=3dsx.specs -g $(ARCH3) -Wl,-Map,$(OUT)/InsertCoin3ds.map -Wl,--gc-sections
OBJ3     := $(patsubst %.c,$(OUT)/3ds/%.o,$(CORE) $(APP) src/plat_3ds.c)

all: $(OUT)/InsertCoin.3dsx

$(IC)/common.mk:
	@echo "engine/ is empty: run  git submodule update --init" && false

$(OUT)/3ds/%.o: %.c $(HDRS)
	@mkdir -p $(dir $@)
	$(ARM)gcc $(CFLAGS3) -c -o $@ $<

$(OUT)/InsertCoin3ds.elf: $(OBJ3)
	$(ARM)gcc $(LDFLAGS3) -o $@ $(OBJ3) -L$(CTRULIB)/lib -lctru -lm

$(OUT)/InsertCoin.smdh: $(IC)/src/version.h icon48.png
	$(TOOLS)/smdhtool --create "$(APP_TITLE)" "Bitcoin wallet v$(APP_VERSION)" "$(APP_AUTHOR)" icon48.png $@

$(OUT)/InsertCoin.3dsx: $(OUT)/InsertCoin3ds.elf $(OUT)/InsertCoin.smdh
	$(TOOLS)/3dsxtool $< $@ --smdh=$(OUT)/InsertCoin.smdh

# The installable CIA: the same program, a HOME Menu banner (the title
# screen, cia/banner.png) and the title fanfare as its jingle
# (cia/jingle.wav, from tools/jingle.c: make cia-assets).
MAKEROM    ?= makerom
BANNERTOOL ?= bannertool

cia: $(OUT)/InsertCoin.cia

cia-assets: cia/jingle.wav
cia/jingle.wav: tools/jingle.c $(IC)/src/sound.c $(IC)/src/sound.h
	@mkdir -p $(OUT)
	$(CC) -O2 -DIC_3DS $(INCS) tools/jingle.c $(IC)/src/sound.c -lm -o $(OUT)/jingle
	$(OUT)/jingle $@

$(OUT)/InsertCoin.bnr: cia/banner.png cia/jingle.wav
	$(BANNERTOOL) makebanner -i cia/banner.png -a cia/jingle.wav -o $@

$(OUT)/InsertCoin.icn: icon48.png $(IC)/src/version.h
	$(BANNERTOOL) makesmdh -s "$(APP_TITLE)" -l "Bitcoin wallet v$(APP_VERSION)" -p "$(APP_AUTHOR)" -i icon48.png -o $@

$(OUT)/InsertCoin.cia: $(OUT)/InsertCoin3ds.elf $(OUT)/InsertCoin.bnr $(OUT)/InsertCoin.icn cia/InsertCoin.rsf
	$(MAKEROM) -f cia -o $@ -target t -exefslogo -elf $(OUT)/InsertCoin3ds.elf -rsf cia/InsertCoin.rsf \
		-banner $(OUT)/InsertCoin.bnr -icon $(OUT)/InsertCoin.icn -major $(word 1,$(subst ., ,$(APP_VERSION))) \
		-minor $(word 2,$(subst ., ,$(APP_VERSION))) -micro $(word 3,$(subst ., ,$(APP_VERSION)))

clean:
	rm -rf $(OUT)

.PHONY: all cia cia-assets clean
