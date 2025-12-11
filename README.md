# bcm-host-shim

A minimal, lightweight shim library providing Raspberry Pi platform detection functionality without requiring the full VideoCore userland stack.

## Origin

This library was created as a dependency for [RTLSDR_Airband](https://github.com/charlie-foxtrot/RTLSDR-Airband). RTLSDR_Airband uses `bcm_host` functions to detect the Raspberry Pi model and peripheral addresses for proper hardware integration.

## Why It's Needed

The original `libbcm_host` library (from `libraspberrypi-dev`) has been deprecated for a while and was removed from raspbian. This provides a drop-in replacement that conflicts/replaces the legacy packages.

## Supported Functions

| Function | Description |
|----------|-------------|
| `bcm_host_get_peripheral_address()` | Returns BCM peripheral base address |
| `bcm_host_get_peripheral_size()` | Returns BCM peripheral address space size |
| `bcm_host_get_sdram_address()` | Returns SDRAM base address |
| `bcm_host_get_model_type()` | Returns Pi board type constant |
| `bcm_host_get_processor_id()` | Returns processor type (BCM2835/2836/2837/2711) |
| `bcm_host_is_model_pi4()` | Returns non-zero if running on Pi 4 family |
| `bcm_host_is_fkms_active()` | Detects Fake KMS graphics driver |
| `bcm_host_is_kms_active()` | Detects Kernel Mode Setting graphics driver |

### Not Implemented

The following functions from the original library are intentionally omitted as they require the full VideoCore stack:

- `bcm_host_init()` / `bcm_host_deinit()`
- `graphics_get_display_size()`

## Building

```sh
make
sudo make install
```

## Debian Packaging

Debian packages can be built with:

```sh
dpkg-buildpackage -us -uc
```

This produces:
- `libbcm-host-shim1` - Runtime library
- `libbcm-host-shim-dev` - Development headers and pkg-config file

The packages are configured to replace `libraspberrypi0` and `libraspberrypi-dev`.

## Supported Hardware

All Raspberry Pi models are supported, from the original Model B through Pi 4, Pi 400, and Compute Module 4.

## License

BSD-3-Clause (same as the original Broadcom source)
