CC = gcc

DEBUG_FLAGS = -g
RELEASE_FLAGS = -O2

MODE ?= DEBUG

ifeq ($(MODE),DEBUG)
CFLAGS = $(DEBUG_FLAGS) -Iinclude -MMD
else
CFLAGS = $(RELEASE_FLAGS) -Iinclude -MMD
endif

SRC = $(wildcard src/*.c)
OBJ = $(patsubst src/%.c,build/%.o,$(SRC))

COMMON_OBJ = $(filter-out build/add_student.o build/search_student.o build/display_student.o,$(OBJ))

all: bin/add_student bin/search_student bin/display_student

bin/add_student: build/add_main.o build/add_student.o $(COMMON_OBJ)
	$(CC) $^ -o $@

bin/search_student: build/search_main.o build/search_student.o $(COMMON_OBJ)
	$(CC) $^ -o $@

bin/display_student: build/display_main.o build/display_student.o $(COMMON_OBJ)
	$(CC) $^ -o $@

build/%.o: src/%.c
	$(CC) $(CFLAGS) -c $< -o $@

build/%.o: apps/%.c
	$(CC) $(CFLAGS) -c $< -o $@

debug:
	$(MAKE) MODE=DEBUG

release:
	$(MAKE) MODE=RELEASE

run:
	./bin/display_student

clean:
	rm -rf build/*.o build/*.d bin/*

-include build/*.d

.PHONY: all clean debug release run
