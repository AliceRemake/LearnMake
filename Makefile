MAKEFLAGS += --no-print-directory

SRC_DIR = src
BIN_DIR = bin
INC_DIR = $(SRC_DIR)/inc

LIB_FILES = $(wildcard $(SRC_DIR)/lib/*.c)
OBJ_FILES = $(patsubst $(SRC_DIR)/%.c,$(BIN_DIR)/%.o,$(LIB_FILES))

CFLAGS = -Wall -Wextra -I$(INC_DIR)

all: main
	compiledb -n -o $(BIN_DIR)/compile_commands.json make

run: main
	@./main

main: main.o $(OBJ_FILES)
	$(CC) $(CFLAGS) $(BIN_DIR)/main.o $(OBJ_FILES) -o main

main.o: $(SRC_DIR)/main.c
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) $(SRC_DIR)/main.c -c -o $(BIN_DIR)/main.o

$(BIN_DIR)/lib/%.o: $(SRC_DIR)/lib/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -c -o $@

clean:
	@$(RM) main *.o -r $(BIN_DIR)

watch:
	@watchexec -q -c -w . make run

.PHONY: all run clean watch

