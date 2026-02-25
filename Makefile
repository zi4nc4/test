# 编译器
CC = gcc

# 编译选项
CFLAGS = -Wall -Wextra -std=c11 -O2

# 目标文件
TARGET = hello

# 源文件
SRC = src/main.c

# 默认目标
all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

# 运行程序
run: $(TARGET)
	./$(TARGET)

# 清理
clean:
	rm -f $(TARGET)

.PHONY: all run clean
