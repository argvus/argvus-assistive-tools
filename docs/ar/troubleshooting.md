---
title: "استكشاف الأخطاء وإصلاحها"
---

## يتوقف Orca فور تشغيله

راجع سجل خدمة قارئ الشاشة من جلسة ARGVUS.

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

إذا أفاد السجل برفض الاتصال بناقل إمكانية الوصول، فأعد تشغيل ناقل AT-SPI ثم الصدفة وقارئ الشاشة.

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

شغّل `argvus screen-reader status` وتحقق من ظهور `on`. إعادة تشغيل AT-SPI تفصل التطبيقات مؤقتًا عن خدمات إمكانية الوصول. أعد فتح أي تطبيق لا يستطيع Orca قراءته بعد ذلك.
