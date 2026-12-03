---
title: "Устранение неполадок"
---

## Orca выключается сразу после запуска

Проверьте журнал службы экранного диктора в сеансе ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Если подключение к шине специальных возможностей отклонено, перезапустите шину AT-SPI и оболочку, а затем запустите экранный диктор.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Выполните `argvus screen-reader status` и убедитесь, что выводится `on`. Перезапуск AT-SPI временно отключает приложения от служб специальных возможностей. Повторно откройте приложения, которые Orca по-прежнему не читает.
