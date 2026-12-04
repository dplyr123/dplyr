\name{uppslagsverk}
\alias{uppslagsverk}
\alias{avsnitt}
\alias{sok}
\alias{spara_uppslagsverk}
\title{Statistik 1: sökbart uppslagsverk}
\description{Öppna, sök i eller kopiera studieuppslagsverket. Exemplen använder bas-R och körs inte automatiskt när paketet laddas.}
\usage{
uppslagsverk(amne = NULL)
avsnitt()
sok(ord, max_traffar = 30L)
spara_uppslagsverk(fil = "Statistik_1_del_2_Uppslagsverk.R",
                   skriv_over = FALSE)
}
\arguments{
\item{amne}{NULL för hela filen, ett avsnittsnummer eller text att söka efter i rubrikerna.}
\item{ord}{Sökord, som text.}
\item{max_traffar}{Maximalt antal visade träffar, eller Inf för alla.}
\item{fil}{Sökväg till kopian som ska sparas.}
\item{skriv_over}{TRUE tillåter överskrivning av en befintlig fil.}
}
\value{Funktionerna skriver ut information eller öppnar en redigerbar kopia. De returnerar osynligt avsnitt, sökresultat eller filsökväg.}
\details{Sökningen ignorerar versaler och gemener. Inga externa paket krävs. Använd materialet under examination endast om det är tillåtet.}
\examples{
avsnitt()
sok("pnorm")
uppslagsverk(6)
}
