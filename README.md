# I2C SPI SoC Verification

UVM-based verification environment for an SoC integrating I2C and SPI
protocol controllers. Covers master/slave mode verification, multi-protocol
interaction, and functional correctness of both interfaces.

---

## Architecture

    i2c_spi_soc/
    |-- vip/
    |   |-- i2c_vip/
    |   |   |-- i2c_if.sv               (I2C interface: SDA, SCL)
    |   |   |-- i2c_seq_item.sv         (I2C transaction item)
    |   |   |-- i2c_config.sv           (I2C configuration object)
    |   |   |-- i2c_driver.sv           (I2C master driver)
    |   |   |-- i2c_monitor.sv          (I2C monitor)
    |   |   |-- i2c_agent.sv            (I2C agent)
    |   |   |-- i2c_pkg.sv              (I2C package)
    |   |   |-- sequences/
    |   |       |-- i2c_base_seq.sv
    |   |       |-- i2c_write_seq.sv
    |   |       |-- i2c_read_seq.sv
    |   |
    |   |-- spi_vip/
    |       |-- spi_if.sv               (SPI interface: MOSI, MISO, SCK, CS)
    |       |-- spi_seq_item.sv         (SPI transaction item)
    |       |-- spi_config.sv           (SPI configuration object)
    |       |-- spi_driver.sv           (SPI master driver)
    |       |-- spi_monitor.sv          (SPI monitor)
    |       |-- spi_agent.sv            (SPI agent)
    |       |-- spi_pkg.sv              (SPI package)
    |       |-- sequences/
    |           |-- spi_base_seq.sv
    |           |-- spi_write_seq.sv
    |           |-- spi_read_seq.sv
    |
    |-- verification_tb/
    |   |-- soc_tb_top.sv               (Top: DUT + interfaces + clock/reset)
    |   |-- soc_env.sv                  (Environment: both agents + scoreboard)
    |   |-- soc_scoreboard.sv           (Checker: I2C and SPI data comparison)
    |   |-- tests/
    |       |-- base_test.sv
    |       |-- i2c_write_test.sv
    |       |-- i2c_read_test.sv
    |       |-- spi_write_test.sv
    |       |-- spi_read_test.sv
    |       |-- multi_protocol_test.sv
    |       |-- regression_test.sv
    |
    |-- dut/
    |   |-- i2c_controller.v            (I2C controller RTL)
    |   |-- spi_controller.v            (SPI controller RTL)
    |   |-- soc_top.v                   (SoC top integrating both controllers)
    |
    |-- sim/
        |-- Makefile
        |-- run.sh

---

## DUT Overview

The SoC integrates an I2C master controller and an SPI master controller
both accessible via a common register interface.

    I2C Controller
    |-- 7-bit addressing
    |-- Standard mode (100 KHz) and Fast mode (400 KHz)
    |-- ACK/NACK handling
    |-- Start, Repeated Start, Stop conditions

    SPI Controller
    |-- 4-wire full duplex (MOSI, MISO, SCK, CS)
    |-- Configurable CPOL and CPHA (modes 0, 1, 2, 3)
    |-- Configurable clock divider
    |-- 8-bit and 16-bit transfer support

---

## Features

- Independent I2C and SPI VIP agents in a shared UVM environment
- Scoreboard checks both I2C and SPI transactions independently
- Multi-protocol test exercises both controllers in the same simulation
- Configurable clock, polarity, and phase for SPI
- Configurable I2C speed mode via config object
- Protocol assertions for START/STOP conditions on I2C
- Protocol assertions for CS active low on SPI
- VCD waveform dump for debugging

---

## Test Suite

    Test Name              What it checks
    --------------------   -----------------------------------------------
    i2c_write_test         Write N bytes to slave address over I2C
    i2c_read_test          Read N bytes from slave address over I2C
    spi_write_test         Write data frame over SPI MOSI
    spi_read_test          Read data frame over SPI MISO
    multi_protocol_test    I2C and SPI transactions interleaved
    regression_test        All above tests run in sequence

---

## Quick Start

    cd sim

    # Run single test
    make TEST=i2c_write_test

    # Run SPI test
    make TEST=spi_write_test

    # Run full regression
    make regression

    # View waves
    gtkwave waves.vcd

---

## Configuration

    // I2C config
    i2c_cfg.speed_mode    = FAST_MODE;     // 400 KHz
    i2c_cfg.slave_addr    = 7'h50;
    i2c_cfg.is_active     = UVM_ACTIVE;

    // SPI config
    spi_cfg.cpol          = 0;
    spi_cfg.cpha          = 0;             // Mode 0
    spi_cfg.clk_div       = 4;
    spi_cfg.frame_size    = 8;
    spi_cfg.is_active     = UVM_ACTIVE;

---

## Simulation Parameters

    Clock frequency  : 50 MHz   (period = 20ns)
    Reset duration   : 10 clock cycles
    Timeout watchdog : 200000 ns

---

## Author

Neha Dhabale
