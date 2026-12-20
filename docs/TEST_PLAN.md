# AmberOS release test matrix

A candidate build remains experimental until each applicable test is recorded on the exact DRA-LX5 variant.

## Boot and system
- [ ] Cold boot, warm reboot and shutdown
- [ ] No bootloop; setup completes; data/encryption mount works
- [ ] No repeated System UI or system-server crashes
- [ ] Idle overnight with no abnormal battery drain

## Hardware
- [ ] Touch, display, brightness and rotation
- [ ] Rear/front camera, flash and video recording
- [ ] Earpiece, loudspeaker, microphones and wired headset
- [ ] Proximity, accelerometer and light sensors
- [ ] GPS location lock
- [ ] Charging, battery reporting and thermal behavior

## Connectivity
- [ ] SIM detection, calls and SMS
- [ ] Mobile data and hotspot (where supported)
- [ ] Wi-Fi reconnect and sustained transfer
- [ ] Bluetooth pairing, audio and reconnect

## Performance and memory
- [ ] Idle RAM baseline after the device settles
- [ ] Launch and relaunch browser, dialer, camera and messaging
- [ ] Multitasking under realistic low-memory workload
- [ ] No excessive app-kill loops or notification loss
- [ ] UI frame pacing and touch latency
- [ ] Sustained-use thermal behavior

## Release gate
- [ ] No critical hardware regression
- [ ] No data loss across reboot
- [ ] Full restore procedure documented and tested
- [ ] Build checksum and exact supported firmware listed
- [ ] Known issues published honestly
