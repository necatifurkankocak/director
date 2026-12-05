---
name: director-projects
description: (Deneme) Koordinatörü ve thread'leri olan yeni Projects'te bir projeyi rollerle yürütmenin kuralları; rol dosyaları (roller/), thread'ler arası mesaj, proje dosyalarında karar defteri ve çizelge, kalite kapıları, tasarım ve kod kuralları, skill kataloğu. Proje koordinatörü ya da bir thread olarak çalışırken, bir iş bir role atanırken, rol dosyası okunurken ya da güncellenirken, bağlam dolarken ya da sıkıştırmadan sonra kullan. Kutu ve zil kullanan klasik projeler için değil.
---

# Director Projects · yeni Projects'te bir projeyi rollerle yürütmek (v0.2 · 05.12.2026)

**Deneme: sahada henüz denenmedi.** Kurallar ilk kullanımlarda değişebilir.

Yeni Projects'te projenin bir koordinatörü vardır; her iş kendi thread'inde yürür. Koordinatör thread başlatır, thread'lere yazar, sonuçları proje sahibine toplu bildirir. Alanını bilen kalıcı bir oturum yoktur; bu yüzden alan bilgisi rol dosyalarında yaşar. Dışarı giden her iş kalite kapılarından geçer; tasarım, kod ve araç seçimi `director` skill'iyle aynı kurallarla yapılır (§6–13). Kutu ve zil bu skill'de yoktur.

Projeye özel olanlar (belgelerin yolları, saat dilimi, konu sahipleri) proje dosyalarındaki **yerel ektedir:** `koordinasyon/PROTOKOL.md`. Proje hafızasında yalnız ona işaret eden bir satır durur. Önce yerel eki oku; bu kurallarla çelişirse bu kurallar geçerlidir, yalnız yerel ekin adlandırdığı şeyler (yol, saat, sahip) yerel ekten alınır.

**Baş koordinatör:** projenin koordinatörü. Karar defterini ve çizelgeyi tutar, akşam turunu ve Pazartesi gözden geçirmesini çalıştırır, protokolün sahibidir.

Bu, Türkçe eş metindir; asıl metin İngilizce `SKILL.md`'dir. Kurallar ve bölüm numaraları aynıdır; çelişki olursa İngilizce geçerlidir.

