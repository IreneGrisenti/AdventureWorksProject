# AdventureWorks2025 analys
Projektet innehåller en komplett försäljningsanalys av AdventureWorks med fokus på produktstruktur, intäkter, tidsutveckling, kundbeteende och regional prestation.  

### Sammanfattning:
- **Sortiment & försäljning**: Bikes och Components dominerar intäkterna (~$94,65M). Accessories och Clothing är mindre viktiga. Försäljning och ordervolym ökar stabilt 2022–2024 med tydliga säsongsmönster;
- **Regioner**: Högst total försäljning i Southwest - US ($27,2M) och Canada ($18,4M). Högst genomsnittligt ordervärde i Southwest - US, France och Canada, drivet av företagskunder;
- **Kunder**: B2B-kunder har högre ordervärde och årligt CLV än B2C. Champions och Loyal-segment genererar mest intäkter, At Risk-segmentet har fortsatt värde. Privatkunder har högre churn (≈39%) än företagskunder (≈27%), med ökning under 2025.

### Rekommendationer
- **Fokusera kärnprodukter**: Prioritera Bikes och Components i lager, marknadsföring och kampanjer.
- **Säsongsplanering**: Anpassa lager och kampanjer efter försäljningscykler.
- **Regionfokus**: Extra fokus på Southwest – US och Canada; analysera lågpresterande regioner.
- **Kundlojalitet & retention**: Engagera Champions och Loyal kunder, återaktivera At Risk, minska B2C-churn med riktade program.

## Rapport


### Antal produkter per kategori
| Kategori     | Antal Produkter |
|-------------|----------|
| Components  | 134      |
| Bikes       | 97       |
| Clothing    | 35       |
| Accessories | 29       |


### Total försäljning per produktkategori
![alt text](img/TotalFörsäljningPerProduktkategori.png)

### Försäljningstrend per månad
![- Viz](img/FörsäljningstrendPerMånad.png)

### Försäljning och antal ordrar per år
| År   | Ant Ordrar | Försäljning |
|------|--------|-------------|
| 2022 | 1692   | $16.3M      |
| 2023 | 3830   | $35.5M      |
| 2024 | 14244  | $49M        |
| 2025 | 11699  | $22.3M      |

### Top 10 produkter efter försäljning
![alt text](img/Top10ProdukterEfterFörsäljning.png)

### Försäljning och antal kunder per region
| Region          | Försäljning     | Ant Kunder |
|-----------------|-------------|---------------|
| Southwest - US  | $27.1M  | 4565          |
| Canada          | $18.3M  | 1677          |
| Northwest - US  | $18M    | 3428          |
| Australia       | $11.8M  | 3625          |
| Central - US    | $8.9M   | 69            |
| Southeast - US  | $8.8M   | 91            |
| United Kingdom  | $8.5M   | 1951          |
| France          | $8.1M   | 1844          |
| Northeast - US  | $7.8M   | 57            |
| Germany         | $5.4M   | 1812          |


### Genomsnittligt ordervärde per region och kundtyp
![- Viz](img/GenomsnittligtOrdervärdePerRegionOchKundtyp.png)


## Djupanalys - Kundvärde-analys  
### Mest värdefulla kunder  
|Kund                               |Intäkt  |
|-----------------------------------|--------|
|Brakes and Gears                   | $989184|
|Excellent Riding Supplies          | $961675|
|Vigorous Exercise Company          | $954021|
|Totes & Baskets Company            | $919801|
|Retail Mall                        | $901346|
|Corner Bicycle Supply              | $887090|

### Customer churn trend  
![alt text](img/CustomerChurn.png)  

### Kundgrupper att prioritera  
![alt text](img/GenomsnittligIntäktPerSegmentOchKundtyp.png)  

### Customer lifetime value per segment   
|Segment  |  Företagskund  |Privatkund|
|--------------|-----------|----------|
|At Risk       |107459.21  |   5013.62|
|Champion      |111319.44  |   3819.21|
|Churned       |   130.11  |   1030.99|
|Loyal         | 99662.98  |   2463.80|
|New Customer  |      NaN  |   3534.92|

## Miljö
- Python: 3.13.7
- Paket: Numpy, Pandas, Matplotlib, Jupyter, Pyodbc, Sqlalchemy (se requirements.txt)

## Kom igång
 
**klona repon**  
git clone https://github.com/IreneGrisenti/AdventureWorksProject.git       

**Skapa och aktivera virtuell miljö**:  
python -m venv .venv

**Windows PowerShell**:  
.venv\Scripts\Activate

**macOS/Linux**:  
source .venv/bin/activate

**installera beroenden**:  
cd AdventureWorksProject 
python -m pip install -r requirements.txt