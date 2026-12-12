
# NovaStore E-Ticaret Veri Tabanı Projesi

NovaStore adlı hayalî bir e-ticaret şirketi için SQL Server üzerinde hazırlanmış ilişkisel veri tabanı projesidir.

## Proje İçeriği

- 5 tablo: `Categories`, `Products`, `Customers`, `Orders`, `OrderDetails`
- Primary Key, Foreign Key, UNIQUE, DEFAULT ve Identity kısıtları
- Örnek veriler (5 kategori, 12 ürün, 6 müşteri, 10 sipariş, 18 sipariş detayı)
- 6 rapor sorgusu (WHERE, INNER JOIN, çoklu JOIN, LEFT JOIN, GROUP BY, SUM, DATEDIFF)
- `vw_SiparisOzet` VIEW'ı
- `BACKUP DATABASE` komutu

## Kullanılan Teknolojiler

- Microsoft SQL Server 2025 Express
- SQL Server Management Studio 22 (SSMS)
- T-SQL

## Klasör Yapısı

| Klasör | İçerik |
|---|---|
| `SQL/` | Tüm kodları içeren `.sql` dosyası |
| `Documentation/` | Ekran görüntülü Word proje raporu |
| `Diagrams/` | Veri tabanı ilişkisel diyagramı (PNG) |

## Nasıl Çalıştırılır?

1. SSMS ile SQL Server'a bağlanın.
2. `SQL/OzgePolat_NovaStore_Proje.sql` dosyasını açın.
3. `F5` ile çalıştırın. Dosya baştan sona yeniden çalıştırılabilir.
4. Dosyanın sonundaki `BACKUP DATABASE` komutu için `C:\Yedek\` klasörü önceden oluşturulmalıdır.

## Hazırlayan

Özge POLAT
