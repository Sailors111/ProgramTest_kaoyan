CXX       := g++
CXXFLAGS  := -g -Wall -std=c++17

BUILD_DIR := build
TARGET    := $(BUILD_DIR)/main
SRC       := main.cpp

.PHONY: all build run test clean
all: build

build: $(TARGET)

$(BUILD_DIR)/:
	mkdir -p $@

$(TARGET): $(SRC) Makefile | $(BUILD_DIR)/
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP $< $(LDFLAGS) -o $@ $(LDLIBS)

-include $(BUILD_DIR)/main.d

# 编译并运行
run: $(TARGET)
	$(TARGET)

# 用 input.txt 作为输入运行
test: $(TARGET)
	$(TARGET) < input.txt

clean:
	$(RM) -r $(BUILD_DIR)
