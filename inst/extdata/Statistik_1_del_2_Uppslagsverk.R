# ============================================================================
# STATISTIK 1 DEL 2 | 2ST135 | STORT TENTAUPPSLAGSVERK I R
# ============================================================================
# Studie- och repetitionsmaterial. Använd på examination endast om tillåtet.
# Öppna i RStudio. Ctrl+F söker efter exempelvis "Bayes", "minst", "Typ 2".
# RStudio: rubriker som slutar på ---- visas i dokumentets avsnittsöversikt.
# Markera en kodrad eller ett kodblock och tryck Ctrl+Enter för att köra.
# Alla exempel använder bas-R; inga paket eller internet krävs.
# Byt ut siffrorna i början av det block du använder. Läs kommentarerna.
# Kör helst ett helt avsnitt i taget; variabler återanvänds i olika avsnitt.
# Decimaltecken i R är punkt. Avrunda först i slutet, enligt uppgiften.
# Kursnotation: N(mu, sigma), dvs andra parametern är STANDARDAVVIKELSEN.
# I annan litteratur skrivs ofta N(mu, sigma^2); R vill alltid ha sd.
# Underlag: 241105, 241207, 250426, exempeltenta HT24 med lösningar,
# äldre tentamensuppgifter 2021–2023 samt exempeltentans R-kod.
# Metoder markerade KOMPLEMENT är allmänna utvidgningar av kursmaterialet.
# Ingen lathund kan garantera att alla framtida uppgifter täcks.

# 00. SNABBINDEX: VILKEN METOD SKA JAG VÄLJA? ----
# A eller B                         -> 02 additionssatsen
# A och B                           -> 02 multiplikationssatsen
# A givet B                         -> 02 betingad sannolikhet
# Orsak givet observerat resultat   -> 03 Bayes / träddiagram
# Välja/rangordna personer          -> 04 kombinatorik
# Värden med sannolikheter i tabell -> 05 sum(p[...]), E(X), Var(X)
# Exakt / minst / högst antal       -> 06 binomial (om oberoende, samma p)
# Dragning utan återläggning        -> 04 kombinationer / hypergeometrisk
# En vikt, tid, poäng, längd         -> 07 pnorm om normalfördelad
# Söker en gräns/percentil          -> 07 qnorm
# Söker nytt medelvärde eller sd    -> 07 standardisering, lös ekvation
# Antal som överskrider normalgräns -> 08 pnorm först, sedan pbinom
# Total vikt/tid/poäng              -> 09 summa: n*mu, sqrt(n)*sigma
# Genomsnitt av flera observationer -> 09 medelvärde: mu, sigma/sqrt(n)
# Skillnad mellan två normalvärden -> 09 differens: varians adderas
# Chi-tvåfördelad slumpvariabel     -> 10 pchisq / qchisq
# Observerade rådata/frekvenser     -> 11 mean, sd, rep, table
# Skatta medelvärde med intervall   -> 12 t.test, tvåsidigt
# Skatta andel med intervall        -> 13 binom.test / prop.test
# Hur många måste ingå i urvalet?   -> 14 stickprovsstorlek, ceiling
# Skillnad mellan två andelar, KI   -> 15 prop.test eller formel
# Före/efter på samma personer      -> 16 parvis t.test
# Två oberoende gruppers medel      -> 17 Welch t-test (komplement)
# Testa påstående om medelvärde     -> 18 + 19 t.test
# Testa påstående om andel          -> 18 + 20 binom.test
# Typ 1, Typ 2, styrka              -> 21
# Två kategoriska variabler         -> 22 chi-två oberoendetest
# En kategorisk variabel jämförs
# med en given fördelning           -> 23 chi-två GOF (anpassningstest)
# Förklara p-värde/KI/antaganden    -> 24 färdiga motiveringsmallar
# Tentaspecifika exempel            -> 25 källindex och kontrollfrågor

# 01. R-GRUNDER, SYMBOLER OCH SPRÅK ----
# Population: hela gruppen vi vill uttala oss om.
# Stickprov: de observationer som faktiskt undersöks.
# Parameter: okänt populationsvärde (mu, p, sigma).
# Punktskattning: stickprovets uppskattning av en parameter (xbar, phat, s).
# Slumpvariabel X: ett numeriskt värde som bestäms av slumpen.
# Diskret: uppräkneliga värden (antal). Kontinuerlig: t.ex. vikt eller tid.
# mu = populationsmedelvärde; sigma = populationsstandardavvikelse.
# sigma^2 = populationsvarians; xbar = stickprovsmedelvärde.
# s = stickprovsstandardavvikelse; s^2 = stickprovsvarians.
# p = populationsandel/sannolikhet; phat = observerad andel = x/n.
# n = urvalets storlek; N = populationens storlek; df = frihetsgrader.
# alpha = signifikansnivå; 1-alpha = konfidensgrad (i ett KI).
# beta = sannolikheten för Typ 2-fel vid ett specifikt alternativ.
# SE = medelfel/standard error: standardavvikelse för en skattning.
# H0 = nollhypotes, H1 = mothypotes. p-värde är INTE populationsandelen p.
# OSU = obundet slumpmässigt urval, alla urval av samma storlek lika sannolika.
# o.l.f.s.v. = oberoende och likafördelade slumpvariabler.
# R: <- tilldelning; == lika med; != inte lika; & och; | eller; ! inte.
# Minst k / åtminstone k = X >= k. Högst k = X <= k.
# Mer än k / överstiger k = X > k. Färre än k / understiger = X < k.
# Exakt k = X == k. Ingen = X == 0. Alla = X == n.
# Diskret: X < 5 betyder X <= 4. X >= 5 betyder X > 4.
# Kontinuerlig: P(X=5)=0, så < och <= ger samma sannolikhet.
# d = sannolikhetsmassa (diskret) / täthet (kontinuerlig).
# p = kumulativ sannolikhet P(X <= gräns), q = kvantil/gräns.
# r = simulera slumpvärden (inte nödvändigt när exakt formel finns).
# lower.tail=FALSE betyder P(X > gräns), INTE P(X >= gräns) för diskret X.
# R:s testalternativ: "less" <, "greater" >, "two.sided" !=.
round(0.040059, digits = 4) # 0.0401
100 * 0.040059             # procent

# 02. MÄNGDLÄRA OCH SANNOLIKHET ----
# P(A) = gynnsamma/möjliga utfall endast om alla utfall är lika sannolika.
# A snitt B (A ∩ B) = båda. A union B (A ∪ B) = minst en, inklusive båda.
# A^c = inte A. A\B = A men inte B. Tom mängd = inga utfall.
# P(A^c)=1-P(A). P(A ∪ B)=P(A)+P(B)-P(A ∩ B).
# P(A|B)=P(A ∩ B)/P(B), om P(B)>0. Det efter strecket är nämnaren!
# P(A ∩ B)=P(A|B)*P(B)=P(B|A)*P(A).
# Oberoende: P(A ∩ B)=P(A)*P(B). Betingning ändrar inte sannolikheten.
# Disjunkta: P(A ∩ B)=0. Positiva disjunkta händelser är inte oberoende.
# De Morgan: (A ∪ B)^c=A^c ∩ B^c; (A ∩ B)^c=A^c ∪ B^c.
# Exempel 241105 uppg 1b: P(A)=0.15, P(A ∩ B)=0.05, P(A|B)=0.25.
PA <- 0.15; PAB <- 0.05; PA_given_B <- 0.25
PB <- PAB / PA_given_B
P_union <- PA + PB - PAB
c(PB = PB, union = P_union) # 0.2, 0.3
# Venn 241207 uppg 1a: skriv in tre separata områden, inte hela cirklar.
only_A <- 0.15; both <- 0.10; only_B <- 0.25
PA <- only_A + both; PB <- only_B + both
c(P_B_given_A = both/PA, A_not_B = only_A, not_A_B = only_B,
  neither = 1-only_A-both-only_B, union = only_A+both+only_B,
  exactly_one = only_A+only_B)
# Motivering: Snittet ingår i båda cirklarna och måste därför subtraheras
# en gång vid addition. Betingningen begränsar utfallsrummet till A.
# Tre oberoende händelser: inte A men B och C (231202:7).
(1-0.3)*0.3*0.3 # 0.063
# Minst en av n oberoende försök med sannolikhet p:
n <- 5; p <- 1/6
1-(1-p)^n
# Alla n lyckas:
p^n
# Exakt en av två, oberoende med olika sannolikheter:
a <- 0.3; b <- 0.4
a*(1-b)+(1-a)*b

# 03. BAYES SATS OCH TRÄDDIAGRAM ----
# KÄNN IGEN: två eller flera grupper, olika sannolikheter inom grupperna,
# sedan fråga om vilken grupp en observerad person/produkt kommer ifrån.
# B1/B2 = bakomliggande grupper. A1/A2 = observerade utfall.
# P(A1)=sum(P(Bi)*P(A1|Bi)) (lagen om total sannolikhet).
# P(B1|A1)=P(B1)*P(A1|B1)/P(A1).
# Träd 2 grupper i tentorna: 1=P(B1), 2=P(B2), 3=P(A1|B1),
# 4=P(A2|B1), 5=P(A1|B2), 6=P(A2|B2).
# 7=P(B1 ∩ A1), 8=P(B1 ∩ A2), 9=P(B2 ∩ A1), 10=P(B2 ∩ A2).
# Varje förgrening summerar till 1; slutgrenarnas sannolikheter summerar till 1.
# Exempel 241207 uppg 2: SAS 15 av 25, BRA 10 av 25, försening 20%/30%.
prior <- c(SAS=15/25, BRA=10/25)
likelihood <- c(SAS=0.20, BRA=0.30)
positiv <- prior*likelihood
negativ <- prior*(1-likelihood)
cbind(prior, likelihood, positiv, negativ)
c(total = sum(positiv), SAS_givet_forsening = positiv[1]/sum(positiv))
# Resultat 0.24 och 0.50.
# Exempel 250426 uppg 2: 15% gröna taxibilar, vittnet har rätt i 80%.
prior <- c(gron=0.15, bla=0.85)
likelihood <- c(gron=0.8, bla=0.2) # P(vittnet säger grön | verklig färg)
joint <- prior*likelihood
sum(joint) # 0.29
joint[1]/sum(joint) # 0.4138
# Exempeltenta uppg 2: sensitivitet=P(positivt|drog), specificitet=P(negativt|ej drog).
# Falskt positivt = 1-specificitet. Positivt prediktivt värde = P(drog|positivt).
prior <- c(drog=0.007, ej_drog=0.993)
likelihood <- c(0.96, 1-0.93)
joint <- prior*likelihood
sum(joint) # 0.07623
joint[1]/sum(joint) # 0.088154
# Tre grupper, samma kod (220322:9b).
prior <- c(0.5, 0.3, 0.2); likelihood <- c(0.25, 0.15, 0.10)
joint <- prior*likelihood
sum(joint); joint[1]/sum(joint)
# Motivering: Händelserna B1 och B2 är disjunkta och täcker alla möjligheter.
# Multiplicera längs varje väg för snittet. Addera de vägar som leder till
# det observerade utfallet. Dividera önskad väg med summan av sådana vägar.
# Vanlig fälla: P(A|B) och P(B|A) är normalt inte samma sak.

# 04. KOMBINATORIK, URVAL UTAN ÅTERLÄGGNING ----
# n! = n*(n-1)*...*1, 0!=1.
# Utan återläggning, ordning viktig: nPr = n!/(n-r)!
# Utan återläggning, ordning oviktig: nCr = choose(n,r)=n!/[r!*(n-r)!].
# Med återläggning, ordning viktig: n^r.
# Med återläggning, ordning oviktig: choose(n+r-1,r) (komplement).
# 241105 1c: 3 personer väljs och rangordnas från 30.
n <- 30; r <- 3
prod(seq.int(n-r+1,n)) # 24360
choose(n,r)*factorial(r)
# 241207 1b: 5 företag ur 14, ordning oviktig.
choose(14,5) # 2002
# 2 konkursföretag, välj 5 och få inga konkursföretag.
choose(2,0)*choose(12,5)/choose(14,5) # 0.3956
prod((12:8)/(14:10)) # samma via successiva betingade sannolikheter
# Hypergeometrisk fördelning (komplement till kombinatorik):
# N objekt, K av önskad typ, r dras utan återläggning.
# P(X=k)=choose(K,k)*choose(N-K,r-k)/choose(N,r).
N <- 14; K <- 2; r <- 5; k <- 0
dhyper(k, m=K, n=N-K, k=r)
phyper(1, m=K, n=N-K, k=r) # högst ett
phyper(0, m=K, n=N-K, k=r, lower.tail=FALSE) # minst ett
# 230422:7b: 9 söta och 6 sura, dra 2, få samma typ.
(choose(9,2)+choose(6,2))/choose(15,2)
# 220423:6: fyra oberoende kast, fyra olika sidor med p=0.4,0.4,0.1,0.1.
# Alla ordningar är disjunkta och lika sannolika: 4! gånger en viss ordning.
factorial(4)*prod(c(0.4,0.4,0.1,0.1)) # 0.0384
# Motivering: ordningen saknar betydelse eftersom samma grupp är samma
# utfall oavsett dragordning. Varje objekt får väljas högst en gång.

# 05. DISKRET SANNOLIKHETSTABELL: E, VAR, SD ----
# E(X)=sum(x_i*p_i) är långsiktigt genomsnitt.
# E(X^2)=sum(x_i^2*p_i), Var(X)=E(X^2)-E(X)^2.
# Alternativ: Var(X)=sum((x_i-E(X))^2*p_i). sigma=sqrt(Var(X)).
# Varianser har kvadrerade enheter; standardavvikelse samma enhet som X.
# 250426 uppg 1a.
x <- 0:7
px <- c(0.04,0.12,0.18,0.27,0.14,0.12,0.09,0.04)
sum(px) # ska vara 1
sum(px[x>=2]) # P(X>=2)=0.84
sum(px[x>2 & x<5]) # P(A ∩ B)=0.41
sum(px[x==0])/sum(px[x<=2]) # P(X=0 | X<=2)=0.1176
EX <- sum(x*px); EX2 <- sum(x^2*px)
VX <- EX2-EX^2; SDX <- sqrt(VX)
c(E=EX,E_X2=EX2,Var=VX,SD=SDX)
sum((x-EX)^2*px) # samma varians
# E(X^2) och E(X)^2 är två olika saker! Använd INTE sd(x) på en
# sannolikhetstabell: det skulle behandla alla möjliga värden som lika viktiga.
# Y=a+bX: E(Y)=a+bE(X), Var(Y)=b^2 Var(X), SD(Y)=abs(b)*SD(X).
a <- 10; b <- 2
c(EY=a+b*EX, VY=b^2*VX, SDY=abs(b)*SDX)

# 06. BINOMIALFÖRDELNING ----
# X~Bi(n,p): X räknar antal gånger en viss händelse inträffar av n försök.
# Förutsättningar: fast n, två utfall per försök (händelse/inte händelse),
# samma sannolikhet p och oberoende försök.
# Vid OSU utan återläggning från stor population används kursens tumregel
# n/N < 0.05 för ungefärligt oberoende. Annars överväg hypergeometrisk.
# P(X=k)=choose(n,k)*p^k*(1-p)^(n-k).
# E(X)=n*p; Var(X)=n*p*(1-p); sigma=sqrt(n*p*(1-p)).
# Exempel: X = antal godkända bland 10 skrivningar, p=0.75.
n <- 10; p <- 0.75; k <- 6; a <- 3; b <- 7
choose(n,k)*p^k*(1-p)^(n-k)
dbinom(k,size=n,prob=p)                         # exakt k
pbinom(k,size=n,prob=p)                         # högst k
pbinom(k-1,size=n,prob=p)                       # färre än k
pbinom(k,size=n,prob=p,lower.tail=FALSE)        # fler än k
pbinom(k-1,size=n,prob=p,lower.tail=FALSE)      # minst k
pbinom(b,size=n,prob=p)-pbinom(a-1,size=n,prob=p) # a<=X<=b
sum(dbinom(a:b,size=n,prob=p))                  # samma intervall
1-dbinom(0,size=n,prob=p)                       # minst en
pbinom(0,size=n,prob=p,lower.tail=FALSE)        # minst en, numeriskt stabilt
dbinom(n,size=n,prob=p)                         # alla
c(E=n*p,Var=n*p*(1-p),SD=sqrt(n*p*(1-p)))
# MINST 6: använd 5 i pbinom! lower.tail=FALSE utesluter det angivna talet.
# 241207: minst 50 VG av 200, p=0.2.
pbinom(49,200,0.2,lower.tail=FALSE) # 0.0494
# Exakt k om n=12, p=0.5 och fråga P(X>E(X)) (250426 1b).
n <- 12; p <- 0.5; mu <- n*p
pbinom(mu,n,p,lower.tail=FALSE) # 0.3872
# P(X > mu+sigma), även om gränsen inte är heltal (230322:8).
n <- 7; p <- 0.4; mu <- n*p; sigma <- sqrt(n*p*(1-p))
pbinom(floor(mu+sigma),n,p,lower.tail=FALSE)
# Om gränsen inte är heltal: X>=a betyder X>=ceiling(a).
# X>a betyder X>=floor(a)+1. X<a betyder X<=ceiling(a)-1.
# Exempel: 20 anmälda, 30% uteblir, lokal rymmer 17.
# X = antal som kommer. p=1-0.30. Lokalen räcker inte när X>17.
pbinom(17,20,0.7,lower.tail=FALSE)
# Motivering: Låt X vara antalet [händelser] bland n [objekt]. Varje objekt
# uppfyller antingen villkoret eller inte. Sannolikheten är p för varje
# objekt och vi antar oberoende. Därmed X~Bi(n,p). Vi söker P(X>=k).

# 07. NORMALFÖRDELNING, STANDARDISERING OCH KVANTILER ----
# X~N(mu,sigma): mu är väntevärde och sigma är standardavvikelse (kursnotation).
# Normalfördelningen är symmetrisk; medelvärde = median.
# Z=(X-mu)/sigma ~ N(0,1). Omvänt X=mu+z*sigma.
# E(X)=mu, Var(X)=sigma^2. R:s sd= standardavvikelse, inte varians.
# 250426 uppg 3a: bakteriehalt X~N(46,8).
mu <- 46; sigma <- 8; a <- 40; b <- 60
pnorm(b,mean=mu,sd=sigma)                        # P(X<=b)
pnorm(b,mean=mu,sd=sigma,lower.tail=FALSE)       # P(X>b)=0.0401
pnorm(b,mu,sigma)-pnorm(a,mu,sigma)              # P(a<X<b)
1-(pnorm(b,mu,sigma)-pnorm(a,mu,sigma))          # utanför intervallet
z <- (b-mu)/sigma
pnorm(z,lower.tail=FALSE)                       # standardiserat, samma 0.0401
# SÖKER EN GRÄNS, inte sannolikhet -> qnorm.
qnorm(0.90,mu,sigma)                            # 90:e percentilen (90% nedanför)
qnorm(0.10,mu,sigma,lower.tail=FALSE)            # översta 10%, samma gräns
qnorm(0.25,mu,sigma)                            # första kvartilen
qnorm(0.50,mu,sigma)                            # medianen
qnorm(0.75,mu,sigma)                            # tredje kvartilen
# 220423:7b: 80% av tabletterna ska väga MER än sökt gräns.
qnorm(0.80,0.65,0.02,lower.tail=FALSE)           # 0.633 ungefär
# SYMMETRISKT intervall för en enskild normalvariabel, inte KI för mu.
# 221203:7b: 90% av årsintäkterna inom intervall runt 140, sigma=20.
coverage <- 0.90; mu <- 140; sigma <- 20
alpha <- 1-coverage
qnorm(c(alpha/2,1-alpha/2),mu,sigma)
mu+c(-1,1)*qnorm(1-alpha/2)*sigma
# NYTT MEDELVÄRDE: givet gräns x, sd och önskad sannolikhet.
# Om P(X>x)=p: z=qnorm(p,lower.tail=FALSE), x=mu+z*sigma.
# Lös ut mu=x-z*sigma. 250426 3b: högst 1% otjänligt, gräns 60.
grans <- 60; sigma <- 8; p_over <- 0.01
z <- qnorm(p_over,lower.tail=FALSE)
mu_new <- grans-z*sigma
mu_new # 41.389...
pnorm(grans,mu_new,sigma,lower.tail=FALSE) # kontroll = 0.01
# Om P(X<x)=p istället: z=qnorm(p).
# Ny sd (komplement): sigma=(x-mu)/z, måste vara positiv, z får inte vara 0.
grans <- 60; mu <- 46; z <- qnorm(0.01,lower.tail=FALSE)
sigma_new <- (grans-mu)/z
sigma_new
# Motivering: gränsen ska ligga z standardavvikelser över/under mu.
# Med bibehållen sd löser vi därför ekvationen x=mu+z*sigma.
# 68-95-99.7-regeln gäller ungefär för normalfördelning vid 1,2,3 sigma.

# 08. KOMBINERA NORMAL OCH BINOMIAL / TABELL OCH BINOMIAL ----
# KÄNN IGEN: först en sannolikhet för en individ, sedan antal individer
# som uppfyller samma villkor. Definiera TVÅ slumpvariabler X och Y.
# 230422:8: X = livslängden för ett batteri, N(19,1.2).
# Y = antal av fyra batterier som håller över 18 timmar.
p <- pnorm(18,19,1.2,lower.tail=FALSE)
p # 0.7977 ungefär
n <- 4
dbinom(4,n,p) # alla fyra = apparaten fungerar mer än 18 h
p^4 # samma
# Om det räcker att minst ett fungerar: pbinom(0,n,p,lower.tail=FALSE).
# 241105 uppg 2c: 20 klipp; minst 3 över 90:e percentilen.
# Percentilen ger p=0.10 direkt; ingen ny normalberäkning behövs.
pbinom(2,20,0.10,lower.tail=FALSE) # 0.3231
# 250426 3c: använd den NYA sannolikheten 0.01 från 3b, inte 0.0401.
pbinom(1,30,0.01,lower.tail=FALSE) # minst två otjänliga dagar, 0.036
# Exempeltenta 3a: först sannolikhet godkänt från diskret tabell.
x <- 0:3; px <- c(0.08,0.17,0.57,0.18)
p <- sum(px[x>=2]); p # 0.75
pbinom(5,10,p,lower.tail=FALSE) # fler än hälften av 10, 0.9219
# Motivering: X beskriver [egenskapen hos en individ] med given fördelning.
# Först finner vi p=P(X>gräns). Låt Y räkna antalet [individer] som
# uppfyller villkoret. Varje försök har samma p, två utfall och antas
# oberoende. Därmed Y~Bi(n,p). Det är Y, inte X, som räknar antalet.

# 09. SUMMA, MEDELVÄRDE, DIFFERENS, CENTRALA GRÄNSVÄRDESSATSEN ----
# SUMMA S=X1+...+Xn: E(S)=n*mu, Var(S)=n*sigma^2, SD(S)=sqrt(n)*sigma.
# MEDELVÄRDE M=S/n: E(M)=mu, Var(M)=sigma^2/n, SD(M)=sigma/sqrt(n).
# Gäller för oberoende och likafördelade X med ändlig varians.
# Om X är normalfördelade är summa/medelvärde exakt normalfördelade.
# Om X inte är normalfördelade men n är stort är summa/medelvärde
# approximativt normalfördelade via centrala gränsvärdessatsen (CGS).
# Kursens vanliga tumregel n>30; vid kraftig skevhet kan större n behövas.
# 241105 2d: sammanlagd nedladdningstid för 10 klipp, N(7,2) per klipp.
n <- 10; mu <- 7; sigma <- 2
mu_S <- n*mu; sd_S <- sqrt(n)*sigma
pnorm(60,mu_S,sd_S) # högst 60 sekunder, 0.0569
# Om frågan gäller genomsnitt över 6 sekunder istället:
pnorm(6,mu,sigma/sqrt(n),lower.tail=FALSE)
# Exempeltenta 3b: medelpoäng >2 för 120 studenter, diskret tabell.
x <- 0:3; px <- c(0.08,0.17,0.57,0.18)
mu <- sum(x*px); sigma <- sqrt(sum(x^2*px)-mu^2); n <- 120
pnorm(2,mu,sigma/sqrt(n),lower.tail=FALSE) # ca 0.021
pnorm(240,n*mu,sqrt(n)*sigma,lower.tail=FALSE) # samma
# 220423:7d: fyller en ask tills vikten överstiger 65 g, minst 100 tabletter.
# För att den 100:e ska läggas i måste summan av de FÖRSTA 99 vara <=65.
pnorm(65,99*0.65,sqrt(99)*0.02) # ca 0.9994
# DIFFERENS: D=B-A. E(D)=mu_B-mu_A. Var(D)=sigma_B^2+sigma_A^2
# om oberoende. Varianser adderas trots att medelvärden subtraheras!
# 220322:10c: maskin B producerar fler enheter än A.
mu_A <- 5200; sd_A <- 800; mu_B <- 4400; sd_B <- 600
mu_D <- mu_B-mu_A; sd_D <- sqrt(sd_A^2+sd_B^2)
pnorm(0,mu_D,sd_D,lower.tail=FALSE)
# Generellt vid beroende: Var(A+B)=Var(A)+Var(B)+2Cov(A,B),
# Var(A-B)=Var(A)+Var(B)-2Cov(A,B). Använd inte oberoendeformeln utan stöd.
# Motivering summa: Låt Xi vara [tid/vikt/poäng] för individ i. Vi antar
# att de är oberoende och likafördelade. S=sum(Xi). Eftersom Xi är
# normalfördelade är även S normalfördelad [ELLER: eftersom n är stort
# ger CGS en approximativ normalfördelning]. Beräkna E(S) och SD(S).
# NORMALAPPROXIMATION AV BINOMIAL (om särskilt efterfrågat, komplement):
# Kursvillkor n*p*(1-p)>5; annars kan approx bli dålig. Exakt pbinom är bättre.
# Använd kontinuitetskorrektion om uppgiften vill det (inte om den säger nej).
# P(X>=k) approx P(N>k-0.5); P(X<=k) approx P(N<=k+0.5).
n <- 200; p <- 0.2; k <- 50
pnorm(k-0.5,n*p,sqrt(n*p*(1-p)),lower.tail=FALSE)
pbinom(k-1,n,p,lower.tail=FALSE) # exakt jämförelse

# 10. CHI-TVÅ- OCH T-FÖRDELNING SOM SLUMPVARIABLER ----
# X~chi^2(df): E(X)=df; Var(X)=2*df; SD=sqrt(2*df). X>=0.
# Chi-två är högerskev, inte symmetrisk.
df <- 12
pchisq(df,df=df,lower.tail=FALSE) # P(X>E(X)), 250426 1b = 0.4457
pchisq(10,df=df) # P(X<=10)
qchisq(0.05,df=df,lower.tail=FALSE) # gräns med 5% i höger svans
# T-fördelning: symmetrisk kring 0, tjockare svansar än N(0,1).
pt(-2,df=10); pt(2,df=10,lower.tail=FALSE)
qt(0.975,df=10) # kritiskt värde vid tvåsidig alpha=0.05
# dnorm/dt/dchisq är täthet, inte P(X=x) för kontinuerlig variabel.

# 11. DATA, FREKVENSTABELLER OCH BESKRIVANDE STATISTIK ----
# Rådata: varje observation skrivs en gång. Frekvenstabell: rep(varde, antal).
data <- c(72,74,83,85,85,96,97,99,103,104,105,106,110,111,112,
          118,119,119,120,126,127,128,137,148,152,154,158,160,171,193)
# xbar=sum(xi)/n; s^2=sum((xi-xbar)^2)/(n-1); s=sqrt(s^2).
n <- length(data); xbar <- mean(data); s <- sd(data)
c(n=n,xbar=xbar,s=s,variance=var(data),median=median(data),SE=s/sqrt(n))
# 241105 3a: xbar=119.07, s=29.57 ungefär.
# Motivering: De utvalda användarna har i genomsnitt 119.07 vänner.
# Standardavvikelsen 29.57 vänner beskriver spridningen kring medelvärdet,
# dvs en typisk avvikelse på ungefär 30 vänner (inte absolut medelavvikelse).
# 250426: återställ rådata från frekvenstabell.
values <- c(1:11,14,17,22)
freq <- c(14,17,18,16,9,9,1,2,6,3,1,1,2,1)
data <- rep(values,times=freq)
length(data); mean(data); sd(data) # n=100, xbar=4.53, s=3.68
sum(data>=3) # 69 patienter med minst 3 dagar
mean(data>=3) # 0.69, stickprovsandel
# Utan att expandera frekvenstabellen:
n <- sum(freq); xbar <- sum(values*freq)/n
s <- sqrt(sum(freq*(values-xbar)^2)/(n-1))
c(xbar=xbar,s=s)
# Frekvenser/relativa frekvenser, kontroll av skevhet:
table(data); prop.table(table(data)); summary(data)
# median(data); boxplot(data); hist(data); qqnorm(data); qqline(data)
# Diagram är valfria och körs genom att ta bort # i början av raden.
# Rådata i två kolumner: data.frame(x=...,y=...), tabell via table(x,y).
# Sök efter en kategori: sum(data==3), sum(data<3), sum(data>=3).
# Saknade observationer: hantera uttryckligen om det finns NA; ta inte bort
# olika värden separat i ett parat stickprov, eftersom paren då kan förstöras.

# 12. KONFIDENSINTERVALL FÖR MEDELVÄRDE MU ----
# KÄNN IGEN: "skatta genomsnittet i populationen", "95% KI för mu".
# Okänd sigma: KI=xbar +/- t_(n-1,alpha/2)*s/sqrt(n).
# t-krit är positivt högersvansvärde; df=n-1. Medelfel SE=s/sqrt(n).
# Förutsättningar: slumpmässigt urval, oberoende, stor population/liten
# urvalsandel; normalfördelad variabel vid litet n, annars CGS om n stort.
# Vid n nära 30: kontrollera att data inte är kraftigt skeva/har extrema värden.
# Exempel 241105 3b, Facebookvänner.
data <- c(72,74,83,85,85,96,97,99,103,104,105,106,110,111,112,
          118,119,119,120,126,127,128,137,148,152,154,158,160,171,193)
CL <- 0.95
res <- t.test(data,alternative="two.sided",conf.level=CL)
res$conf.int # cirka 108.0 till 130.1
# Om bara n, xbar, s anges (behöver inga rådata):
n <- length(data); xbar <- mean(data); s <- sd(data)
alpha <- 1-CL; df <- n-1; SE <- s/sqrt(n)
tkrit <- qt(alpha/2,df=df,lower.tail=FALSE)
KI <- xbar+c(-1,1)*tkrit*SE
c(xbar=xbar,s=s,SE=SE,df=df,tkrit=tkrit,nedre=KI[1],ovre=KI[2])
# 241207 uppg 4: n=80, xbar=7.97, s=6.29 (avrundade värden).
n <- 80; xbar <- 7.97; s <- 6.29; CL <- 0.95
xbar+c(-1,1)*qt((1+CL)/2,n-1)*s/sqrt(n)
# KOMPLEMENT: Känd populations-sigma -> z-intervall, inte t.
mu_hat <- 46; sigma <- 8; n <- 100; CL <- 0.95
mu_hat+c(-1,1)*qnorm((1+CL)/2)*sigma/sqrt(n)
# Motivering: Låt mu vara medelvärdet för [variabel] bland [population].
# Urvalet är slumpmässigt och urvalsandelen liten. Eftersom n>30 kan
# stickprovsmedelvärdet approximativt betraktas som normalfördelat enligt
# CGS. Sigma är okänd, så vi skattar den med s och använder t-fördelning
# med n-1 frihetsgrader. [Vid litet n: motivera normalitet i populationen.]
# Tolkning: Med 95% konfidens ligger populationsmedelvärdet mellan L och U.
# Det betyder INTE att 95% av observationerna finns i intervallet.

# 13. KONFIDENSINTERVALL FÖR ANDEL P ----
# KÄNN IGEN: "andel av alla...", "procent av populationen".
# phat=x/n; x är ANTAL som uppfyller villkoret, inte andelen.
# Exakt binomialt KI (Clopper-Pearson) via binom.test.
# Normalapproximerat Wald-KI: phat +/- z_(alpha/2)*sqrt(phat*(1-phat)/n).
# Kursens villkor för normalapproximation: n*phat*(1-phat)>5.
# Exakt binomialt KI behöver inte detta villkor. Båda kräver binomialmodell
# (slumpmässighet, samma p, oberoende/approximativt oberoende).
# 250426 uppg 4a: 69 av 100 patienter stannar minst tre dagar, 90% KI.
x <- 69; n <- 100; CL <- 0.90
phat <- x/n; alpha <- 1-CL
n*phat*(1-phat) # 21.39 > 5
# Facits R-metod: prop.test (score/Wilson-intervall för en andel).
res <- prop.test(x,n,alternative="two.sided",conf.level=CL,correct=FALSE)
res$conf.int # cirka 0.61 till 0.76
# Välj formeln om uppgiften uttryckligen efterfrågar normalapproximerat KI:
z <- qnorm(1-alpha/2); SE <- sqrt(phat*(1-phat)/n)
phat+c(-1,1)*z*SE # Wald; behöver inte vara exakt samma som prop.test
# Exempeltenta uppg 4a: 58 av 84 bilar har minst två fel, exakt KI.
binom.test(58,84,alternative="two.sided",conf.level=0.95)$conf.int
# cirka [0.580,0.787].
# OBS: prop.test, Wald och binom.test är olika metoder för en andel.
# Blanda inte metoderna och lova inte identiska gränser.
# Motivering: Låt p vara andelen [population] med [egenskap]. Urvalet är
# slumpmässigt och populationen är stor så att urvalsandelen är liten.
# Vi räknar x av n som har egenskapen. För normalapproximation kontrolleras
# även n*phat*(1-phat)>5. För exakt KI används binomialfördelningen direkt.
# Tolkning: Med 90% konfidens är andelen patienter i populationen som
# stannar minst tre dagar mellan cirka 61% och 76% (scoremetoden).

# 14. STICKPROVSSTORLEK / INTERVALLETS BREDD ----
# Bredd = övre - nedre gräns. Felmarginal E = HALVA bredden.
# "Högst 10 procentenheter brett" betyder E=0.05, inte 0.10.
# "Högst +/- 5 procentenheter" betyder också E=0.05.
# z=qnorm(1-alpha/2), n avrundas ALLTID uppåt med ceiling().
# Medelvärde: n=(z*sigma/E)^2; uppskatta sigma med tidigare s om okänd.
# 241105 3c: 95% KI max 10 vänner brett, s=29.57.
CL <- 0.95; width <- 10; sigma_est <- 29.57
z <- qnorm((1+CL)/2); E <- width/2
n_required <- (z*sigma_est/E)^2
c(beraknat=n_required,minsta_n=ceiling(n_required)) # 135
# Andel: n=z^2*p*(1-p)/E^2. Tidigare phat används om tillgänglig.
# 250426 4c: 90% KI max 10 procentenheter brett, phat=0.69.
CL <- 0.90; width <- 0.10; p_est <- 0.69
z <- qnorm((1+CL)/2); E <- width/2
n_required <- z^2*p_est*(1-p_est)/E^2
c(beraknat=n_required,minsta_n=ceiling(n_required)) # 232
# Om tidigare p saknas används konservativt p=0.5 (störst varians).
ceiling(z^2*0.5*(1-0.5)/E^2)
# Planeringsformlerna använder normalapproximation, precis som facit.
# Högre konfidensgrad -> bredare KI; större n -> smalare KI;
# större s/variation -> bredare KI. Halverad felmarginal -> ca 4 gånger n.
# Motivering: Med uppskattningen från tidigare stickprov och önskad
# konfidensgrad löser vi ut n ur formeln för felmarginalen. Vi avrundar
# uppåt eftersom ett mindre stickprov inte uppfyller breddkravet.

# 15. KONFIDENSINTERVALL FÖR SKILLNAD MELLAN TVÅ ANDELAR ----
# KÄNN IGEN: två OBEROENDE grupper, t.ex. kvinnor och män, jämför andelar.
# Parametrar p1,p2, sökt p1-p2. Bestäm ordningen före beräkningen!
# KI=(phat1-phat2) +/- z*sqrt(phat1*(1-phat1)/n1+phat2*(1-phat2)/n2).
# Förutsättningar: slumpmässiga oberoende stickprov, liten urvalsandel,
# n1*phat1*(1-phat1)>5 och n2*phat2*(1-phat2)>5 enligt kursen.
# 220322:7, andel positiva till befordringssystem bland kvinnor - män.
x1 <- 15; n1 <- 42; x2 <- 68; n2 <- 107; CL <- 0.95
p1 <- x1/n1; p2 <- x2/n2
c(n1*p1*(1-p1),n2*p2*(1-p2))
SE <- sqrt(p1*(1-p1)/n1+p2*(1-p2)/n2)
KI <- p1-p2+c(-1,1)*qnorm((1+CL)/2)*SE
KI; 100*KI # ca -45 till -11 procentenheter
prop.test(c(x1,x2),c(n1,n2),alternative="two.sided",
          conf.level=CL,correct=FALSE)$conf.int
# Tolkning: Med 95% konfidens är andelen positiva kvinnor ca 11–45
# procentenheter LÄGRE än andelen positiva män. Skriv inte "45% lägre".
# Om KI ligger helt över noll är p1>p2 statistiskt säkerställt (tvåsidigt
# test med motsvarande metod/nivå). Helt under 0: p1<p2. Om 0 ingår kan
# vi inte säkerställa en skillnad med motsvarande tvåsidiga metod.
# 221101:4, Facebook: 47/292 kvinnor, 21/233 män.
prop.test(c(47,21),c(292,233),correct=FALSE)$conf.int # ca 0.015 till 0.127
# KOMPLEMENT: två andelar, hypotesprövning H0:p1=p2.
# Poolad andel=(x1+x2)/(n1+n2); används i z-testet, inte KI-formeln.
p_pool <- (x1+x2)/(n1+n2)
zobs <- (p1-p2)/sqrt(p_pool*(1-p_pool)*(1/n1+1/n2))
2*pnorm(-abs(zobs))
prop.test(c(x1,x2),c(n1,n2),alternative="two.sided",correct=FALSE)

# 16. PARVISA OBSERVATIONER: FÖRE OCH EFTER ----
# KÄNN IGEN: samma person mäts två gånger eller matchade par.
# Definiera d_i=efter_i-före_i. mu_d=populationsmedelvärdet av differensen.
# KI: dbar +/- t_(n-1,alpha/2)*s_d/sqrt(n).
# Test: t=(dbar-d0)/(s_d/sqrt(n)), df=n-1, vanligen d0=0.
# Viktigt: n är ANTAL PAR. Paren ska vara oberoende av varandra.
# Vid litet n ska DIFFERENSERNA vara ungefär normalfördelade, inte
# nödvändigtvis före- eller eftervärdena var för sig. Annars CGS för dbar.
# 241105 uppg 5: diet, kolesterol, frågan är om dieten SÄNKER nivån.
fore <- c(255,230,290,242,300,250,215,230,225,219,236)
efter <- c(197,225,215,215,240,235,190,240,200,203,223)
d <- efter-fore; n <- length(d); df <- n-1
d; mean(d); sd(d)
# H0:mu_d=0, H1:mu_d<0 (negativ differens innebär sänkning).
res <- t.test(efter,fore,paired=TRUE,mu=0,alternative="less")
res # t=-3.6094, p ca 0.0024
# Exakt samma test på differenserna:
t.test(d,mu=0,alternative="less")
alpha <- 0.05; tobs <- mean(d)/(sd(d)/sqrt(n)); tkrit <- qt(alpha,df)
c(tobs=tobs,tkrit=tkrit,p_value=pt(tobs,df))
# Förkasta H0 då -3.6094 < -1.812. På 5% nivå är en genomsnittlig
# sänkning av kolesterolvärdet statistiskt säkerställd (givet antaganden).
# Byter du riktning till före-efter måste H1 bli greater istället!
# 210324:12, läsprogram, 90% KI för genomsnittlig förbättring.
fore <- c(40,38,36,33,34); efter <- c(47,44,37,38,40)
d <- efter-fore; CL <- 0.90
mean(d)+c(-1,1)*qt((1+CL)/2,length(d)-1)*sd(d)/sqrt(length(d))
t.test(efter,fore,paired=TRUE,conf.level=CL)$conf.int
# Motivering: Varje föreobservation hör till en specifik efterobservation.
# Därför analyserar vi differenserna, inte två oberoende grupper. Eftersom
# stickprovet är litet förutsätter vi att differenserna i populationen
# är approximativt normalfördelade och att paren är oberoende/slumpmässiga.
# Kontroll: qqnorm(d); qqline(d); boxplot(d) (ta bort # för diagram).

# 17. TVÅ OBEROENDE MEDELVÄRDEN (KOMPLEMENT) ----
# Inte samma som före/efter. Två olika grupper utan matchning.
# Welch: SE=sqrt(s1^2/n1+s2^2/n2), t=(xbar1-xbar2-d0)/SE.
# Welch-Satterthwaite df = SE^4 / [(s1^2/n1)^2/(n1-1)+(s2^2/n2)^2/(n2-1)].
# Kräver oberoende grupper och observationer; normalitet i små stickprov
# eller tillräckligt stora stickprov. Kräver inte lika populationsvarianser.
# Påhittade övningsdata för metodens syntax, inte från en gammal tenta.
grupp1 <- c(12,13,14,15,16,17); grupp2 <- c(10,11,12,12,14,14)
t.test(grupp1,grupp2,paired=FALSE,var.equal=FALSE,alternative="two.sided")
n1 <- length(grupp1); n2 <- length(grupp2)
v1 <- var(grupp1)/n1; v2 <- var(grupp2)/n2
SE <- sqrt(v1+v2); df <- (v1+v2)^2/(v1^2/(n1-1)+v2^2/(n2-1))
diff <- mean(grupp1)-mean(grupp2); d0 <- 0
tobs <- (diff-d0)/SE
c(tobs=tobs,df=df,p_value=2*pt(-abs(tobs),df))
diff+c(-1,1)*qt(0.975,df)*SE
# Om lika populationsvarianser uttryckligen antas: pooled t-test,
# sp^2=((n1-1)*s1^2+(n2-1)*s2^2)/(n1+n2-2), df=n1+n2-2.
t.test(grupp1,grupp2,var.equal=TRUE)

# 18. HYPOTESPRÖVNING: KOMPLETT SVARSMALL OCH METODVAL ----
# H0: parameter = referensvärde. H1: det som ska undersökas/påvisas.
# "lägre, minskat, understiger" -> less (<).
# "högre, ökat, överstiger" -> greater (>).
# "skiljer sig, förändrats, avviker" utan riktning -> two.sided (!=).
# Välj H1 från FRÅGESTÄLLNINGEN, inte från vilket resultat stickprovet gav.
# Ett fullständigt test enligt kursens facit:
# i   Definiera parametern med population och enhet/egenskap.
# ii  Formulera H0 och H1.
# iii Ange alpha, testfunktion och förutsättningar, motivera dem i kontext.
# iv  Beslutsregel (p-värdesmetoden ELLER klassisk metod enligt uppgiften).
# v   Beräkna observerad testfunktion och visa R-kod/beräkningar.
# vi  Jämför p-värdet med alpha eller testfunktion med kritiskt värde.
# vii Förkasta eller förkasta inte H0, och tolka i problemets sammanhang.
# viii Visa hur p-värdet har räknats ut om frågan begär det.
# P-VÄRDESMETOD: Förkasta H0 om p-värdet < alpha (facits formulering).
# Vanlig konvention är <= vid exakt likhet; följ kursens angivna regel.
# KLASSISK METOD: förkasta när observerad testfunktion ligger i kritiskt
# område. Jämför INTE t_obs med alpha, och INTE p-värde med t_krit.
# Om p-värde>=alpha: förkasta inte H0. Det bevisar INTE att H0 är sann.
# Facit använder ibland ordet "acceptera"; säkrare att skriva "förkastas inte".
# H1 och p-värde måste alltid ha samma riktning.
# 5% = alpha=0.05, 1% = 0.01, 10% = 0.10.
# Kritiska z-värden: ensidig 5%=1.645; tvåsidig 5%=+/-1.96.
# Tvåsidigt 90% KI: z=1.645; 95% KI: z=1.96; 99% KI: z=2.576.
qnorm(c(0.95,0.975,0.995))
# R:s testutskrift: statistic = testfunktion, parameter = df,
# p.value = p-värde, estimate = punktskattning, conf.int = KI.
# t.test har automatiskt ett KI anpassat till alternative, vilket inte
# betyder att det alltid är tvåsidigt. Välj two.sided för tvåsidigt KI.

# 19. HYPOTESTEST FÖR ETT MEDELVÄRDE MU: T-TEST ----
# KÄNN IGEN: jämför genomsnitt i population med ett påstått värde mu0.
# H0:mu=mu0. H1:mu<mu0, mu>mu0 eller mu!=mu0.
# t=(xbar-mu0)/(s/sqrt(n)), under H0 t-fördelning med df=n-1.
# Antaganden: slumpmässigt urval, oberoende, liten urvalsandel;
# vid litet n normalfördelning i bakomliggande population, annars CGS.
# 250426 uppg 5: överstiger genomsnittlig vistelsetid 4 dagar?
data <- rep(c(1:11,14,17,22),times=c(14,17,18,16,9,9,1,2,6,3,1,1,2,1))
mu0 <- 4; alpha <- 0.05
res <- t.test(data,mu=mu0,alternative="greater")
res # t=1.4412, df=99, p=0.07634
# Samma beräkning manuellt, och hur p-värdet beräknas:
n <- length(data); xbar <- mean(data); s <- sd(data); df <- n-1
tobs <- (xbar-mu0)/(s/sqrt(n))
# H1:mu>mu0 (höger):
tkrit <- qt(alpha,df,lower.tail=FALSE)
pval <- pt(tobs,df,lower.tail=FALSE)
c(tobs=tobs,tkrit=tkrit,p_value=pval)
# Klassisk metod: förkasta om tobs>tkrit. Här 1.4412<1.6604, inte förkasta.
# P-värdesmetoden: 0.07634>0.05, inte förkasta.
# Tolkning: Det är på 5% signifikansnivå inte statistiskt säkerställt
# att den genomsnittliga vistelsetiden i patientpopulationen överstiger 4 dagar.
# Om frågan endast ger n, xbar och s: ingen rådata behövs.
# 220322:6 glödlampor, H1:mu<750, n=50, xbar=742, s=40.
n <- 50; xbar <- 742; s <- 40; mu0 <- 750; alpha <- 0.05; df <- n-1
tobs <- (xbar-mu0)/(s/sqrt(n))
# Alla tre varianter (välj en):
# H1:mu<mu0, vänster:
p_less <- pt(tobs,df); crit_less <- qt(alpha,df)
# H1:mu>mu0, höger:
p_greater <- pt(tobs,df,lower.tail=FALSE); crit_greater <- qt(1-alpha,df)
# H1:mu!=mu0, tvåsidigt:
p_two <- 2*pt(-abs(tobs),df); crit_two <- qt(1-alpha/2,df)
c(tobs=tobs,p_less=p_less,crit_less=crit_less,p_greater=p_greater,
  crit_greater=crit_greater,p_two=p_two,crit_two=crit_two)
# Beslutsregler: less: tobs<crit_less; greater: tobs>crit_greater;
# two.sided: abs(tobs)>crit_two (båda svansarna tillsammans alpha).
# För 220322:6 är tobs=-1.414, p=0.0818 -> inte förkasta.
# Tolkning p-värde: OM mu verkligen är 750 är sannolikheten ca 8.2%
# att få en t-statistika lika låg eller lägre i ett slumpmässigt urval
# av 50 glödlampor (givet antagandena). Inte sannolikheten att H0 är sann.
# KOMPLEMENT: om populations-sigma är känd kan z=(xbar-mu0)/(sigma/sqrt(n))
# användas med pnorm/qnorm istället för pt/qt, om normalitet/CGS gäller.

# 20. HYPOTESTEST FÖR EN ANDEL P: BINOMIALTEST ----
# KÄNN IGEN: "överstiger andelen 10%", "har färre än hälften ...".
# H0:p=p0; H1:p<p0, p>p0 eller p!=p0.
# Testfunktion X = antalet i stickprovet som har aktuell egenskap.
# X~Bi(n,p0) om H0 är sann och binomialantaganden är uppfyllda.
# Exakt test: inga krav på stort n/normalapproximation.
# 241105 uppg 4: andelen Facebookanvändare med minst 130 vänner <50%?
data <- c(72,74,83,85,85,96,97,99,103,104,105,106,110,111,112,
          118,119,119,120,126,127,128,137,148,152,154,158,160,171,193)
x <- sum(data>=130); n <- length(data); p0 <- 0.5; alpha <- 0.05
res <- binom.test(x,n,p=p0,alternative="less")
res # x=8, n=30
# P-värdet för ensidigt test är P(X<=x_obs | p=p0).
pbinom(x,n,p0); sum(dbinom(0:x,n,p0))
# 241207 uppg 5a: 14 av 80 flygningar har minst 15 lediga platser.
x <- 14; n <- 80; p0 <- 0.10; alpha <- 0.05
res <- binom.test(x,n,p=p0,alternative="greater")
res
pbinom(x-1,n,p0,lower.tail=FALSE) # P(X>=14 | p0=0.1)
sum(dbinom(x:n,n,p0))
# Exakt tvåsidigt p-värde: binom.test summerar sannolikhetsmassor som är
# högst lika stora som massan för x_obs. Inte alltid 2*min(ensidiga p).
binom.test(x,n,p=p0,alternative="two.sided")$p.value
probs <- dbinom(0:n,n,p0)
sum(probs[probs<=dbinom(x,n,p0)*(1+1e-7)]) # samma princip med tolerans
# Klassisk metod för exakt binomialtest: välj heltalsgräns så att faktisk
# sannolikhet för förkastande under H0 håller sig under alpha.
# H1 greater: kritiskt område X>=c.
ks <- 0:n; upper <- pbinom(ks-1,n,p0,lower.tail=FALSE)
critical <- ks[upper<alpha]
c_upper <- if(length(critical)>0) min(critical) else n+1
c(grans=c_upper,verklig_alpha=pbinom(c_upper-1,n,p0,lower.tail=FALSE))
# H1 less: kritiskt område X<=c.
lower <- pbinom(ks,n,p0)
critical <- ks[lower<alpha]
c_lower <- if(length(critical)>0) max(critical) else -1
c(grans=c_lower,verklig_alpha=pbinom(c_lower,n,p0))
# KOMPLEMENT: normalapproximerat andelstest om uttryckligen efterfrågat.
# z=(phat-p0)/sqrt(p0*(1-p0)/n); kontroll n*p0*(1-p0)>5.
phat <- x/n; zobs <- (phat-p0)/sqrt(p0*(1-p0)/n)
c(z=zobs,p_greater=pnorm(zobs,lower.tail=FALSE))
prop.test(x,n,p=p0,alternative="greater",correct=FALSE)
# Motivering: Låt p vara andelen [population] med [egenskap]. Vi har ett
# slumpmässigt urval ur en stor population (liten urvalsandel). Varje
# observation har eller har inte egenskapen och antas oberoende. Under H0
# gäller samma sannolikhet p0 för varje observation, så X~Bi(n,p0).
# Tolkning (241207): På 5% nivå är det statistiskt säkerställt att andelen
# flygningar med minst 15 lediga platser överstiger 10%.

# 21. TYP 1-FEL, TYP 2-FEL, STYRKA ----
# Typ 1-fel: förkasta sann H0. Alpha är vald övre gräns för denna risk.
# Typ 2-fel: inte förkasta falsk H0. Beta beror på verkligt parametervärde.
# Styrka=1-beta: sannolikheten att förkasta H0 när ett visst H1 är sant.
# 241207 uppg 5b: förkasta H0 om X>=14, n=80. Verkligt p=0.15.
# Inte förkasta betyder X<=13. Använd p=0.15, INTE nollhypotesens p=0.10!
n <- 80; c_upper <- 14; p0 <- 0.10; p_true <- 0.15
alpha_actual <- pbinom(c_upper-1,n,p0,lower.tail=FALSE)
beta <- pbinom(c_upper-1,n,p_true)
power <- 1-beta
c(alpha_actual=alpha_actual,beta=beta,power=power) # beta=0.6907
# H1 less: förkasta om X<=c. Då typ 2-fel = P(X>c | p_true).
n <- 30; c_lower <- 10; p_true <- 0.30
pbinom(c_lower,n,p_true,lower.tail=FALSE)
# Tvåsidig kritisk region X<=L eller X>=U: beta=P(L<X<U | p_true).
L <- 5; U <- 20; n <- 30; p_true <- 0.6
pbinom(U-1,n,p_true)-pbinom(L,n,p_true)
# Motiveringar måste vara kopplade till det aktuella problemet!
# Exempel flygningar: Typ 1 = vi påstår att andelen med minst 15 lediga
# platser överstiger 10%, trots att den i själva verket är 10% (H0 sann).
# Typ 2 = vi kan inte statistiskt säkerställa att andelen överstiger 10%,
# trots att den faktiskt är högre än 10% (t.ex. 15%).
# Exempel diet: Typ 1 = vi påstår att dieten sänker kolesterol i genomsnitt
# trots att medeldifferensen verkligen är 0. Typ 2 = vi lyckas inte påvisa
# sänkning trots att medeldifferensen faktiskt är negativ.
# Vid fast n leder lägre alpha normalt till högre beta. Större n ger
# ofta högre styrka vid samma alpha och verklig effekt. Större effekt ger
# vanligen högre styrka. Ett icke-signifikant resultat kan bero på låg styrka.

# 22. CHI-TVÅ-TEST AV OBEROENDE / SAMBAND ----
# KÄNN IGEN: två kvalitativa variabler, korstabell, "finns samband?".
# H0: variablerna är oberoende (inget samband i populationen).
# H1: variablerna är beroende (samband i populationen).
# O_ij = observerat antal; E_ij = radsumma_i*kolumnsumma_j/totalsumma.
# Chi2=sum((O_ij-E_ij)^2/E_ij), df=(antal rader-1)*(antal kolumner-1).
# Alltid höger svans: stora avvikelser ger stor chi2-statistika.
# Kursens villkor: slumpmässiga oberoende observationer, kategorier som
# utesluter varandra, alla FÖRVÄNTADE cellfrekvenser minst 5.
# Det är E, INTE O, som ska kontrolleras mot 5.
# 250426 uppg 6: inkomstnivå och sårbarhet mot höjd ränta.
O <- matrix(c(4,140,56,
              12,316,72,
              6,130,64),nrow=3,byrow=TRUE)
rownames(O) <- c("Lag","Medel","Hog")
colnames(O) <- c("Nej","Ja_med_andring","Ja_utan_andring")
O; addmargins(O)
res <- chisq.test(O,correct=FALSE)
E <- res$expected
E; min(E); all(E>=5)
# Exempel E för låg inkomst/Nej = 200*22/800=5.5.
rowSums(O)[1]*colSums(O)[1]/sum(O)
# Samma hela tabell manuellt:
E_manual <- outer(rowSums(O),colSums(O))/sum(O)
contribution <- (O-E_manual)^2/E_manual
chiobs <- sum(contribution); df <- (nrow(O)-1)*(ncol(O)-1)
alpha <- 0.05; chikrit <- qchisq(1-alpha,df)
pval <- pchisq(chiobs,df,lower.tail=FALSE)
contribution; res
c(chiobs=chiobs,df=df,chikrit=chikrit,p_value=pval)
# Klassisk metod: förkasta H0 om chiobs>chikrit.
# P-värdesmetod: förkasta om pval<alpha.
# Radernas relativa frekvenser för att beskriva sambandet:
prop.table(O,margin=1)
# Från rådata med två kategoriska kolumner: O=table(variabel1,variabel2).
# Direkt matrix är enklare om uppgiften redan ger en korstabell.
# Exempeltenta 6: utbildning och rökvanor, 6x3-tabell (df=10).
O <- matrix(c(14,18,6,33,25,14,75,62,43,95,57,25,84,39,23,163,56,25),
            nrow=6,byrow=TRUE)
res <- chisq.test(O); res; res$expected
# Chi2 ca 39.2. Kritiskt värde 18.307 vid alpha=0.05 och df=10.
qchisq(0.95,10)
# Motivering: Båda variablerna är kvalitativa och vi undersöker om
# fördelningen av den ena variabeln skiljer sig mellan kategorierna av den
# andra. Vi använder därför chi-två-test av oberoende. Urvalet antas vara
# slumpmässigt. Samtliga förväntade frekvenser är minst 5, så chi-två-
# approximationen kan användas. Under H0 beräknas varje E som radens
# total gånger kolumnens total dividerat med totalt antal observationer.
# Tolkning: På 5% signifikansnivå är ett samband mellan [A] och [B]
# statistiskt säkerställt (om H0 förkastas). Samband är inte kausalitet.
# Om H0 inte förkastas: det finns inte tillräcklig evidens för ett samband.
# Om E<5: kursvillkoret är inte uppfyllt. Skriv det, låtsas inte att det
# är uppfyllt. Komplement: Fisher-test i liten 2x2-tabell om tillåtet.
# fisher.test(O)  # kan vara beräkningstungt i större tabeller.

# 23. CHI-TVÅ GOF / GOODNESS OF FIT / ANPASSNINGSTEST ----
# KÄNN IGEN: EN kvalitativ variabel med flera kategorier; jämför med
# på förhand kända andelar, t.ex. Benfords lag eller tidigare undersökning.
# H0: p_i=p0_i för samtliga kategorier. H1: minst en andel avviker.
# E_i=n*p0_i. Chi2=sum((O_i-E_i)^2/E_i). df=k-1 för givna andelar.
# Om parametrar skattats från samma data kan df behöva justeras (komplement).
# Samma villkor som ovan: slumpmässiga oberoende observationer, alla E>=5.
# 241207 uppg 6: första siffran i redovisningsposter enligt Benfords lag.
O <- c(165,133,101,95,60,58,45,42,45)
p0 <- c(0.301,0.176,0.125,0.097,0.079,0.067,0.058,0.051,0.046)
# Använd givna sannolikheter i uppgiften. Benfords exakta formel log10(1+1/d).
sum(p0); n <- sum(O); k <- length(O); df <- k-1
E <- n*p0; E; min(E); all(E>=5)
res <- chisq.test(O,p=p0); res
chiobs <- sum((O-E)^2/E); alpha <- 0.01
chikrit <- qchisq(1-alpha,df); pval <- pchisq(chiobs,df,lower.tail=FALSE)
c(chiobs=chiobs,df=df,chikrit=chikrit,p_value=pval)
# chi2 ca 28.7 > 20.09; p ca 0.0003546 < 0.01 -> förkasta H0.
# På 1% nivå avviker förstasiﬀrans fördelning från Benfords lag.
# En avvikelse kan motivera närmare granskning, men bevisar inte bedrägeri.
# Lika sannolika kategorier: p0=rep(1/k,k). Exempel (egna siffror):
O <- c(18,21,15,19,12,15); k <- length(O)
chisq.test(O,p=rep(1/k,k))
# 230322:6: bilstorlekar i olyckor mot känd fördelning i delstaten.
O <- c(36,58,74,29); p0 <- c(0.15,0.25,0.40,0.20)
chisq.test(O,p=p0)
# 231202:5: serviceomdömen i en stad mot kända nationella andelar.
O <- c(21,109,62,15); p0 <- c(0.08,0.47,0.34,0.11)
chisq.test(O,p=p0)
# Motivering: Vi undersöker en kvalitativ variabel och jämför observerade
# frekvenser med dem som förväntas under H0. Därför använder vi GOF.
# Förväntad frekvens i kategori i = totalt antal observationer gånger
# kategori i:s hypotetiska andel. Kontrollera alla E>=5; df=k-1.
# P-värdet: Givet att fördelningen verkligen följer H0 är sannolikheten
# för en chi-två-statistika lika stor som eller större än den observerade
# lika med p-värdet (under testets antaganden).
# SKILLNADEN mellan 22 och 23: korstabell och beräknade marginaler -> 22;
# en frekvensvektor och givna referensandelar -> 23.

# 24. FÄRDIGA MOTIVERINGAR, TOLKNINGAR OCH VANLIGA TENTAFÄLLOR ----
# Anpassa ALLT inom [hakparenteser] till situationen; kopiera inte blint.
# --- Slumpvariabel och sannolikhetsfördelning ---
# "Låt X vara [exakt vad som mäts/räknas] för [en slumpmässigt vald
# individ/ett stickprov]. Enligt uppgiften är X [fördelning med parametrar].
# Vi söker P(X [olikhet] [gräns]). Med [R-kod] får vi [resultat], dvs
# sannolikheten är cirka [procent] att [händelsen uttryckt i ord]."
# --- Varför binomialfördelning? ---
# "Vi har ett fast antal n försök. Varje försök har två möjliga utfall
# med avseende på [händelsen]. Sannolikheten är p för samtliga försök.
# Vi antar att försöken är oberoende. X räknar antalet försök där
# [händelsen] inträffar. Därmed är X~Bi(n,p)."
# --- Varför CGS? ---
# "Vi betraktar [observationerna] som oberoende och likafördelade
# slumpvariabler med ändlig varians. Eftersom n=[n] är tillräckligt stort
# kan summan/medelvärdet approximativt betraktas som normalfördelat enligt
# centrala gränsvärdessatsen, även om enskilda X inte är normalfördelade."
# --- Varför normalfördelad summa vid litet n? ---
# "Eftersom varje Xi är normalfördelad och observationerna antas vara
# oberoende, är även summan normalfördelad. Det behövs inte stort n."
# --- Parameter kontra skattning ---
# "mu är det genomsnittliga [måttet] för ALLA [population]. xbar är
# medelvärdet för de n [enheter] som ingår i urvalet."
# "p är andelen av ALLA [population] med [egenskap]. phat=x/n är
# andelen i stickprovet."
# --- Normalitetsantagande ---
# Vid litet n: "Om vi hypotetiskt kunde studera samtliga [population]
# skulle fördelningen av [variabel/differenser] behöva vara ungefär
# normalformad för att t-metoden ska vara lämplig."
# Vid stort n: "Eftersom n=[n]>30 och det inte finns anledning att anta
# extrem skevhet kan stickprovsmedelvärdet approximativt betraktas som
# normalfördelat. Vi behöver då inte anta normalfördelade individer."
# --- Slumpmässighet och ändlighetskorrektion ---
# "Enligt uppgiften är urvalet slumpmässigt. Populationen av [enheter]
# är så stor jämfört med n att urvalsandelen kan betraktas som liten
# (n/N<0.05). Vi bortser därför från ändlighetskorrektion och behandlar
# observationerna som approximativt oberoende."
# Om uppgiften inte anger slumpmässighet: säg att det är ett antagande,
# och förklara om det är tveksamt. Påstå inte att det är ett faktum.
# --- Konfidensgrad (vanlig teorifråga) ---
# "Om vi upprepade gånger tog slumpmässiga stickprov av storlek n ur
# [populationen] och konstruerade ett intervall med samma metod skulle
# ungefär 95% av intervallen innehålla den sanna parametern [mu/p].
# Före urvalet är intervallet slumpmässigt; efter urvalet är gränserna
# fasta och den okända populationsparametern är också fast."
# Säg inte: 95% av individerna ligger inom KI. Säg inte heller att
# 95% av stickprovsmedelvärdena ligger inom det redan beräknade KI:t.
# --- Tolkning av ett konkret KI ---
# "Med 95% konfidens ligger [populationsparameter med enhet] mellan
# [nedre gräns] och [övre gräns]." För andelar kan du använda procent.
# För skillnaden mellan andelar använder du PROCENTENHETER.
# --- Beslutsregel: p-värdesmetoden ---
# "På [alpha*100]% signifikansnivå förkastar vi H0 om p-värdet
# understiger alpha=[alpha]. Eftersom [p-värde] < [alpha] förkastas H0."
# Om det inte understiger: "H0 förkastas inte."
# --- Beslutsregel: klassisk metod ---
# "Under H0 är testfunktionen [t/chi2/binomial] med [parametrar/df].
# Eftersom H1 har formen [riktning] och alpha=[alpha] förkastas H0
# om [tobs > kritiskt värde / tobs < kritiskt värde / abs(tobs)>krit]."
# --- Slutsats i kontext ---
# Förkastar: "På [alpha*100]% signifikansnivå är det statistiskt
# säkerställt att [mothypotes uttryckt i ord och population]."
# Förkastar inte: "På [alpha*100]% signifikansnivå är det INTE
# statistiskt säkerställt att [mothypotes uttryckt i ord och population]."
# --- Förklara p-värdet, inte bara beslutet ---
# "Givet att H0 verkligen är sann och testets antaganden gäller är
# sannolikheten [p-värde] att få en testfunktion lika extrem eller mer
# extrem än den observerade, i den riktning som H1 anger."
# Exempel högersidigt: "Om patienternas medelvistelsetid faktiskt är
# 4 dagar är sannolikheten ca 7.6% att få ett t-värde minst så stort
# som det observerade i ett motsvarande urval om 100 patienter."
# P-värdet är INTE P(H0 är sann), inte heller sannolikheten för Typ 1-fel
# i just detta genomförda test eller sannolikheten att resultatet är slump.
# --- Typ 1 / Typ 2 ---
# Typ 1: "Vi drar slutsatsen [H1 i ord], fastän [H0 i ord] faktiskt gäller."
# Typ 2: "Vi kan inte påvisa [H1 i ord], fastän [H1 i ord] faktiskt gäller."
# --- 12 kontrollpunkter före inlämning ---
# 1. Har jag definierat X/Y eller populationens parameter tydligt?
# 2. Har jag valt fördelning, test eller intervall utifrån frågan?
# 3. Har jag skrivit rätt parametrar och angett enhet?
# 4. Har jag motiverat oberoende, samma sannolikhet, normalitet osv?
# 5. Har jag tolkat minst/högst/mer än korrekt? Diskret: k-1 vid minst k.
# 6. Är det ANTAL, SUMMA eller GENOMSNITT? Olika formler!
# 7. Har jag använt standardavvikelse, inte varians, i pnorm/qnorm?
# 8. Har jag använt rätt alternativ (less, greater, two.sided)?
# 9. Har jag angivit signifikansnivå och följt efterfrågad beslutsmetod?
# 10. Har jag kontrollerat rätt frihetsgrader och förväntade frekvenser?
# 11. Har jag redovisat R-koden och resultatet (inte bara ett tal)?
# 12. Har jag tolkat resultatet i problemets faktiska sammanhang?

# 25. KÄLLINDEX: VILKET AVSNITT HÖR TILL VILKEN TENTA? ----
# 2024-11-05 (241105), lösning 8 sidor:
# 1a-d: mängdlära, union, permutationer, diskret tabell -> 02,04,05.
# 2a-d: normal, kvantil, nytt mu, binomial, summa -> 06–09.
# 3a-c: beskrivande statistik, KI mu, stickprovsstorlek -> 11,12,14.
# 4a-d: binomialtest, motivering, Typ 1/2 -> 18,20,21,24.
# 5a-b: normalitetsantagande för differenser, parvis t-test -> 16,18,24.
# 2024-12-07 (241207), lösning 9 sidor:
# 1a-c: Venn, betingning, kombinatorik, E(X) -> 02,04,05.
# 2: Bayes flyg -> 03. 3: normal, percentil, binomial -> 06–08.
# 4: beskrivande statistik, KI mu, konfidensgrad -> 11,12,24.
# 5: binomialtest, Typ 2-sannolikhet -> 20,21.
# 6: GOF Benford, klassisk metod, p-värdestolkning -> 23,24.
# 2025-04-26 (250426), lösning 6 sidor:
# 1a-b: diskret tabell, chi2/binomial över väntevärde -> 05,06,10.
# 2: Bayes taxi -> 03. 3: normal, nytt mu, binomial -> 07,08.
# 4: KI andel, konfidensgrad, stickprovsstorlek -> 13,14,24.
# 5: medelvärde, sd, ensidigt t-test, klassisk metod -> 11,19,24.
# 6: chi2 oberoende, förväntade frekvenser -> 22.
# Exempeltenta HT24, lösning 9 sidor samt separat R-kod:
# 1: mängdlära, diskret tabell, normal -> 02,05,07.
# 2: Bayes och sensitivitet/specificitet -> 03.
# 3: binomial från diskret tabell, summa/CGS -> 08,09.
# 4: exakt KI andel, tolkning -> 13,24.
# 5: medelvärde, sd, t-test, Typ 1/2 -> 11,19,21.
# 6: korstabell och chi2 oberoende -> 22.
# Äldre kompendiet Tentamensuppgifter 22/23 med lösningar, 44 sidor:
# 210324:12 och 211204:6abc -> 16,24 (parvisa observationer).
# 220322:6 -> 19,24; 220322:7 -> 15; 220322:8 -> 22.
# 220322:9 -> 03,06; 220322:10 -> 07,09.
# 220423:1 -> 11,13,24; 220423:2 -> 19,21; 220423:6 -> 04.
# 220423:7 -> 06–09 (inklusive stoppregel och summan av första 99).
# 221101:3 -> 11,19,24; 221101:4 -> 15; 221101:6 -> 06,09.
# 221203:6 -> 03; 221203:7 -> 07,08.
# 230322:6 -> 23; 230322:8 -> 06,07; 230422:7 -> 02,04.
# 230422:8 -> 08; 231202:5 -> 23; 231202:7 -> 02,06.
# Avsnitt 17 (Welch), vissa normalapproximationer och andra uttryckligen
# markerade komplement är extra metodstöd, inte belägg för tentafrekvens.
# ---------------------------------------------------------------------------
# KÄLLANMÄRKNINGAR:
# - 241105 3b skriver p i en intervallrad trots att parametern är mu.
#   Här används mu. I 5b skrivs ett minustecken fel i en jämförelse;
#   korrekt kritiskt värde är -1.812.
# - 241207 5a anger på ett ställe x=8, men korrekt observerat antal är 14.
# - 250426 4a anger en Wald-formel men använder prop.test (score/Wilson).
#   Båda beskrivs separat eftersom de inte är identiska.
# - 241207 6 har en summationsgräns i formeln som inte stämmer med nio
#   kategorier. GOF summeras över samtliga nio och df=8.
# - 250426 4b använder en annan variabel i ett textstycke. Här förklaras
#   konfidensgraden med rätt parameter, andelen patienter.
# - "Acceptera H0" förekommer i kursfacit, men att inte förkasta H0
#   innebär inte att den är bevisad. Uppslagsverket använder det senare.
# ============================================================================
