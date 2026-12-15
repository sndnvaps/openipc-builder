#!/bin/sh
#
# Mercury MIPC251-4 V2.0: SSC325 (infinity6, ssc009a), SC2231 MIPI -- ipctool
# reads the die as SC2235E -- 8 MiB SPI NOR, 5-wire shared-coil pan/tilt
# steppers (phases 53/52/47/46, axis select GPIO 80, inverted: 1=pan, 0=tilt).
#
# Known and tested: video (sensor_sc2231_mipi.ko + /etc/sensors/sc2235e.bin),
# pan/tilt. Not mapped on this board yet: Wi-Fi, IR-cut, IR LED, speaker,
# reset button, status LEDs -- see NOTES.md before adding any of them.
#
#
# Set custom upgrade url
#
fw_setenv upgrade 'https://github.com/OpenIPC/builder/releases/download/latest/ssc325_lite_mercury-mipc251-4-nor.tgz'
#
#
# Set sensor
#
fw_setenv sensor sc2235e
#
#
# Set 5-wire shared-coil PTZ motor pins (phases A/B/C/D + select pin)
#
fw_setenv ptz_control gpio
fw_setenv ptz_gpio '53 52 47 46 80'
fw_setenv ptz_select_invert 1
fw_setenv ptz_caps 'pan tilt'

exit 0
