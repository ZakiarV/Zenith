# This module is used to orchestrate the build process of the Zenith Programming Language.
# Since the build process is complex and involves multiple steps, this module serves as a 
# central point to manage the build process.
# The build process is divided into several steps, each of which is handled by a separate module.
# These modules can be found in the mk/build_includes directory. Each module is responsible 
# for a specific part of the build process, such as bootstrapping, building dependencies, or 
# compiling the source code.

# CLEAN_DEPS is a flag that determines whether the deps directory should be cleaned up after
# the build process. If CLEAN_DEPS is set to true, the deps directory will be removed after 
# the build process. If CLEAN_DEPS is set to false, the deps directory will be kept. By default, 
# CLEAN_DEPS is set to true. You can override this by setting the CLEAN_DEPS environment variable 
# to false before running the make command. For example:
# CLEAN_DEPS=false make build
# Or by passing it as a command line argument:
# make build CLEAN_DEPS=false (RECOMMENDED)
CLEAN_DEPS ?= true

# CLEAN_BUILD is a flag that determines whether the build artifacts should be cleaned up after
# the build process. If CLEAN_BUILD is set to true, the build artifacts will be removed after 
# the build process. If CLEAN_BUILD is set to false, the build artifacts will be kept. By default, 
# CLEAN_BUILD is set to true. You can override this by setting the CLEAN_BUILD environment variable 
# to false before running the make command. For example:
# CLEAN_BUILD=false make build
# Or by passing it as a command line argument:
# make build CLEAN_BUILD=false (RECOMMENDED)
CLEAN_BUILD ?= true

# Both CLEAN_DEPS and CLEAN_BUILD can be set to false to make future builds faster by 
# reusing the existing dependencies and build artifacts.

include mk/build_includes/dependencies.mk

.PHONY: build create_build_dirs

create_build_dirs:
	@echo "Creating build directory..."
	mkdir -p build

build: create_build_dirs build_dependencies
	@echo "Build process complete."
	@echo "Cleaning up after build..."
	@if [ "$(CLEAN_DEPS)" = "true" ]; then \
		rm -rf $(DEPS_DIR); \
	else \
		echo "CLEAN_DEPS is set to false. The $(DEPS_DIR) directory will be kept."; \
	fi

	@if [ "$(CLEAN_BUILD)" = "true" ]; then \
		rm -rf build; \
	else \
		echo "CLEAN_BUILD is set to false. The build artifacts will be kept."; \
	fi