CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2

INCLUDE_DIR = ../../include
LIB_DIR = ../../build/lib

OBJS = main.o stats.o
TARGET = loadgen

.PHONY: all, clean

all: $(TARGET)

main.o: main.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c main.c -o main.o

stats.o: stats.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c stats.c -o stats.o


$(TARGET): $(OBJS) $(LIB_DIR)/libcommon.a
	$(CC) $(CFLAGS) $(OBJS) $(LIB_DIR)/libcommon.a -o $(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)
