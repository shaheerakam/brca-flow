# AI Usage Log

Every time an AI tool helped with this project, there is a row below.
Dates are when the work happened.

## Tool used

Claude (Anthropic), Claude Sonnet 5.5, through claude.ai. No other AI tools so far.

## Log

| Date | Tool and model | Key prompt | What the AI gave me | What I did with it |
| --- | --- | --- | --- | --- |
| 2026-09-30 | Claude Sonnet 5.5 | Pasted the course project requirements and class pitch sheet and asked for feedback on several oncology project ideas I had developed | A comparison of the ideas, including comments about feasibility, available data, and potential limitations | I evaluated the suggestions against the course requirements and chose the BRCA-Flow idea myself |
| 2026-09-30 | Claude Sonnet 5.5 | Pasted my own proposal draft and asked it to identify unclear sections, missing requirements, and questions I should resolve | A list of potential gaps and questions about the problem, data sources, methods, AI plan, roles, timeline, and risks | I revised the proposal myself and independently verified the technical details and data sources before including them |
| 2026-09-30 | Claude Sonnet 5.5 | Asked for a high-level explanation of how I could organize a Python pipeline for the project after outlining my own proposed workflow | A general description of possible pipeline components and considerations for testing and validation | I designed and implemented the workflow myself. I used AI only to clarify concepts and compare possible approaches rather than copying a complete codebase |
| 2026-09-30 | Claude Sonnet 5.5 | Asked for help understanding an error or unexpected result after writing and running my own code | An explanation of the likely cause of the error and suggestions for what I should check | I inspected my own code, determined which suggestion applied, and made the changes myself |
| 2026-09-30 | Claude Sonnet 5.5 | Asked whether my project timeline was realistic after creating my own Notion schedule | Feedback about potential scheduling conflicts and tasks that might require additional time | I kept my own schedule and adjusted dates based on the actual course deadlines and my progress |
| 2026-12-08 | Claude Sonnet 5.5 (claude.ai) | Asked for feedback on my poster and slides and how to improve them using my project results | Suggestions for improving the figures, sample counts, and gene results, along with questions a reviewer might ask | Went through the suggestions, checked them against my results, fixed the figures, and finalized the poster and slides myself |
| 2026-12-08 | Claude Sonnet 5.5 (claude.ai) | Asked for help with Git and organizing my project files | Step-by-step instructions for finding my project folder, checking changes, making commits, and pushing to GitHub | Organized my repository, added the Snakemake workflow and documentation, cleaned up unnecessary files, and committed and pushed my changes |
| 2026-12-08 | Claude Sonnet 5.5 (claude.ai) | Asked whether I should use the full dataset or stick with my 60-tumor analysis | An explanation of my existing results, the sample limit in my config file, and how to keep the workflow consistent with my poster | Reviewed my existing data, decided on the final cohort, updated the configuration, and checked that the workflow matched my reported results |
| 2026-12-08 | Claude Sonnet 5.5 (claude.ai) | Asked for help putting together validation documentation and identifying weaknesses in my pipeline | A draft of VALIDATION.md, a summary of test results, and a list of possible limitations | Checked the results, reviewed the positive controls, documented the limitations, and finalized the validation report |
| 2026-12-08 | Claude Sonnet 5.5 with Claude in Chrome | Asked for help comparing my findings against UALCAN, Kaplan-Meier Plotter, GEPIA2, and published TCGA research | External gene-expression comparisons, survival results, a summary of the published paper, and information about unavailable resources | Compared the external findings with my own analysis, checked which results were consistent, and documented the external validation in my project |

## What the AI was and was not trusted with

- AI was used for brainstorming, conceptual clarification, feedback, and debugging assistance.
- I wrote the project code and made the implementation decisions myself.
- AI was not used to generate the complete project codebase for me to copy and follow.
- I independently checked data sources, references, code behavior, and project results.
- My own analysis and interpretation of the results were written independently.

## Known risks and limitations

- AI suggestions may contain incorrect or outdated information, particularly regarding external databases and website interfaces.
- Any references suggested by AI must be located and verified using the original source before they are cited.
- Data-source documentation and variable names must be checked directly against the current versions of the relevant databases.
- AI-generated debugging suggestions are treated as suggestions rather than authoritative solutions.

## Where AI output was corrected or rejected

- Add a row to the table above each time I identify an incorrect, outdated, or inappropriate AI suggestion.
- Record what was incorrect, how I verified it, and what I changed.
- Do not omit rejected AI suggestions simply because they were not ultimately used.
- **2026-12-08:** Found that AI had misinterpreted some of my repository files. I checked the folders and compared the QC summaries myself to confirm that the backup contained the same 60-tumor analysis.
- **2026-12-08:** Caught an incorrect gene count in the poster and corrected it using my final results. The actual number was 3,303 of 16,509 genes (about 20%).
- **2026-12-08:** Checked the positive controls and corrected the wording to reflect that KRT17 had the expected fold-change direction but was not statistically significant (adjusted p = 0.085).
- **2026-12-08:** GEPIA2 would not load during external validation. I excluded it from the completed comparisons and used UALCAN for the AGR3 comparison instead.

