---
title: "समस्या निवारण"
---

## Orca चालू होते ही बंद हो जाता है

ARGVUS सत्र में स्क्रीन रीडर सेवा का लॉग देखें।

```sh
journalctl --user -b -u argvus-screen-reader.service -n 50 --no-pager
```

अगर लॉग बताता है कि एक्सेसिबिलिटी बस ने कनेक्शन अस्वीकार कर दिया, तो AT-SPI बस और शेल को दोबारा शुरू करें। फिर स्क्रीन रीडर चालू करें।

```sh
systemctl --user restart at-spi-dbus-bus.service &&
  systemctl --user restart argvus-shell.service &&
  argvus screen-reader start
```

`argvus screen-reader status` चलाएँ और देखें कि परिणाम `on` है। AT-SPI दोबारा शुरू होने पर ऐप कुछ समय के लिए एक्सेसिबिलिटी सेवाओं से कट जाते हैं। जिन ऐप को Orca अब भी नहीं पढ़ पाता, उन्हें दोबारा खोलें।
