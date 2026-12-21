CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2

INCLUDE_DIR = ../../include
LIB_DIR = ../../build/lib

OBJS = main.o handler.o
TARGET = backend

.PHONY: all, clean

all: $(TARGET)

main.o: main.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c main.c -o main.o

handler.o: handler.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c handler.c -o handler.o


$(TARGET): $(OBJS) $(LIB_DIR)/libcommon.a
	$(CC) $(CFLAGS) $(OBJS) $(LIB_DIR)/libcommon.a -o $(TARGET)

clean:
	rm $(OBJS) $(TARGET)

