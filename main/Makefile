CXX      := g++
CXXFLAGS := -g -Wall -std=c++17

TARGET   := main
SRC      := main.cpp

all: $(TARGET)

# 编译：main.cpp 改了才会重新编译
$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $< -o $@

# 编译并运行
run: $(TARGET)
	./$(TARGET)

# 用 input.txt 作为输入运行
test: $(TARGET)
	./$(TARGET) < input.txt

clean:
	rm -f $(TARGET)

.PHONY: all run test clean
