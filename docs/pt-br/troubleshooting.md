---
title: Solução de problemas
---

## O Orca desativa logo depois de ser ligado

Consulte o diário do serviço do leitor de tela em uma sessão do ARGVUS:

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Se o diário indicar falha ao conectar ao barramento de acessibilidade com conexão recusada, reinicie o barramento AT-SPI e depois o shell. Ligue o leitor novamente:

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Execute `argvus screen-reader status` e confira se o resultado é `on`. Reiniciar o AT-SPI desconecta temporariamente os aplicativos dos serviços de acessibilidade. Reabra os aplicativos que o Orca ainda não conseguir ler.
