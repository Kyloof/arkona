#import "@local/arkona:0.1.1": arkona
#show: arkona.with(
  title: "Template",
  authors: (
    (name: "Jan Kubów", affiliation: "Politechnika Wrocławska"),
  ),
  // Insert your abstract after the colon, wrapped in brackets.
  // Example: `abstract: [This is my abstract...]`
  abstract: lorem(55),
  date: datetime.today().display()
)
#set cite(style: "chicago-author-date")
#show link: underline



// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")


