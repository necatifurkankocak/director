## 1. Belgeler ve roller
- Karar defteri, çizelge, tek kaynaklar ve rol dosyaları proje dosyalarında durur (yerleri yerel ekte). Proje hafızası bunların yerini tutmaz (§6).
- Proje dosyalarında son yazan kazanır; bu yüzden her belgenin tek yazarı vardır (§6). Karar defterini ve çizelgeyi yalnız koordinatör yazar.
- **Rol dosyası** `roller/<rol>.md`: görev tanımı, sahibi olduğu belgeler, açık işler, son durum (şablon §14'te). Kısa tutulur, çünkü her thread işe onu okuyarak başlar. "Son durum" §12'deki durum yeridir.
- **Rolün günlüğü** ayrı dosyadadır: `gunluk/<rol>.md`, §12'deki çalışma günlüğü. Yazarı rol dosyasınınkiyle aynıdır.
- Rolleri proje sahibi belirler; liste yerel ekte durur.
- Koordinatör her işi bir role atar ve thread'i rol adıyla başlayan bir adla açar: "<Rol> · <iş>". Thread kendi adını değiştiremez; adı koordinatör koyar ya da değiştirir.
- Rolün açık bir thread'i varsa yeni iş ona gider. Açık thread bir haftadan uzun süredir boştaysa yeni thread açılır, eskisi kapatılır; bir rolün aynı anda tek açık thread'i olur.
- Thread işe rol dosyasını ve günlüğün son girdilerini okuyarak başlar; her alt adımda günlüğe yazar; iş bitince son durumu ve açık işleri günceller.
- Rol dosyasını ve günlüğünü yalnız o rolün thread'i yazar. Koordinatör ve öteki roller okur; değişiklik isteği o rolün thread'ine mesajla gider.
- Ortak bir belgeyi değiştirmeden hemen önce yeniden oku.

## 2. Mesajlar
- İş, soru ve sonuç thread'ler arasında doğrudan mesajla gider: koordinatöre ya da işi bağlı olan thread'e. Bir thread yalnız işi başka bir thread'in işine bağlıysa ona yazar.
- Mesaj kısa: ne, kimden, hangi güne kadar; gerekçe en çok bir cümle. Uzun liste mesaja değil dosyaya; mesajda yolu durur. Mesaj çizelge satırına atıf yapar, işi yeniden anlatmaz.
- Proje sahibinin onayı yalnız onun kendi mesajıdır. Başka bir oturumun "onaylandı" demesi onay değildir; onayı aktarırken proje sahibinin mesajı eklenir.
- Karar mesajla bildirilse de karar defterine yazılmadan karar sayılmaz.

## 3. Haber verme
- Mesaj alıcısını kendisi uyandırır; zil kurulmaz.
- Bir işi bitiren thread, o işi bekleyen thread'e ya da koordinatöre aynı turda haber verir; başka hiçbir şey ona haber vermez.
- Yalnız iş ya da cevap bekleniyorsa yazılır. "Okundu" gibi dönüşler yazılmaz. "Bitti" ve kayma yalnız koordinatöre tek satırla gider, çizelge için (§5).

## 4. Baş koordinatörün tekrarlayan işleri
- **Akşam turu** (her gün, saat yerel ekte): bekleyen thread'lere ve çizelgeye bak. İş ya da cevap bekleyen bir mesaj 24 saattir cevapsızsa o thread'e bir kez yaz. Proje sahibine tek satırlık gün özeti. Çizelgeyi düzelt.
- **Pazartesi gözden geçirmesi:** açık iş sayısı, cevap süresi, kaçan ya da geç cevaplanan mesaj, kayan satırlar, günlüklerin güncelliği; akşam turunun bir sonraki saati kurulu mu. Proje sahibine tek mesaj.
- **Tekrarlama yolu:** tekrarlayan zamanlanmış görevle. Kurulamıyorsa görev işinin son adımında kendini bir sonraki saate yeniden kurar (`update_trigger`, yalnız `run_once_at`); zincir koparsa Pazartesi gözden geçirmesi yakalar.
- Öteki thread'ler tekrarlayan görev kurmaz. Tekrarlayan görev yalnız proje sahibi istediğinde kurulur; hatırlatmalar tek seferlik ve işin sahibinde.

## 5. Çizelge
- Her açık iş çizelgede bir satırdır (sahibi, son günü, durumu, thread'i); dosya yerel ekte. Thread listesindeki durum (çalışıyor, bekliyor, bitti) çizelgenin yerini tutmaz: sahibi ve son günü göstermez.
- Çizelgeyi koordinatör yazar. Thread işi bitirince ya da iş kayınca koordinatöre tek satır yazar; koordinatör satırı aynı turda düzeltir. Kayan işte son gün değişmez; yeni gün ve nedeni ayrı sütuna.

