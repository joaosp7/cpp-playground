CXX      := clang++
CXXFLAGS := -std=c++23 -Wall -Wextra -O2

# Strip trailing .cpp extension if the user provided it (e.g., FILE=foo.cpp -> foo)
BASENAME := $(basename $(FILE))
SRC      := $(BASENAME).cpp
TARGET   := temp_$(BASENAME)

# Check that FILE parameter was provided
check-file:
ifndef FILE
	$(error Please specify a file. Example: make run FILE=hello.cpp)
endif
	@if [ ! -f $(SRC) ]; then \
		echo "Error: $(SRC) not found!"; \
		exit 1; \
	fi

# Target to compile, run, and auto-clean
run: check-file
	@$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)
	@./$(TARGET); \
	EXIT_CODE=$$?; \
	rm -f $(TARGET); \
	exit $$EXIT_CODE

.PHONY: run check-file