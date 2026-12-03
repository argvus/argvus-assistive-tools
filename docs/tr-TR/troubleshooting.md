---
title: "Sorun giderme"
---

## Orca etkinleştirilir etkinleştirilmez kapanıyor

ARGVUS oturumunda ekran okuyucu hizmetinin günlüğünü inceleyin.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Erişilebilirlik veri yolu bağlantısı reddedilmişse AT-SPI veri yolunu ve kabuğu yeniden başlatıp ekran okuyucuyu açın.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status` komutunun `on` döndürdüğünü doğrulayın. AT-SPI yeniden başlatılırken uygulamaların erişilebilirlik hizmetleriyle bağlantısı kısa süreliğine kesilir. Orca'nın hâlâ okuyamadığı uygulamaları yeniden açın.
