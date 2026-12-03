---
title: "Resolução de problemas"
---

## O Orca desativa-se logo após o arranque

Consulte o diário do serviço do leitor de ecrã numa sessão do ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Se a ligação ao barramento de acessibilidade tiver sido recusada, reinicie o barramento AT-SPI e a shell e volte a iniciar o leitor.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Execute `argvus screen-reader status` e confirme que apresenta `on`. Reiniciar o AT-SPI desliga temporariamente as aplicações dos serviços de acessibilidade. Volte a abrir as aplicações que o Orca ainda não conseguir ler.
