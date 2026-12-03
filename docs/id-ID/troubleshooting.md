---
title: "Pemecahan masalah"
---

## Orca langsung mati setelah diaktifkan

Periksa log layanan pembaca layar dari sesi ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Jika koneksi ke bus aksesibilitas ditolak, mulai ulang bus AT-SPI dan shell, lalu jalankan lagi pembaca layar.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Jalankan `argvus screen-reader status` dan pastikan hasilnya `on`. Memulai ulang AT-SPI memutus koneksi aplikasi ke layanan aksesibilitas untuk sementara. Buka kembali aplikasi yang masih belum bisa dibaca Orca.
