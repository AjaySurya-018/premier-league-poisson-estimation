parts <- sort(list.files("sections", pattern = "\\.Rmd$", full.names = TRUE))
writeLines(c("---", 'title: "Poisson inference for Premier League scores"',
             'author: "Ajay, Ruben and Shreyas"', 'date: ""',
             'geometry: margin=0.85in', 'output: pdf_document', "---", "",
             unlist(lapply(parts, function(p) c(readLines(p), "")))), "report.Rmd")
if (nzchar(Sys.which("pdflatex"))) {
  rmarkdown::render("report.Rmd")
} else {
  knitr::knit("report.Rmd", "report.md", quiet = TRUE)
  stopifnot(system2("pandoc", c("report.md", "--pdf-engine=tectonic",
                               "-o", "report.pdf")) == 0)
}
