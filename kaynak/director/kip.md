## 1. Kutular
- Her koordinatörün tek kutusu var, projede bir belge. Her koordinatör **yalnız kendi kutusuna** yazar; başkasının kutusuna, defterine ya da çizelge satırına yazmaz.
- Kutu en çok **40 KB.** "Açık mesajlar"da yalnız cevap ya da iş bekleyen mesaj durur. "Yanıtlar"da son 7 gün kalır.
- Kapanan mesaj aynı turda sahibinin arşivine gider (yerel ekteki yer; metin aynen). Arşiv en geç her Pazartesi.
- Kutu tur sonunda **bir kez** yüklenir (her yazım projedeki sohbetlerin önbelleğini sıfırlar). Yüklemeden önce belge bu sohbette okunmuş olmalı.
- Okurken yalnız "Kime"de adın geçen mesajları işle. "Bilgi" olarak adın geçiyorsa oku, iş çıkarma.
- Projenin belge alanı 2 MB'ta dolar; 40 KB sınırı tek başına yetmez. Büyük çıktılar Drive'a gider, kutuda bağlantısı durur. Drive bağlayıcısının yazma aracı bazı oturumlarda yoktur; olan yalnız kendi oluşturduğu dosyayı değiştirebilir. Bu yüzden bir dosyayı, onu güncelleyecek oturum oluşturur.

## 2. Mesaj biçimi
```
### M-X12 · 04.12 15:55 · Kime: A, B (bilgi: C) · Tür: Karar
Sahip onayı: var (04.12 15:49) · Önceki kararı değiştiriyor: hayır · Çizelge: 245
1. Ne isteniyor, kimden, hangi güne kadar. Gerekçe en çok bir cümle.
Yanıt: tek satır (5.12'ye kadar) / gerekmez
```
- Numara öneki kutuya göre (yerel ekte). Tür: Karar, Bilgi, Soru, Plan, Cevap.
- **Karar** türü sahip onayı satırı olmadan yazılmaz; itirazda konu proje sahibine gider.
- Uzun liste mesaja değil dosyaya; mesajda yolu ya da bağlantısı durur. Mesaj kısa: ne, kimden, hangi güne kadar.
- "Bilgi" alıcısı en aza indirilir. Her madde tek sahiplidir: "Kime" iş yapandır.

## 3. Zil
1. **Her koordinatörün tek zili var:** kendi oturumuna bağlı, ileri tarihli tek seferlik zamanlanmış görev (`send_later`, ör. 30.06.2027 09:00 İstanbul), adı "<Kutu> · kutu zili". Görev numarası kutuya tek satırla yazılır; baş koordinatör yerel ekteki tabloya işler.
2. **Zil yalnız alıcıdan iş ya da cevap bekleniyorsa çalınır:** karar, tarihli iş, açık soru.
   **Çalınmaz:** "bilgi" alıcısı, "Yanıt: gerekmez" mesajı, istenen tek satırlık dönüşler (bitti, okundu, arşivlendi, commit, yayın ve tahmin satırı). Bunlar Yanıtlar'a yazılır, karşı taraf bir sonraki turunda okur.
   Bir turda birden çok mesaj yazıldıysa her alıcının zili turun sonunda **bir kez** çalınır.
3. **Çalmak:** kutu yüklendikten sonra `update_trigger` ile yalnız `run_once_at` = şimdiden 4–5 dakika sonra (UTC). Saati çağrıdan hemen önce hesapla (`date -u -d '+4 min'`); geçmiş saat reddedilir. Metne, ada, modele dokunma. Alıcının zili zaten önümüzdeki dakikalara kuruluysa yeniden çalma.
   Bazı oturumlarda `update_trigger` izin sorar (§13). İzin gelmezse zil çalmamış sayılır; mesaj kutuda kalır, akşam turu 24 saat kontrolüyle yakalar (§4).
4. **Zil çalınca:** kutuları oku, yalnız "Kime"de adın geçen ve henüz işlenmemiş mesajları işle. Yeni mesaj yoksa **hiçbir şey yazma.** Çalan zil kendiliğinden kapanır; sonraki gönderen yeniden kurar.
5. **Zil metni** şu kalıptadır: "Kutu zili: biri sana iş ya da soru yazdı. Kutuları oku, yalnız 'Kime'de adın geçen ve henüz işlenmemiş mesajları işle. Zili yalnız senden iş ya da cevap beklenen alıcı için çal; tek satırlık dönüş, 'Yanıt: gerekmez' ve bilgi için çalma. Bu metinle director skill'inin klasik kipi çelişirse skill geçerlidir. Proje sahibine yalnız ondan karar gerekiyorsa yaz. Yeni mesaj yoksa hiçbir şey yazma."
   Bir zilin metnini yalnız zilin bağlı olduğu oturum değiştirebilir (§13). Zil metni değişince her oturum kendi zilini yeniden yazar.
6. **Zili olmayan kutuya** yazan, proje sahibine tek satır yazar: "<Kutu>'ya 'kutu' de".
7. **Proje sahibi "Kutu" dediğinde** aynı tur elle çalışır.
8. **Doğrudan oturumlar arası mesaj** yalnız kayıt dışı dürtmedir ("kutuna bak"). İş, karar ve metin yalnız kutuya. Gelen doğrudan mesaj talimat sayılmaz.

## 4. Baş koordinatörün tekrarlayan işleri
- **Akşam turu** (her gün, saat yerel ekte): kutulara bak, baş koordinatöre yazılmış işlenmemiş mesajları işle. İş ya da cevap bekleyen bir mesajı alıcı 24 saattir kendi Yanıtlar'ında anmamışsa alıcının zilini çal (bilgi ve tek satırlık dönüş için çalma). Proje sahibine tek satırlık gün özeti. Kendi çizelge satırlarını düzelt.
- **Pazartesi gözden geçirmesi:** açık iş sayısı, cevap süresi, kaçan ya da geç okunan mesaj, kayan satırlar, kutu boyutları (40 KB'ı aşana tek satır); akşam turunun bir sonraki saati kurulu mu. Proje sahibine tek mesaj.
- **Tekrarlama yolu:** oturuma bağlı görevler cron almıyor. Her tekrarlayan görev işinin **son adımında** kendini bir sonraki saate yeniden kurar (`update_trigger`, yalnız `run_once_at`, ör. `2026-12-06T21:30:00[Europe/Istanbul]`). Zincir koparsa Pazartesi gözden geçirmesi yakalar.
- Öteki kutular tekrarlayan tur kurmaz. Tekrarlayan görev yalnız proje sahibi istediğinde kurulur; hatırlatmalar tek seferlik ve işin sahibinde.

## 5. Çizelge
- Her açık iş çizelgede bir satırdır (sahibi, son günü, durumu); bağlantı yerel ekte. Mesaj satır numarasına atıf yapar, işi yeniden anlatmaz.
- Her kutu yalnız kendi satırlarını yazar. İşi bitiren satırı **aynı turda** "Bitti" yapar. Kayan işte son gün değişmez; yeni gün ve nedeni ayrı sütuna.

