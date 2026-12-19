.DEFAULT_TARGET: all
.ONESHELL:
.SHELLFLAGS: -ec

.PHONY: all 

include mk/build.mk

all: build