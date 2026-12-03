---
title: "トラブルシューティング"
---

## Orca が有効化直後に停止する

ARGVUS セッションからスクリーンリーダーのサービスログを確認します。

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

アクセシビリティバスへの接続が拒否されている場合は、AT-SPI バスとシェルを再起動し、スクリーンリーダーを再度起動します。

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status` が `on` を返すことを確認します。AT-SPI の再起動中は、アプリとアクセシビリティサービスの接続が一時的に切れます。Orca がまだ読み上げられないアプリは開き直してください。
