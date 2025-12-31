# AdventureWorks2025 analys
Projektet innehåller en komplett försäljningsanalys av AdventureWorks med fokus på produktstruktur, intäkter, tidsutveckling, kundbeteende och regional prestation.  

### Sammanfattning:
- **Sortiment & försäljning**: Bikes och Components dominerar intäkterna (cirka $94,65M). Accessories och Clothing är mindre viktiga. Försäljning och ordervolym ökar stabilt 2022–2024 med tydliga säsongsmönster;
- **Regioner**: Högst total försäljning i Southwest - US ($27,2M) och Canada ($18,4M). Högst genomsnittligt ordervärde i Southwest - US, France och Canada, drivet av företagskunder;
- **Kunder**: B2B-kunder har högre ordervärde och årligt CLV än B2C. Champions och Loyal-segment genererar mest intäkter, At Risk-segmentet har fortsatt värde. Privatkunder har högre churn (≈39%) än företagskunder (≈27%), med ökning under 2025.

### Rekommendationer
- **Fokusera kärnprodukter**: Prioritera Bikes och Components i lager, marknadsföring och kampanjer.
- **Säsongsplanering**: Anpassa lager och kampanjer efter försäljningscykler.
- **Regionfokus**: Extra fokus på Southwest – US och Canada; analysera lågpresterande regioner.
- **Kundlojalitet & retention**: Engagera Champions och Loyal kunder, återaktivera At Risk, minska B2C-churn med riktade program.

## Rapport

### 1. Antal produkter per kategori
- Produktsortimentet är tydligt koncentrerat till Components och Bikes, vilket indikerar att dessa kategorier är kärnan i företagets erbjudande.

| Kategori     | Antal Produkter |
|-------------|----------|
| Components  | 134      |
| Bikes       | 97       |
| Clothing    | 35       |
| Accessories | 29       |


### 2. Total försäljning per produktkategori
![alt text](img/TotalFörsäljningPerProduktkategori.png)

### 3. Försäljningstrend per månad
- Försäljningen har en tydligt uppåtgående trend över hela perioden. De mycket låga värdena i maj och juni 2025 avviker från övriga observationer och bör därför tolkas med försiktighet samt undersökas vidare ur ett datakvalitetsperspektiv.  

![- Viz](img/FörsäljningstrendPerMånad.png)

### 4. Försäljning och antal ordrar per år  
| År   | Antal Ordrar | Försäljning |
|------|--------|-------------|
| 2022 | 1692   | $16.3M      |
| 2023 | 3830   | $35.5M      |
| 2024 | 14244  | $49M        |
| 2025 | 11699  | $22.3M      |

### 5. Top 10 produkter efter försäljning
![alt text](img/Top10ProdukterEfterFörsäljning.png)

### 6. Försäljning och antal kunder per region
- Southwest - US är den starkaste regionen med högst försäljning och flest kunder.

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


### 7. Genomsnittligt ordervärde per region och kundtyp
![- Viz](img/GenomsnittligtOrdervärdePerRegionOchKundtyp.png)


## Djupanalys - Kundvärde-analys  
### 1. Mest värdefulla kunder  
|Kund                               |Intäkt  |
|-----------------------------------|--------|
|Brakes and Gears                   | $989184|
|Excellent Riding Supplies          | $961675|
|Vigorous Exercise Company          | $954021|
|Totes & Baskets Company            | $919801|
|Retail Mall                        | $901346|
|Corner Bicycle Supply              | $887090|

### 2. Customer churn trend  
- Privatkunder står för en stor majoritet av churn, medan företagskunder påverkas i betydligt mindre utsträckning.

|Kundtyp   | Churned|  Total| Procentsats|
|----------|--------|-------|--------|
|Company   |     173|    635|     27%|
|Individual|    7184|  18484|     39%|

![alt text](img/CustomerChurn.png)  

### 3. Kundgrupper att prioritera  
- För att segmentera kunderna och identifiera vilka grupper som bör prioriteras användes **RFM-ramverket**, där varje kund poängsattes utifrån **Recency**, **Frequency** och **Monetary**. Dessa poäng användes för att dela in kunderna i fem huvudsakliga kundgrupper:
    - **Champions** - högspenderande kunder;
    - **Loyal** - återkommande kunder;
    - **At Risk** - värdefulla kunder som inte har handlat nyligen;
    - **New Customers** - nyligen tillkomna kunder med begränsad historik;
    - **Churned** - kunder som inte köpt på länge.  

![alt text](img/GenomsnittligIntäktPerSegmentOchKundtyp.png)  

### 4. Customer lifetime value per segment   
- Eftersom endast tre års försäljningsdata finns tillgänglig beräknas ett **historiskt årligt CLV**, där kundernas totala köp skalas till ett års genomsnitt.  

|Segment  |  Företagskund|Privatkund|
|------------|---------|----------|
|Champion    |  $111319|     $3819|
|At Risk     |  $107459|     $5013|
|Loyal       |   $99662|     $2463|
|Churned     |     $130|     $1030|
|New Customer|      NaN|     $3534|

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