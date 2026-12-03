---
title: "Khắc phục sự cố"
---

## Orca tắt ngay sau khi bật

Kiểm tra nhật ký dịch vụ trình đọc màn hình trong phiên ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

Nếu kết nối với bus trợ năng bị từ chối, hãy khởi động lại bus AT-SPI và shell, rồi bật lại trình đọc màn hình.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

Chạy `argvus screen-reader status` và kiểm tra kết quả là `on`. Việc khởi động lại AT-SPI tạm ngắt kết nối ứng dụng với dịch vụ trợ năng. Hãy mở lại ứng dụng mà Orca vẫn chưa đọc được.
