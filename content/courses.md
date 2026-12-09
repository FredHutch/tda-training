+++
title = "Class Schedule"
template = "class-schedule.html"

[extra]
sidebar_sections = ["top_card", "contact_us", "need_help"]

subtitle = """Schedule by Quarter"""

color = "var(--bright-blue)"

####################
## class schedule ##
####################

[extra.yeartable]
title = """Year Schedule"""
text_md = """We offer courses year-round, and below is our the weekly schedule by year.

Confused about where to start? Take a look at the [Class Catalog](/classes-workshops/) to see how the courses are sequenced.

For CARDS Training, please look at the Data Deep Dive Sections below.

We encourage students to take two classes with us to be eligible for our 1:1 mentorship program for our [Summer Capstone Project](/summer-capstone-project/) in Summer 2027. 
"""

columns = ["Quarter", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]

[[extra.yeartable.quarters]]
quarter_md = "[Fall Quarter 2026](/courses/#season-fall-2026)"
row_md = [
  "[Intro to R](@/courses/intro-to-r.md)",
  "[Bash for Bioinformatics](@/courses/bash-for-bioinformatics.md)",
  "[Intro to Python](@/courses/intro-to-python.md)",
  "[Intro to SQL](@/courses/intro-to-sql.md)",
  "No Events"
]

[[extra.yeartable.quarters]]
quarter_md = "[Winter Quarter 2027](/courses/#season-winter-2027)"
row_md = [
  "[Intermediate R](@/courses/intermediate-r.md)",
  "[GitHub for Reproducible Research](@/courses/github-research.md)",
  "[Intermediate Python](@/courses/intermediate-python.md)",
  "Data Deep Dives/CARDS Training (See Below)",
  "No events"
]

[[extra.yeartable.quarters]]
quarter_md = "[Spring Quarter 2027](/courses/#season-spring-2027)"
row_md = [
  "TBD",
  "[Bioconductor for Genomics](@/courses/bioconductor.md)",
  "[Machine Learning for Python](@/courses/machine-learning-python.md)",
  "Data Deep Dives/CARDS Training (See Below)",
  "No Events"
]


[[extra.seasons]]
title = "Fall 2026"
anchor = "#fall"
brief = "Start your Fall off with our intro courses and workshops. Courses marked with an asterisk (*) have a prerequisite (see course page for more info)."
text_md = """### Data Science Programming Courses

- [Intro to R](/courses/intro-to-r/): Sept 21 - Nov 2, 2026
- [Intro to Python](/courses/intro-to-python/): Sept 23 - Nov 4, 2026
- [Intro to SQL](/courses/intro-to-sql/): Oct 8 - Nov 5, 2026

### Scalable Computing Workshops

- [Intro to Command Line](/courses/intro-to-command-line/): Sept 22, 2026 (1.5 hour workshop)
- [Intro to FH Cluster Computing(*)](/courses/intro-fh-cluster): Sept 29, 2026 (1.5 hour workshop)
- [Bash for Bioinformatics(*)](/courses/bash-for-bioinformatics/): Oct 6 - Nov 3, 2026 (4 class course)


"""

[[extra.seasons]]
title = "Winter 2027"
brief = "We continue our learning with Intermediate R and Python courses. Courses marked with an asterisk (*) have a prerequisite (see course page for more info). "
text_md = """### Data Science Programming Courses

- [Intermediate R(*)](/courses/intermediate-r/): Jan 25 - March 8, 2027
- [Intermediate Python(*)](/courses/intermediate-python/): Jan 27 - March 10, 2027

### Reproducible Research Course

- [GitHub for Reproducible Research](github-research/): Feb 2, Feb 9, Feb 23, 2027

### Data Deep Dives/CARDS Training

We are excited to premiere two new Data Deep Dives for Winter. These sessions are self-contained and are designed to orient you to using CARDS sucessfully and beyond.

- [CARDS: Using Healthcare Data for Research](healthcare/): Feb 4, 2027
- [CARDS: Getting Started with Databricks and OMOP](databricks-omop/): Feb 11, 2027
- [Building Computational Workflows](computational-workflows/): Feb 25


"""


[[extra.seasons]]
title = "Spring 2027"
brief = "We finish our R and Python sequences with advanced use cases. Classes marked with an asterisk (*) have a prerequisite (see course page for more info)."
text_md = """### Data Science Programming Courses
- [Bioconductor for Genomics](bioconductor.md): TBD
- New Course: Leveraging AI for Data Science(*): TBD
- [Machine Learning for Python(*)](/courses/machine-learning-python/): TBD

### Data Deep Dives/CARDS Training

- [CARDS: Using Healthcare Data for Research](/courses/healthcare/): date TBD
- [CARDS: Getting Started with Databricks and OMOP](/courses/databricks-omop/): date TBD
- [Building Computational Workflows](/courses/computational-workflows/): date TBD
- [Better Tables](/courses/better-tables/): (2-part session): date TBD

"""



#############
## Sidebar ##
#############

[extra.top_card]
title = "Not sure which class to take?"
text_md = "[Look at our overview here ! >>>](/classes-workshops/)"

+++
