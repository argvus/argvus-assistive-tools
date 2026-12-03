---
title: "문제 해결"
---

## Orca가 켜진 직후 꺼짐

ARGVUS 세션에서 화면 읽기 서비스 로그를 확인합니다.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

접근성 버스 연결이 거부되었다면 AT-SPI 버스와 셸을 차례로 다시 시작한 다음 화면 읽기 기능을 켭니다.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status`를 실행해 `on`이 표시되는지 확인합니다. AT-SPI가 다시 시작되는 동안 앱과 접근성 서비스 간의 연결이 잠시 끊깁니다. Orca가 여전히 읽지 못하는 앱은 다시 여세요.
