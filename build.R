parts <- sort(list.files("sections", pattern = "\\.Rmd$", full.names = TRUE))
writeLines(c("---", 'title: "APM_51431_EP Stats: Homework"',
             'author: "Ajay Jampana, Ruben Castillo and Shreyas Sridharan"', 'date: ""',
             'papersize: a4', 'geometry: margin=0.8in', 'output: pdf_document', "---", "",
             unlist(lapply(parts, function(p) c(readLines(p), "")))), "report.Rmd")
if (nzchar(Sys.which("pdflatex"))) {
  rmarkdown::render("report.Rmd")
} else {
  knitr::knit("report.Rmd", "report.md", quiet = TRUE)
  stopifnot(system2("pandoc", c("report.md", "--pdf-engine=tectonic",
                               "-o", "report.pdf")) == 0)
}
