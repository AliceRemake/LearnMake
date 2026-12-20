SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin
INC_DIR = inc
LIB_DIR = lib

LIB_INCS = $(wildcard $(SRC_DIR)/$(INC_DIR)/*.h)
LIB_SRCS = $(wildcard $(SRC_DIR)/$(LIB_DIR)/*.c)
LIB_OBJS = $(LIB_SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)
EXE_SRCS = $(wildcard $(SRC_DIR)/*.c)
EXE_OBJS = $(EXE_SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

MAKEFLAGS += --no-print-directory
CFLAGS = -Wall -Wextra -I$(SRC_DIR)/$(INC_DIR)

all: $(BIN_DIR)/main.exe $(OBJ_DIR)/compile_commands.json

run: $(BIN_DIR)/main.exe
	@./$(BIN_DIR)/main.exe

watch:
	@watchexec -q -c -w . make run

test:

clean:
	@$(RM) -r $(OBJ_DIR) $(BIN_DIR)

debug:
	@echo "LIB_SRCS=$(LIB_SRCS)"
	@echo "LIB_OBJS=$(LIB_OBJS)"
	@echo "EXE_SRCS=$(EXE_SRCS)"
	@echo "EXE_OBJS=$(EXE_OBJS)"

.PHONY: all run watch test clean debug

$(BIN_DIR)/main.exe: $(OBJ_DIR)/main.o $(LIB_OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(OBJ_DIR)/main.o $(LIB_OBJS) -o $(BIN_DIR)/main.exe

$(OBJ_DIR)/main.o: $(SRC_DIR)/main.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(SRC_DIR)/main.c -c -o $(OBJ_DIR)/main.o

$(OBJ_DIR)/$(LIB_DIR)/%.o: $(SRC_DIR)/$(LIB_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -c -o $@

$(OBJ_DIR)/compile_commands.json: $(LIB_INCS) $(LIB_SRCS) $(EXE_SRCS) Makefile
	compiledb -n -o $(OBJ_DIR)/compile_commands.json make

