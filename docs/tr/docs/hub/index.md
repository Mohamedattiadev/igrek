# Hub kurulumu

Hub, takımının üzerinden bağlandığı küçük sunucudur. Paylaşılan işi bilgisayarlarınız arasında taşır, biri kapalıyken saklar. Yalnızca şifreli veri tutar, projelerini okuyamaz. Yalnızca başkalarıyla çalışmak için gerekir; Igrek onsuz da tek başına çalışır. Kurulumu yaklaşık on dakika sürer. Igrek'te Takım sayfasındaki *Takım sunucusu kur* aynı adımları gösterir.

## Ne gerekir

Küçük bir Linux sunucu: 1 işlemci ve 1 GB bellek, 80 ve 443 portları açık, Docker ve Docker Compose kurulu. Çoğu barındırma firması ayda birkaç dolara kiralar. Ayrıca DNS kaydı ekleyebileceğin bir alan adı ya da alt alan adı gerekir, örneğin `hub.sirketin.com`.

## 1. Alan adını sunucuya yönlendir

Alan adının DNS ayarlarında bu adı sunucunun IP adresine yönlendiren bir A kaydı ekle. Yeni bir kaydın görünmesi birkaç dakikadan bir saate kadar sürebilir. Ad sunucuyu gösterince hub HTTPS sertifikasını kendisi alır.

## 2. Komutu sunucuda çalıştır

Sunucuya Docker kullanabilen normal bir kullanıcıyla gir ve kendi alan adınla şunu çalıştır:

`curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install-hub.sh | sh -s -- hub.example.com`

Hub'ı `~/igrek-hub` klasörüne indirir, HTTPS arkasında başlatır, `hub.env` içinde bir yedek anahtarı oluşturur ve günlük yedeği açar. Sonunda `igrek-invite:` ile başlayan bir bağlantı satırı yazar.

## 3. Bağlantı satırını Igrek'e yapıştır

Igrek'te Takım sayfasında *Bağlantı satırım var*'ı seç ve satırı yapıştır. Takımın ilk yöneticisi olursun ve kendi şifreni seçersin. Satır bir kez ve bir gün geçerlidir. Sonradan yeni bir satır için hub klasöründe: `docker compose exec hub igrek-hub connect-line admin https://hub.example.com`. Takım arkadaşların Takım sayfasında senin oluşturduğun satırlarla katılır.

## Güncelleme

Aynı komutu yeniden çalıştır. Yeni hub'ı indirir ve yeniden başlatır; veri, yedek anahtarı ve yöneticiler kalır.

## Yedekler

Hub her gün veritabanının şifreli bir kopyasını alır ve en yeni 14 tanesini kendi verisinin içinde tutar. `hub.env` dosyasını sunucunun dışında güvenli bir yere kopyala: içindeki anahtar olmadan hiçbir yedek açılmaz. Hemen bir yedek: `docker compose exec hub igrek-hub backup`. Yedekleri sunucunun dışında da tutmak için `hub.env` dosyasına `HUB_S3_ENDPOINT`, `HUB_S3_BUCKET`, `HUB_S3_ACCESS_KEY` ve `HUB_S3_SECRET_KEY` (depolaman istiyorsa `HUB_S3_REGION` da) ekle ve `docker compose up -d hub` çalıştır; S3 uyumlu her depolama olur.

## Yedekten dönme

Yedeklerin adı zamanlarıdır, örneğin `hub-2026-12-01T03-00-00-000Z.geb`. Görmek için hub klasöründe dışarı kopyala: `docker compose cp hub:/data/backups ./backups`. Sonra hub'ı durdur, istediğin dosyayı geri yükle ve yeniden başlat:

`docker compose stop hub`  
`docker compose run --rm hub restore /data/backups/hub-TARIH.geb`  
`docker compose up -d hub`

Yerine geçtiği veritabanı yanında saklanır.

## Yeni sunucuya taşıma

Kurulum komutunu çalıştırmadan önce sakladığın `hub.env` dosyasını yeni sunucuda `~/igrek-hub` içine koy, hub aynı anahtarı kullansın. Sonra yedek dosyasını da o klasöre koy ve hub durmuşken şunları çalıştır: `chmod a+r hub-TARIH.geb` ve `docker compose run --rm -v "$PWD:/restore:ro" hub restore /restore/hub-TARIH.geb`. Hub'ı başlat ve alan adını yeni sunucuya yönlendir.
