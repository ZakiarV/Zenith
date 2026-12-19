# In charge of dependencies for the project. It makes sure that all the 
# dependencies are installed and up to date. If a dependency is missing, 
# it will be installed. If a dependency is out of date, it will be updated.

.PHONY: create_deps_dirs install_linux_deps download_git_deps build_nasm_ndisasm 
.PHONY: clean_after_build build_dependencies_interface build_dependencies

# Dependency Directories
DEPS_DIR := deps
DEPS_BIN_DIR := $(DEPS_DIR)/bin
DEPS_LIB_DIR := $(DEPS_DIR)/git_download

NASM_EXECUTABLE := $(DEPS_BIN_DIR)/nasm
NDISASM_EXECUTABLE := $(DEPS_BIN_DIR)/ndisasm

# List of linux dependencies to be installed
DO_NOT_UNINSTALL := git
UNINSTALL_DEPS := perl autoconf automake
LINUX_DEPS := $(DO_NOT_UNINSTALL) $(UNINSTALL_DEPS)

# List of dependencies to be installed via git (These are links to the source code of the dependencies)
GIT_DEPS := \
	https://github.com/netwide-assembler/nasm.git # nasm is a dependency for building the project

create_deps_dirs:
	@echo "Creating dependencies directories..."
	mkdir -p $(DEPS_DIR)
	mkdir -p $(DEPS_BIN_DIR)
	mkdir -p $(DEPS_LIB_DIR)

install_linux_deps:
	@echo "Installing Linux dependencies..."
	@echo "The following linux dependencies will be installed: $(UNINSTALL_DEPS)"
	sudo apt-get update
	sudo apt-get install -y $(LINUX_DEPS)

download_git_deps: create_deps_dirs install_linux_deps
	@echo "Downloading git dependencies..."
	@for dep in $(GIT_DEPS); do \
		if [ ! -d "$(DEPS_LIB_DIR)/$$(basename $$dep .git)" ]; then \
			mkdir -p $(DEPS_LIB_DIR)/$$(basename $$dep .git); \
			git clone $$dep $(DEPS_LIB_DIR)/$$(basename $$dep .git); \
		else \
			cd $(DEPS_LIB_DIR)/$$(basename $$dep .git) && git pull && cd .. && cd .. && cd ..; \
		fi; \
	done

build_nasm_ndisasm: download_git_deps
	@echo "Building nasm and ndisasm..."
	cd $(DEPS_LIB_DIR)/nasm
	./autogen.sh
	./configure 
	$(MAKE) -C . -j$(nproc) nasm ndisasm
	cd ..
	cd ..
	cd ..
	cp $(DEPS_LIB_DIR)/nasm/nasm $(DEPS_BIN_DIR)
	cp $(DEPS_LIB_DIR)/nasm/ndisasm $(DEPS_BIN_DIR)
	@echo "nasm and ndisasm have been built and copied to the bin directory."
	@echo "Cleaning up nasm and ndisasm build artifacts..."
	rm -rf $(DEPS_LIB_DIR)/nasm

clean_after_build:
	@echo "Cleaning up after build..."
	# keep the deps/bin directory but remove all other files and directories in deps
	find $(DEPS_DIR) -mindepth 1 -not -path "$(DEPS_BIN_DIR)" -not -path "$(DEPS_BIN_DIR)/*" -delete
	@echo "Cleanup complete. Only the deps/bin directory remains."
	@echo "Removing $(UNINSTALL_DEPS) from the system..."
	sudo apt-get remove -y $(UNINSTALL_DEPS)
	sudo apt-get autoremove -y
	@echo "Note: $(DO_NOT_UNINSTALL) will not be removed from the system."

build_dependencies_interface: build_nasm_ndisasm clean_after_build
	@echo "Build dependencies process complete."

build_dependencies: 
	@if [ ! -d "$(DEPS_DIR)" ] || [ ! -f "$(NASM_EXECUTABLE)" ] || [ ! -f "$(NDISASM_EXECUTABLE)" ]; then \
		$(MAKE) build_dependencies_interface; \
	else \
		echo "All dependencies are already built and up to date. Skipping build_dependencies."; \
	fi