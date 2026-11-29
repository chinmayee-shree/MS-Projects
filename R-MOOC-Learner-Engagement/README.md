# MOOC Learner Engagement and Course Completion Analysis

## Overview

This project investigates the relationship between early learner engagement and course completion across seven runs of a Cyber Security Massive Open Online Course (MOOC).

The analysis explores whether learner activity during the first week is associated with sustained participation and eventual course completion. It uses R for data preparation, exploratory data analysis, visualisation, and interpretation, following the CRISP-DM framework.

## Research Question

**Does early learner engagement predict course completion across different runs of the Cyber Security MOOC?**

## Objectives

- Examine the relationship between Week 1 activity and course completion.
- Compare completion rates between early-active and non-early-active learners.
- Investigate how the number of steps completed during Week 1 relates to completion.
- Compare engagement patterns across seven course runs.
- Examine changes in learner activity throughout the course.
- Identify potential opportunities for early learner-retention interventions.

## Dataset

The project uses two types of datasets across seven course runs:

- **Step activity:** Learner-level course activity, including course weeks and step-completion timestamps.
- **Enrolments:** Learner enrolment records for each course run.

The datasets are combined and processed to construct early-engagement measures and course-completion indicators.

Original datasets are not included in this repository.

## Methodology

The analysis follows the CRISP-DM framework and uses two analytical cycles.

### Cycle 1: Binary Early Engagement

Learners are classified according to whether they recorded activity during Week 1.

Completion rates are compared between:
- Early-active learners
- Learners without recorded Week 1 activity

The comparison is repeated across all seven course runs.

### Cycle 2: Early Engagement Intensity

Early engagement is refined into a continuous measure based on the number of steps completed during Week 1.

The analysis includes:
- Engagement quartiles to compare lower- and higher-engagement learners.
- Completion rates across different levels of early activity.
- A pooled engagement-completion curve across the seven runs.

### Engagement Over Time

Weekly learner activity is examined to understand how participation changes throughout the course.

The analysis compares:
- Weekly active learners across runs.
- Week 1 activity against final-week activity.

## Tools and Technologies

- R
- tidyverse
- ggplot2
- scales
- ProjectTemplate
- knitr
- R Markdown
- renv

## Key Findings

The analysis identifies a consistent association between early engagement and course completion across the seven course runs.

- Learners with recorded Week 1 activity generally demonstrate higher completion rates than learners without early activity.
- Higher levels of Week 1 participation are associated with higher completion rates.
- Engagement patterns show a decline in recorded learner activity as courses progress.
- Comparing engagement across multiple runs helps identify patterns that are not limited to a single cohort.

These findings are observational and do not establish a causal relationship between early engagement and course completion.

## Visualisations

The report includes the following visualisations:

1. Completion rate by early engagement across runs.
2. Course completion rate versus Week 1 steps completed.
3. Weekly active learners across runs.
4. Week 1 versus final-week active learners.

Figures can be added to `results/figures/` and embedded here as they become available.

## Project Structure

```text
R-MOOC-Learner-Engagement/
├── reports/
│   ├── Data_Analysis_Report.Rmd
│   └── Data_Analysis_Report.pdf
├── results/
│   └── figures/
├── README.md
├── requirements.R
├── renv.lock
└── .gitignore
```

## Reproducibility

The analysis uses relative paths to access the project data and combines files from the seven course runs.

R package dependencies can be installed using the provided `requirements.R` script. If available, `renv.lock` records the package versions used in the original environment.

## Limitations

- The analysis is observational and cannot establish causation.
- Learner motivation, prior experience, and other possible confounding factors are not controlled for.
- Course completion is operationally defined using the available step-activity data; it should not automatically be interpreted as formal course certification or full syllabus completion.
- Early engagement is measured using recorded Week 1 step activity.

## Conclusion

The analysis highlights early learner engagement as a useful indicator associated with subsequent participation and course completion. Monitoring Week 1 activity may help course providers identify learners who could benefit from timely support and engagement interventions.
