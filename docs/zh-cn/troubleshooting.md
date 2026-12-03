---
title: "故障排查"
---

## Orca 启用后立即关闭

在 ARGVUS 会话中查看屏幕阅读器服务日志。

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

如果日志显示连接无障碍总线时被拒绝，请依次重启 AT-SPI 总线和桌面外壳，然后重新启动屏幕阅读器。

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

运行 `argvus screen-reader status` 并确认返回 `on`。重启 AT-SPI 会让应用暂时与无障碍服务断开连接。请重新打开 Orca 仍无法朗读的应用。
