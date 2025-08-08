# Compiler and flags
CXX = g++
CXXFLAGS = -std=c++20 -Wall -Wextra -O2

# Directories
SRC_DIR = src
OBJ_DIR = build
BIN_DIR = bin
TEST_DIR = tests

# Source files and object files
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(OBJ_DIR)/%.o)

# Test files and test object files
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)
TEST_OBJECTS = $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(OBJ_DIR)/%.o)

# Output executables
TARGET = $(BIN_DIR)/main
TEST_EXEC = $(BIN_DIR)/run_tests

# Default target: build the project
all: $(TARGET)

# Ensure the bin directory exists before linking
$(TARGET): $(OBJECTS) | $(BIN_DIR)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files into object files
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build the test executable (exclude main.o)
$(TEST_EXEC): $(filter-out $(OBJ_DIR)/main.o, $(OBJECTS)) $(TEST_OBJECTS) | $(BIN_DIR)
	$(CXX) $^ -o $(TEST_EXEC)

# Compile test files into object files
$(OBJ_DIR)/%.o: $(TEST_DIR)/%.cpp | $(OBJ_DIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create the bin directory if it doesn't exist
$(BIN_DIR):
	@mkdir -p $(BIN_DIR)

# Create the build directory if it doesn't exist
$(OBJ_DIR):
	@mkdir -p $(OBJ_DIR)

# Clean build files
clean:
	rm -rf $(OBJ_DIR) $(BIN_DIR)

# Run the executable
run: $(TARGET)
	./$(TARGET)

# Run the tests
test: $(TEST_EXEC)
	./$(TEST_EXEC)

# Help message
help:
	@echo "Makefile commands:"
	@echo "  make        - Build the project"
	@echo "  make run    - Build and run the project"
	@echo "  make clean  - Clean the build files"
	@echo "  make test   - Build and run the tests"
	@echo "  make help   - Show this help message"

