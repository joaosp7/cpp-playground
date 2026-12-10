CXX      := clang++
OPT      := -O2
CXXFLAGS := -std=c++23 -Wall -Wextra $(OPT)

# Strip trailing .cpp extension if the user provided it (e.g., FILE=foo.cpp -> foo)
BASENAME := $(basename $(FILE))
SRC      := $(BASENAME).cpp
TARGET   := temp_$(BASENAME)
BUILDDIR := build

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

# Compile only, keeping the executable in build/
build: check-file
	@mkdir -p $(BUILDDIR)
	@$(CXX) $(CXXFLAGS) $(SRC) -o $(BUILDDIR)/$(BASENAME)
	@echo "Built $(BUILDDIR)/$(BASENAME)"

# Generate Intel-syntax assembly in build/ (with the .cfi_* lines removed)
asm: check-file
	@mkdir -p $(BUILDDIR)
	@$(CXX) $(CXXFLAGS) -S -masm=intel $(SRC) -o $(BUILDDIR)/$(BASENAME).s
	@sed -i '/^\s*\.cfi_/d' $(BUILDDIR)/$(BASENAME).s
	@echo "Assembly written to $(BUILDDIR)/$(BASENAME).s"

# Remove everything in build/
clean:
	rm -rf $(BUILDDIR)

.PHONY: run build asm clean check-file
