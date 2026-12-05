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

## 6. Tek kaynaklar ve tek yazar
- Kararlar (karar defteri), terimler, ekran metinleri, yasal metinler ve tasarım birer tek kaynakta durur (yerleri yerel ekte). Kutular ve mesajlar kaynağa bağlantı verir, metni kopyalamaz. Kaynakla kutu ya da mesaj çelişirse kaynak geçerlidir.
- **Her belgenin tek yazarı var:** kutu, rol dosyası, karar defteri, çizelge, çalışma günlüğü ve her tek kaynak. Kimse başkasının belgesine ya da satırına yazmaz; değişiklik isteği sahibine gider.
- **Karar defteri, çizelge ve tek kaynaklar dosyadadır.** Proje hafızası ya da sohbet özeti bunların yerini tutmaz; hafızada en çok yerlerini gösteren satır durur.

## 7. Proje sahibiyle iletişim (kalıcı)
1. Proje sahibine bir soruyu yalnız o sorunun **sahibi** sorar.
2. Başkasının sorusunu yalnız cevabı senin kararını, işini doğrudan etkiliyor ya da durduruyorsa sorarsın; etkilemiyorsa sormaz, aktarmaz, hatırlatmazsın.
3. Proje sahibinin cevabını soruyu soranın kutusundan (kutusu yoksa ondan ya da koordinatörden) öğrenirsin; aynı soruyu proje sahibine yeniden sormazsın.
4. Proje sahibine giden özetlerde başka kutuların ya da thread'lerin açık sorularını "senin kararın" diye listelemezsin.
5. Proje sahibine bildirim yalnız ondan karar gerektiğinde. Öteki turlar sessizdir.

## 8. Kalite kapıları
- **Kör jüri (`jury`):** dışarıya görünen her sayfa, site, sunum, paylaşım görseli ve tasarım. Puan bir öncekinin altına düşerse yayına girmez. Her turda yeni değerlendirici; ona niyet anlatılmaz. Hedefler yerel ekte.
- **Yönetim kurulu (`founder` · board):** dışarıya giden her metin ve kurulun değerlendirebileceği her karar proje sahibine gitmeden önce. Founder'ın kurul üyelerine Director'ın rolleri eklenir (CMO, CSO, CFO, COO, CLO, Pazar Araştırma, Satın Alma, seri girişimci, müşteri gözü, yatırımcı, sosyal medya ve halkla ilişkiler): `references/kurul.tr.md`. Her görüşte "kitap ne der" (`references/yontem.tr.md`) ve "pratikte ne olur" ayrı yazılır. Bulgular ve ayrılıklar açıkça yazılır; karar proje sahibinin.
- **Skill ve araçlar:** işe uyan skill §11'deki katalogdan seçilir. Belge, sunum, tablo ve tasarım Claude'un Artifact türleriyle (Docs, Slides, Sheets, Design); dosya biçimi istenirse docx, pptx, xlsx.
- Metinler kısa ve insan yazmış gibi okunur.

## 9. Tasarım işi
- **Tasarım Claude Design'da yapılır:** ekran, akış, sayfa, poster, paylaşım görseli gibi bakılarak değerlendirilen her iş Design artifact türünde; sunum Slides, belge Docs. Elle HTML yalnız tür yoksa.
- **Tek görsel kaynak tasarım sistemidir** (Design System artifact'ı; adı ve bağlantısı yerel ekte): renk, yazı, simge, köşe, gölge, boşluk tokenları ve bileşen kartları orada. Yeni bileşen önce oraya girer, kod oradan okur.
- **Depodaki `DESIGN.md`** kodun tasarım kurallarıdır; arayüz koduna dokunan oturum önce onu okur. Tasarım sistemi değişince `DESIGN.md` aynı yayında güncellenir.
- **Referanslar:** proje sahibinin verdiği referanslardan yalnız biçim alınır (yerleşim, akış, köşe, hap); renk, yazı, simge ve gölge tasarım sisteminden. Her referans karar defterinin referans listesine kaynağı ve hangi işte kullanıldığıyla yazılır.
- **Site ve sayfa yapımı `awwwards`** ile; arayüz denetimi `web-design-guidelines` ve Hallmark (§11); erişilebilirlik tabanı: kontrast kontrolde 3:1, yazıda 4,5:1; dokunma alanı 44 px.
- **Kör jüri (`jury`)** her dışa görünen işte (§8); değerlendiriciye niyet, brif ya da tasarım sistemi verilmez.
- Logo ve marka varlıkları proje sahibine sorulmadan değişmez. Canlı olmayan özellik görselde gösterilmez.

## 10. Kod işi
- **Kod yazan oturum `ponytail` kipinde çalışır:** işi bütünüyle çözen en küçük değişiklik; istenmeyen soyutlama, seçenek ve bağımlılık yok; değişikliğin dokunduğu çağıranlar, testler ve fikstürler de aynı işte.
- **Her değişiklik `ponytail-review`'dan geçer:** commit'ten önce, değişikliği yazan oturumda. Bulgular düzeltilir ya da gerekçesiyle kutuya ya da günlüğe yazılır; incelenmemiş değişiklik yayına girmez.
- **Depo düzenli olarak `ponytail-audit`'ten geçer:** her yayın kesiminden önce ve büyük bir iş bitince. Rapor değiştirmez; bulgular sıraya girer, güvenlik ve veri kaybı bulguları önce.
- **Projenin `CLAUDE.md`'si önce gelir:** model ve çaba ayrımı (güvenlik, izin modeli, migration ve mimari güçlü modelde yüksek çabayla; test, metin ve küçük arayüz hafif modelde), migration ve yetki kuralları.
- Güvenlik, izin ve veri taşıyan işte işi yapmayan bir oturumun bağımsız incelemesi; alt ajan dosyaya yazmaz, aynı anda en çok iki alt ajan.
- Commit, push, üretim ve ödeme paneli yalnız proje sahibinin açık izniyle. Kimlik bilgisi yazdırılmaz.
- Yeni skill ya da MCP aracından önce güvenlik taraması (SkillSpector, §11).

## 11. Skill ve araç kataloğu
Yalnız bu liste kapı ve kural sayılır; listede olmayan bir skill işe uyuyorsa kullanılabilir ama kalıcı olarak eklenmesi bu skill'in sürümüyle olur. Kurulmamış bir skill'in kapısı atlanmaz: proje sahibine tek satır yazılır.

| Ad | Ne için | Ne zaman | Kaynak · lisans |
|---|---|---|---|
| `jury` | Dışa görünen sayfa, site, sunum ve görselin kör puanı ve düzeltme listesi | Yayından önce; her turda yeni değerlendirici, ona niyet anlatılmaz; puan düşerse yayın yok | github.com/juliobsz/skills · MIT |
| `awwwards` | Site ve tanıtım sayfası yapımı | Yeni site ya da büyük yenileme; puanı `jury` verir | github.com/juliobsz/skills · MIT |
| `web-design-guidelines` | Arayüz kodunu Web Interface Guidelines'a göre denetler; yalnız `dosya:satır` bulgusu yazar, kodu değiştirmez | Arayüz değişikliği yayına girmeden | github.com/vercel-labs/web-interface-guidelines · MIT; kurallar sabit bir commit'ten kopyalanır |
| Hallmark | Arayüz ve metinde erişilebilirlik, yerleşim ve kalıp denetimi (`sloplint`) | Yeni ekran ya da sayfa yayından önce. Yalnız denetim kipi; yeniden tasarım, düzenleme kancası ve görsel üretimi kullanılmaz. Bulgular üçe ayrılır: gerçek hata düzeltilir, tasarım tercihi proje sahibine, bize uymayan kural yok sayılır | github.com/nutlope/hallmark · MIT |
| `founder` (`founder-board`, `-competitors`, `-consumer`, `-pricing`, `-offer`, `-cfo`, `-marketing`, `-brand`, `-ops`, `-launch`, `-plan`) | Yönetim kurulu (board), rakip, fiyat, teklif, alıcı paneli, CFO, pazarlama, marka, operasyon, lansman | Dışa giden her metin ve karar proje sahibine gitmeden önce board'dan geçer; öteki modlar işe göre | github.com/Jakeschincariol/founder-skill · MIT |
| `deep-research` | Çok kaynaklı, kaynak gösteren araştırma raporu | Pazar, rakip, mevzuat gibi birden çok kaynağı tartmak gereken sorular | Claude'un yerleşik skill'i |
| `ponytail` | En küçük tam değişiklik; `ponytail-review` değişiklik incelemesi, `ponytail-audit` depo denetimi | Kod yazan her oturumda açık; her değişiklik commit'ten önce `ponytail-review`'dan; depo her yayın kesiminden önce ve büyük iş bitince `ponytail-audit`'ten | github.com/DietrichGebert/ponytail · MIT |
| SkillSpector | Skill, komut, eklenti ve MCP sunucusu için güvenlik taraması (istem enjeksiyonu, veri sızdırma, tedarik zinciri…) | Yeni skill, MCP aracı ya da eklentiden önce; bunlar değişince. Statik tarama CI'da; sürüm sabit commit'le kurulur | github.com/NVIDIA/skillspector · Apache 2.0; `skill-inspector` skill'i ve `skillspector` komutu |

**Kurulum.** Director'ı kullanan bu skill ve araçları da kurar: Claude Code'da depodaki `install.sh` tek komutla hepsini sabit sürümleriyle kurar ve SkillSpector'la tarar (README). Kurulmadan önce SkillSpector'dan geçirilir (SkillSpector'ın kendisi hariç). Kurulu olmayanı oturum açılışta proje sahibine tek satırla bildirir.

## 12. Bağlam ve kayıt
Bağlam dolunca sohbet özetlenir (sıkıştırma); özete girmeyen kaybolur. Kalıcı olan yalnız dosyadadır.
- **Her karar, bulgu ve yarım iş dosyaya yazılır:** kutuya, karar defterine, çizelgeye ya da çalışma günlüğüne (yerleri yerel ekte). Yalnız sohbette kalan şey yapılmamış sayılır.
- **Çalışma günlüğü:** her alt adımın sonunda, commit'ten önce bir girdi: tarih-saat, adım, yapılanlar, testler, kararlar, park edilenler, sıradaki.
- **Durum yeri güncel kalır** (kutunun başı ya da rol dosyasının "Son durum" bölümü; kod projesinde ayrıca projenin durum bölümü): önemli bir karar ya da ölçüm çıkınca hemen yazılır, iş sonuna bırakılmaz.
- **Bağlam %60'ı geçince devir notu:** günlüğe nerede kalındığı, dokunulan dosyalar, yüklenmemiş ya da commit'lenmemiş değişiklikler, sıradaki adım, açık sorular. Yüklenmesi gereken kutu ya da belge varsa önce yüklenir.
- **Sıkıştırmadan sonra ilk iş durumu doğrulamaktır, özete güvenmeden:** kendi kutusu ya da rol dosyası, günlüğün son girdileri, kendi çizelge satırları; kod oturumunda `git status`, `git log -5` ve durum bölümü. Özette "yapıldı" yazıp dosyada görünmeyen iş yapılmamış sayılır. Yüklemeden ya da yazmadan önce belge yeniden okunur (§1).
- **Gözetimsiz oturumda** süre biterken yarım iş commit'lenmez; nerede kalındığı günlüğe ve durum yerine yazılır.
- Geniş okuma ve tarama alt ajana verilir ki bağlam küçük kalsın; alt ajan dosyaya yazmaz (§10).

## 13. Saat ve teknik notlar
- Saat projenin saat dilimindeki gerçek saattir (ör. `TZ=Europe/Istanbul date`; dilim yerel ekte); oturumun kendi saatine güvenme.
- Proje sahibinin bilgisayarına bağlı bir görevin metni (prompt) ancak o bilgisayara bağlı bir oturumdan değişir; bir görevin metni yalnız bağlı olduğu sohbetten değişir. Saat değiştirmek her yerden olur.
- Bazı oturumlarda `update_trigger` izin sorar. İzni proje sahibi verir; oturum izin ayarını kendisi değiştirmez, onay vermez, etrafından dolaşmaz.

## 14. Yeni projede kurulum
0. Katalogdaki skill ve araçların kurulu olduğuna bakılır (§11).
1. Proje sahibi rolleri belirler. Koordinatör yerel eki aşağıdaki şablonla yazar; karar defterini, çizelgeyi ve her rol için `roller/<rol>.md` ile `gunluk/<rol>.md` dosyalarını açar. Proje hafızasına yerel eke işaret eden tek satırı yazar.
2. Koordinatör akşam turunu ve Pazartesi gözden geçirmesini §4'e göre kurar.
3. Strateji ve pazarlama işi `references/yontem.tr.md` §3'teki yol haritasıyla başlar.

Yerel ek şablonu (`koordinasyon/PROTOKOL.md`):
```
# <Proje> · koordinasyon yerel eki
Kurallar: director-projects skill'i (v0.2, deneme). Bu dosya yalnız projeye özel olanları tutar.
Saat dilimi: <ör. Europe/Istanbul> · Akşam turu: <saat, görev no> · Pazartesi gözden geçirmesi: <saat, görev no>
Karar defteri: <yol> · Çizelge: <yol> · Roller: | Rol | Dosya | Günlük | Açık thread | · Kalite hedefleri: <site, görsel, sunum>
Tasarım sistemi: <artifact bağlantısı> · DESIGN.md: <depodaki yolu>
Tek kaynaklar: | Ne | Nerede | Sahibi |
Konu sahipleri: <konu → rol>
Yerel istisnalar: <varsa, tarihiyle>
```

Rol dosyası şablonu (`roller/<rol>.md`):
```
# <Rol>
Görev: <bu rolün alanı, tek paragraf>
Sahibi olduğu belgeler: <yol listesi>
Açık işler: | İş | Son gün | Çizelge satırı |
Son durum: <tarih-saat · nerede kalındı, sıradaki adım>
Günlük: gunluk/<rol>.md
```
Günlük girdisi (`gunluk/<rol>.md`, en yenisi altta):
```
### <tarih-saat> · <adım>
Yapılan · Test · Kararlar · Park edilen · Sıradaki
```

## 15. Sürüm ve güncelleme
- Kural değişikliği bu skill'de yapılır, yerel eklerde değil. Koordinatör sürüm numarasını artırır, aşağıya bir satır ekler ve skill güncellemesini önerir. Proje sahibine tek satır: "director-projects vX.Y: <ne değişti>".
- Yerel ekteki değişiklik (rol, yol) sürüm saymaz.
- Kural değişikliği İngilizce ve Türkçe metni aynı sürümde günceller; çelişirlerse İngilizce geçerlidir.
- §6–13 director skill'iyle ortaktır; değişince iki skill'in sürümü birlikte artar.
- **v0.2 · 05.12.2026:** kurallar İngilizce (`SKILL.md`, `references/kurul.md`, `yontem.md`); Türkçe eş metin `SKILL.tr.md` ve `references/*.tr.md`. Sahadan: thread adını thread değil koordinatör koyar (§1).
- **v0.1 · 05.12.2026 (deneme):** director v3.0'daki yeni Projects kipinden ayrıldı; rol dosyaları ve ayrı rol günlükleri (§1).
