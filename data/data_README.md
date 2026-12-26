# Data

## Flight Performance Dataset

The primary dataset (`al_perf.csv`) contains 619,025 domestic flight records from August 2024, obtained from the U.S. Department of Transportation's Bureau of Transportation Statistics (BTS).

Due to its size (approximately 267 MB), the dataset is not included in this repository.

[Download the dataset from BTS](https://www.transtats.bts.gov/DL_SelectFields.aspx?QO_fu146_anzr=b0-gvzr&gnoyr_VQ=FGJ)

Check Prezipped File. Select August 2024 and all available fields.

## Dimension Tables

The `dimension_tables/` directory contains six lookup tables used to supplement the primary flight performance dataset.

| File | Description |
|---|---|
| `L_AIRLINE_ID.csv` | Airline IDs and names |
| `L_AIRPORT_ID.csv` | Airport IDs and names |
| `L_AIRPORT.csv` | Airport codes and names |
| `L_CANCELATION.csv` | Flight cancellation reasons |
| `L_DISTANCE_GROUP_250.csv` | Flight distance categories |
| `L_WEEKDAYS.csv` | Day-of-week codes and names |

### Data Resources

- [BTS Flight Performance Dataset](https://www.transtats.bts.gov/DL_SelectFields.aspx?QO_fu146_anzr=b0-gvzr&gnoyr_VQ=FGJ)
- [BTS Glossary of Transportation Terms](https://www.transtats.bts.gov/Glossary.asp)