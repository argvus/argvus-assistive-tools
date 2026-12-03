---
title: Troubleshooting
---

## Orca turns off immediately after activation

Check the screen reader service log from an ARGVUS session:

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

If it reports that it could not connect to the accessibility bus and the connection was refused, restart the AT-SPI bus and then the shell. Start the reader again:

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Run `argvus screen-reader status` to confirm it reports `on`. Restarting AT-SPI briefly disconnects applications from accessibility services. Reopen any application Orca still cannot read.
