CXX      := g++
CXXFLAGS := -Wall -Wextra -std=c++17

all: toolkit helper

toolkit: src/main.cpp
	$(CXX) $(CXXFLAGS) -o toolkit src/main.cpp

helper: src/helper.cpp
	$(CXX) $(CXXFLAGS) -o helper src/helper.cpp

run: all
	./toolkit

clean:
	rm -f toolkit helper toolkit.log
	rm -rf StudentRecords

.PHONY: all run clean
