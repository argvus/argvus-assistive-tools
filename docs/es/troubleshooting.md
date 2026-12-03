---
title: "Solución de problemas"
---

## Orca se desactiva justo después de iniciarse

Consulta el registro del servicio del lector de pantalla en una sesión de ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Si se rechazó la conexión con el bus de accesibilidad, reinicia el bus AT-SPI, luego el shell y vuelve a iniciar el lector.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Ejecuta `argvus screen-reader status` y comprueba que devuelve `on`. Reiniciar AT-SPI desconecta brevemente las aplicaciones de los servicios de accesibilidad. Vuelve a abrir las aplicaciones que Orca aún no pueda leer.
