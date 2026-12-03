---
title: "Dépannage"
---

## Orca se désactive juste après son démarrage

Consultez le journal du lecteur d’écran depuis une session ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Si la connexion au bus d’accessibilité a été refusée, redémarrez le bus AT-SPI puis le shell et relancez le lecteur.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Exécutez `argvus screen-reader status` et vérifiez que le résultat est `on`. Le redémarrage d’AT-SPI déconnecte brièvement les applications des services d’accessibilité. Rouvrez les applications qu’Orca ne lit toujours pas.
