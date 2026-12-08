# Version 1.0.6 changes:

## Whats new

- added new function `_connection_interface_getconfig` which prevents unnecessary repeated interface mode set in `_connection_interface_reconnect` which results in improved speed in certain devices by 1x times.
- rewrote [tests/iface-tests.sh](https://github.com/spotter22/wireless-spotter/blob/main/tests/iface-tests.sh) for more precise results.
- rewrote update fetcher for more stability.
- added terminate keys which helps to enforce critical updates.

## Whats fixed

- fixed an issue in `_302parser_parse_login` were unexpected js-redirect cause it to fail.
- fixed a typo in `_iproute2iw_parse_auto` were an incorrectly optimized ssid caused `_connection_interface_connect` to fail.
- improved interface tests in `_connection_interface_setaddr` making it more accurate and obvious.
- improved state handler in `_connection_interface_state` for fixing wifi turning off when setting it down on certain devices.
- fixed issue in `_connection_interface_iwscan` which caused to incorrectly repeat previous occurred SSIDs in loop because of Networks with no SSID section (completely hidden).
- fixed battery drain issues by making garbage collector invoked only after [act2sess2bf](https://github.com/spotter22/wireless-spotter/blob/main/src/exploits/act2sess2bf) success.
- removed [macsposed-persist.sh](https://github.com/spotter22/wireless-spotter/blob/main/src/modules/macsposed-persist.sh) plugin since it caused battery drain issue and it doesn't works properly after all.
- fixed issue with `-a set-addr` option were it fails to set address when device is not connected to any Network.
- improved update fetcher in [reporter.sh](https://github.com/spotter22/wireless-spotter/blob/main/src/modules/reporter.sh) by limiting background tasks into 1 which now reduces battery usage.
