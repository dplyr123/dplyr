# statistik1

Svenskt studieuppslagsverk för Statistik 1, del 2 (2ST135).
Hela originalfilen ligger i `inst/extdata/Statistik_1_del_2_Uppslagsverk.R`.
Inga externa R-paket krävs för att använda uppslagsverket.

## Installera från lokal källfil

```r
install.packages(file.choose(), repos = NULL, type = "source")
# Välj statistik1_0.1.0.tar.gz, inte GitHub-zipfilen.
library(statistik1)
```

## Användning

```r
uppslagsverk()           # Öppna hela R-filen i redigeraren (interaktivt)
avsnitt()                # Lista avsnitt 00–25
uppslagsverk(6)          # Binomialfördelning
uppslagsverk("Bayes")    # Visa avsnitt med Bayes i rubriken
sok("pbinom")            # Sök i all text och kod
sok("Typ 2", Inf)        # Visa alla träffar
spara_uppslagsverk()     # Spara en redigerbar kopia i arbetskatalogen
```

Använd `getwd()` för att hitta arbetskatalogen. Uppslagsverkets exempel körs inte automatiskt. Kopiera eller markera det kodblock du behöver.

## Installera från GitHub

1. Skapa ett privat repository som heter `statistik1`.
2. Packa upp GitHub-zipfilen och ladda upp innehållet i katalogen `statistik1` så att `DESCRIPTION` ligger i repositoryts rot.
3. Byt platshållaren för författare och e-post i `DESCRIPTION` till dina uppgifter.
4. Installera med koden nedan. Byt `DITT_GITHUB_NAMN` till ditt användarnamn.

```r
install.packages("remotes")
remotes::install_github("DITT_GITHUB_NAMN/statistik1")
library(statistik1)
```

Privata repositories kräver GitHub-autentisering (t.ex. en token som hanteras säkert via miljövariabeln GITHUB_PAT). Lägg aldrig token i källkoden eller repositoryt.

## Ändra uppslagsverket

Redigera filen under `inst/extdata/`. Behåll de numrerade avsnittsrubrikerna som slutar med `----`. Installera sedan om paketet. Originalet ligger inte i `R/` eftersom exemplen där annars riskerar att köras när paketet byggs/laddas.

Detta är studie- och repetitionsmaterial. Kontrollera examinationsregler och rättigheter till innehållet före användning eller eventuell publicering. Paketet har inte körtestats i R i skapandemiljön.
