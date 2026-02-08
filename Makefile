# Simple Makefile for Lab 2

CC = gcc
CFLAGS = -Wall

all: numberCheck

numberCheck: main.o isEven.o isOdd.o
	$(CC) $(CFLAGS) -o numberCheck main.o isEven.o isOdd.o

main.o: main.c isEven.h isOdd.h
	$(CC) $(CFLAGS) -c main.c

isEven.o: isEven.c isEven.h
	$(CC) $(CFLAGS) -c isEven.c

isOdd.o: isOdd.c isOdd.h
	$(CC) $(CFLAGS) -c isOdd.c

clean:
	rm -f *.o numberCheck
	
