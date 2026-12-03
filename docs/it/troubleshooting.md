---
title: "Risoluzione dei problemi"
---

## Orca si disattiva subito dopo l’avvio

Controlla il registro del servizio del lettore di schermo da una sessione ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Se la connessione al bus di accessibilità è stata rifiutata, riavvia il bus AT-SPI e la shell, poi riavvia il lettore.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Esegui `argvus screen-reader status` e verifica che restituisca `on`. Il riavvio di AT-SPI scollega brevemente le applicazioni dai servizi di accessibilità. Riapri le applicazioni che Orca continua a non leggere.
