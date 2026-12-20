# Version 1.0.7 changes:

## Whats new

- reconstructed `_connection_interface_state` in attempt to fix issue with buggy interfaces.
- updated calls order in [connection-status.sh](https://github.com/spotter22/wireless-spotter/blob/main/src/modules/connection-status.sh) and [iface-tests.sh](https://github.com/spotter22/wireless-spotter/blob/main/tests/iface-tests.sh) caused by reconstructing `_connection_interface_state`.

## Whats fixed

- fixed an issue effected other devices caused by mishandling of buggy interfaces.
- fixed typo on removing [macsposed-persist.sh](https://github.com/spotter22/wireless-spotter/blob/main/src/modules/macsposed-persist.sh) from bootstrap.
- improved silent updater invoke location.
