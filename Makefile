# Makefile – простой способ собрать пример из командной строки.
# Пишите отступы **Табуляцией**, а не пробелами! (make требует табы.)

CC      := gcc                # компилятор
CFLAGS  := -Wall -Wextra -std=c11 -O2   # строгие предупреждения + C11
TARGET  := hello

.PHONY: all clean

all: $(TARGET)               # цель по‑умолчанию – собрать исполняемый файл

$(TARGET): hello.c
	$(CC) $(CFLAGS) -o $@ $<   # $@ – имя цели, $< – первый prerequisite

clean:
	rm -f $(TARGET) *.o
