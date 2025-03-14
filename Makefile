#
#  Copyright 2023 Ján Mach
#
#  Licensed under the Apache License, Version 2.0 (the "License");
#  you may not use this file except in compliance with the License.
#  You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
#  Unless required by applicable law or agreed to in writing, software
#  distributed under the License is distributed on an "AS IS" BASIS,
#  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#  See the License for the specific language governing permissions and
#  limitations under the License.
#

HARDISC_DIR         := $(shell bash -c 'pwd')
HARDISC_SIM         := $(HARDISC_DIR)/sim
RANDOM              := $(shell bash -c 'echo $$RANDOM')
SV_SEED             := ${RANDOM}
SEE_PROB            := 0
SEE_GROUP           := 0
LAT                 := 0
LOGGING             := 0
HOW                 := gui
SIM_TIMEOUT         := 900000000
TIME_STAMP          :=`date +%H%M%S`
TEST_DIR            := ${HARDISC_DIR}/example/hello_world
BINARY              := "${HARDISC_DIR}/example/hello_world/test.bin"
LD_SCRIPT           := ${HARDISC_DIR}/example/custom/link.ld
SYSCALLS            := ${HARDISC_DIR}/example/custom/syscalls.c
STARTUP             := ${HARDISC_DIR}/example/custom/crt0.S
VECTORS             := ${HARDISC_DIR}/example/custom/vectors.S
CFLAGS              := -static -O3 -mcmodel=medany -march=rv32imc -mabi=ilp32 -nostdlib
RISCV               := /opt/riscv


hardiscSim:
	/home/fliqqr/intelFPGA/20.1/modelsim_ase/linuxaloem/vsim -${HOW} +BIN=${BINARY} +LOGGING=${LOGGING} +SEE_PROB=${SEE_PROB} +SEE_GROUP=${SEE_GROUP} +LAT=${LAT}

binary:
	riscv64-elf-objcopy -O binary ./target/riscv32imac-unknown-none-elf/debug/shift-test ./shift-test.bin