CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2


INCLUDE_DIR = ../include
LIB_DIR  = ../build/lib

OBJS = net.o http.o utils.o
LIB = $(LIB_DIR)/libcommon.a

.PHONY: all clean

all: $(LIB) 

net.o: net.c 
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c net.c -o net.o

http.o: http.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c http.c -o http.o

utils.o: utils.c
	$(CC) $(CFLAGS) -I$(INCLUDE_DIR) -c utils.c -o utils.o


$(LIB): $(OBJS) 
	mkdir -p $(LIB_DIR) 
	ar rcs $(LIB) $(OBJS) 

clean: 
	rm -f $(OBJS) $(LIB)
