---
title: "مسائل کا حل"
---

## Orca فعال ہوتے ہی بند ہو جاتا ہے

ARGVUS سیشن میں اسکرین ریڈر سروس کا لاگ دیکھیں۔

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

اگر رسائی پذیری بس سے کنکشن مسترد ہو گیا ہے تو AT-SPI بس اور شیل دوبارہ شروع کریں، پھر اسکرین ریڈر چلائیں۔

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status` چلائیں اور دیکھیں کہ نتیجہ `on` ہے۔ AT-SPI کو دوبارہ شروع کرنے سے ایپس عارضی طور پر رسائی پذیری کی خدمات سے منقطع ہو جاتی ہیں۔ جن ایپس کو Orca اب بھی نہیں پڑھ سکتا انہیں دوبارہ کھولیں۔
