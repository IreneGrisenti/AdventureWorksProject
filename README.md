# AdventureWorks2025 analys
Txt - summary

## Rapport
The analysis answers questions like:
### Antal produkter per kategori
| Kategori     | Ant Produkter |
|-------------|----------|
| Components  | 134      |
| Bikes       | 97       |
| Clothing    | 35       |
| Accessories | 29       |


### Total försäljning per produktkategori
| Kategori    | Försäljning |
|-------------|---------|
| Bikes       | $94.7M  |
| Components  | $11.8M  |
| Clothing    | $2.1M   |
| Accessories | $1.2M   |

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
![Viz](img/Top10Produkter.png)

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