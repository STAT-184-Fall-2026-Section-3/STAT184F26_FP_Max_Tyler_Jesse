# Stat 184 Final Project--Fall 2026

# The Most Valuable MVP

**Authors:** Jesse Coldren, Tyler Cornelius, Max Craven

## Project Description

The purpose of this project was to determine which NFL MVP-winning season from 2000-2025 was the most valuable. We developed our own metric incorporating individual performance and surrounding team performance. We then compared our results to Pro Football Reference's Approximate Value statistic.

## Key Findings

-LaDainian Tomlinson's 2006 season ranked first in both our metric and AV, followed by Marshall Faulk in 2000 and Patrick Mahomes in 2018

-Steve McNair in 2003 was found to be the least valuable by our metric and by AV

-The remaining rankings other than LaDainian Tomlinson and Steve McNair did not match up as well with AV

-Running backs generally scored higher than quarterbacks in our custom metric

-Our metric had a Pearson correlation of 0.6304 with Pro Football Reference's Approximate Value

-Different approaches to measuring player value can produce very different results and final rankings

## Project Guidelines 

I've provided the project guidelines as a checklist in this README. This means that your team can edit the copy of this README in your repo by placing an x inside of the square brackets at the start of each item (i.e., [x]). This will help your team keep track of what you've completed and what you have left to do.

- [x] Read through README
- [x] Find 1 or 2 other individuals who you want to work with and form a team. (NOTE: unless you have specifically been given permission to do so, __you may not work alone__. If you need help finding a team, reach out to Abby.)
- [x] Create a repo using this template repo. Name your repo `STAT184F26_FP_Name1_Name2_Name3` where `Name#` is replaced with the first names of each team member.
  - [x] The owner of the repo should be `Stat184-Fall-2026-Section-3`. 
- [x] Make sure that each team member has access to the repo.
- [x] Come up with a topic and set of research questions your team will explore.
- [x] Complete and submit your group's teamwork contract (available on Nov. 30th)
- [ ] Make a plan for your work. You should get your data sources and initial work plan approved by the end of class on Friday, Dec. 4.
- [x] Locate appropriate data sources for your project.
  - [x] Your main data source may __not__ be one that we used in class, nor be found in any R package, nor posted on Kaggle.com with accompanying analysis. Check out the following sources for inspiration:
    - [x] https://data.fivethirtyeight.com/
    - [x] https://cmustatistics.github.io/data-repository/
  - [x] You must have at least one supplementary data source to bring either more cases or more variables to your analysis.
- [x] Read in your data and perform any necessary data wrangling and cleaning.
- [x] Conduct Exploratory Data Analysis.
- [x] Prepare a reproducible report.
  - [x] Use a QMD file; the output type is PDF.
  - [x] The report should be well organized with section headings
  - [x] Code should __only__ be found in a Code Appendix at the end for a PDF, not in the body of your report. Your code appendix should be entirely legible (not printed off the page of the PDF).
    - __TIP!__ The following code chunk can be added to a QMD file and will automatically build a section of code.
````
      ```{r codeAppend, ref.label=knitr::all_labels(), echo=TRUE, eval=FALSE}
      ```
````
  - [x] State your research questions and explain them.
  - [x] Describe the provenance of your data. That is, where did you get the data, who collected the data, for what purpose, who/what make up the cases.
  - [x] Explain how your data meet the FAIR and/or CARE Principles.
  - [x] Describe what attributes you'll focus your analysis on (mention if they are part of your data sets or if you created them out of your data sets).
  - [x] Create multiple data visualizations (tables and figures) that assist both the team and readers in understanding the data.
    - [x] Data visualizations should show a variety of your skills and geometries.
    - [ ] __Optional__: If your research question/data make sense to do so, try creating an advanced visualization (e.g., maps, networks).
    - [x] Data visualizations should be appropriately sized--not too small and not too big.
    - [x] Figures and Tables should have appropriate captions and appropriately cross-referenced in the body of your report.
    - [x] Your team must produce at least one table that is *not* a display of raw data (no raw data should be present in the body of the report).
    - [x] Your team must produce at least one plot/graph.
    - [x] There should be narrative text helping readers to better understand what the visualization helps them to learn about the data and context.
  - [x] Your report should narrative text (beyond explaining tables and figures) that explains the context and helps the reader make sense of what is going on.
  - [ ] __Optional:__ For those who want to challenge themselves further, feel free to include a section on using other statistical methods such as hypothesis testing, regression, ANOVA, or machine learning--see Chapter 18 of the Data Computing eBook.
  - [x]  You should properly cite any work you reference (including data) according to your choice of citation style. I've included files for APA7 and MLA9 as part of this template. If you want to use a different citation style, you will need download the CSL file from the [Zotero Style Respository](https://www.zotero.org/styles/) and include it in your team's repo.
- [x] Use GitHub to share changes and edits; there should be multiple commits to your repo.
  - [x] Each team member must have at least two (2) commits in the repo's history.
  - [x] There should be at must be at least one Pull Request that resulted in a successful merging of two branches.
  - [x] One team member should create the Pull Request while a *different* team member should review and complete the Pull Request.
  - [ ] Ensure that I have access to your repo.
  - [ ] __Optional:__ Use the repo's Issues system to track and address any problems, core tasks, etc. 
- [x] All code should be written according to a Style Guide of your choice. List this Style Guide as a code comment in your first code chunk.
  - __Possible Style Guides:__ There are several different coding Style Guides you can follow; here are a few. [The BOAST Style Guide](https://educationshinyappteam.github.io/Style_Guide/coding.html), [The Tidyverse Style Guide](https://style.tidyverse.org/), [Google's R Style Guide](https://google.github.io/styleguide/Rguide.html)
- [x] Sign up for your Work-in-Progress Presentation (in-class, Dec. 2nd)
- [x] Complete your Work-in-Progress Presentation (details below)
- [x] Finalize your work and submit your report as a __PDF__ to the appropriate submission portal in Canvas by the deadline.
  - [x] As a comment on your submission, include a link to your team's project repo.
- [x] Each team member must complete their own copy of the Self & Peer Evaluations QMD file and upload the rendered file (HTML, PDF, or Word) to the appropriate submission portal in Canvas by the deadline (submission portal will not open until Finals Week).
