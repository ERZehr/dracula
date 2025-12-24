WINDOWS_PATH = //wsl.localhost/Ubuntu
MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
PROJECT_ROOT := $(abspath $(MAKEFILE_DIR)/../..)
TARGET_DIR := $(abspath $(PROJECT_ROOT)/make/DDS_engine)
NPF_DIR := $(abspath $(TARGET_DIR)/../xilinx_npf_buildflow)
BUILD_DIR := $(abspath $(TARGET_DIR)/spnr)
LOG_DIR := $(abspath $(TARGET_DIR)/logs)
IMG_DIR := $(abspath $(TARGET_DIR)/img)

export WINDOWS_PATH
export MAKEFILE_DIR
export PROJECT_ROOT
export TARGET_DIR
export NPF_DIR
export BUILD_DIR
export LOG_DIR
export IMG_DIR

fpga:
	@echo "Building FPGA project..."
	@echo ""
	@bash $(NPF_DIR)/xilinx_npf_buildflow.sh
	@chmod 777 -R *

clean:
	@echo "Cleaning FPGA project..."
	@echo ""
	@rm -rf $(TARGET_DIR)/vivado*
	@rm -rf $(TARGET_DIR)/.Xil 
	@rm -rf $(TARGET_DIR)/*.txt 
	@rm -rf $(BUILD_DIR)
	@rm -rf $(IMG_DIR)
	@rm -rf $(LOG_DIR)

.PHONY: fpga clean
