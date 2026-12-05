# Yeni Projects kipi (deneme)

**Deneme: sahada henüz denenmedi.** Kurallar ilk kullanımlarda değişebilir.

Yeni Projects'te projenin bir koordinatörü vardır; her iş kendi thread'inde yürür. Koordinatör thread başlatır, thread'lere yazar, sonuçları proje sahibine toplu bildirir. Bu dosya bu kipin §1–5'ini ve kurulumunu tutar; geri kalan her kural `SKILL.md`'dedir ve bu kipte de geçerlidir. Kutu ve zil bu kipte yoktur.

Projeye özel olanlar (belgelerin yolları, saat dilimi, konu sahipleri) proje dosyalarındaki **yerel ektedir:** `koordinasyon/PROTOKOL.md`. Proje hafızasında yalnız ona işaret eden bir satır durur. Önce yerel eki oku; bu kurallarla çelişirse bu kurallar geçerlidir, yalnız yerel ekin adlandırdığı şeyler (yol, saat, sahip) yerel ekten alınır.

**Baş koordinatör:** projenin koordinatörü. Karar defterini ve çizelgeyi tutar, akşam turunu ve Pazartesi gözden geçirmesini çalıştırır, protokolün sahibidir.

## 1. Belgeler
- Karar defteri, çizelge, tek kaynaklar ve çalışma günlükleri proje dosyalarında durur (yerleri yerel ekte). Proje hafızası bunların yerini tutmaz (`SKILL.md` §0).
- Proje dosyalarında son yazan kazanır; bu yüzden her belgenin tek yazarı vardır. Karar defterini ve çizelgeyi yalnız koordinatör yazar.
- Çalışma günlüğü konuya göre bir dosyadır (`gunluk/<konu>.md`). Aynı konuda iki thread birlikte çalışıyorsa her biri kendi dosyasını açar (`gunluk/<konu>-<iş>.md`). Dosyanın başındaki "Durum" bölümü `SKILL.md` §12'deki durum yeridir.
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
- **Tekrarlama yolu:** tekrarlayan zamanlanmış görevle. Kurulamıyorsa klasik kipteki yol (`klasik.md` §4): görev son adımında kendini bir sonraki saate yeniden kurar.
- Öteki thread'ler tekrarlayan görev kurmaz. Tekrarlayan görev yalnız proje sahibi istediğinde kurulur; hatırlatmalar tek seferlik ve işin sahibinde.

## 5. Çizelge
- Her açık iş çizelgede bir satırdır (sahibi, son günü, durumu, thread'i); dosya yerel ekte. Thread listesindeki durum (çalışıyor, bekliyor, bitti) çizelgenin yerini tutmaz: sahibi ve son günü göstermez.
- Çizelgeyi koordinatör yazar. Thread işi bitirince ya da iş kayınca koordinatöre tek satır yazar; koordinatör satırı aynı turda düzeltir. Kayan işte son gün değişmez; yeni gün ve nedeni ayrı sütuna.

## 14. Yeni projede kurulum (yeni kip)
0. Katalogdaki skill ve araçların kurulu olduğuna bakılır (`SKILL.md` §11).
1. Koordinatör yerel eki aşağıdaki şablonla yazar; karar defterini, çizelgeyi ve `gunluk/` klasörünü açar. Proje hafızasına yerel eke işaret eden tek satırı yazar.
2. Koordinatör akşam turunu ve Pazartesi gözden geçirmesini §4'e göre kurar.
3. Strateji ve pazarlama işi `references/yontem.md` §3'teki yol haritasıyla başlar.

Yerel ek şablonu (`koordinasyon/PROTOKOL.md`):
```
# <Proje> · koordinasyon yerel eki
Kurallar: director skill'i, yeni Projects kipi (v3.0). Bu dosya yalnız projeye özel olanları tutar.
Saat dilimi: <ör. Europe/Istanbul> · Akşam turu: <saat, görev no> · Pazartesi gözden geçirmesi: <saat, görev no>
Karar defteri: <yol> · Çizelge: <yol> · Çalışma günlükleri: gunluk/ · Kalite hedefleri: <site, görsel, sunum>
Tasarım sistemi: <artifact bağlantısı> · DESIGN.md: <depodaki yolu>
Tek kaynaklar: | Ne | Nerede | Sahibi |
Konu sahipleri: <konu → thread>
Yerel istisnalar: <varsa, tarihiyle>
```
