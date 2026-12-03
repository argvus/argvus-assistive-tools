---
title: "Fehlerbehebung"
---

## Orca schaltet sich direkt nach dem Start aus

Lesen Sie das Protokoll des Bildschirmlesers in einer ARGVUS-Sitzung.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Wenn die Verbindung zum Barrierefreiheitsbus abgelehnt wurde, starten Sie den AT-SPI-Bus und anschließend die Shell und den Bildschirmleser neu.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Prüfen Sie mit `argvus screen-reader status`, ob `on` ausgegeben wird. Der Neustart von AT-SPI trennt Anwendungen kurzzeitig von den Barrierefreiheitsdiensten. Öffnen Sie Anwendungen erneut, die Orca weiterhin nicht vorliest.
