# Exam requirements

EIEC4E / INFOAN1 · Theoretical Informatics · Winter Semester 2026/27

Bring one thing to the exam: the GitHub URL of your own fork of `culs-ti-git-practice`. Before the exam, make sure your work is pushed to the `main` branch of your fork and that we can open it. We'll use your repository as the basis for the exam discussion.

## What must be in your repository

1. **The [automata and PEG assignment](assignments/automata-peg/README.md).** Complete the three required parts: DFA, NFA → DFA, and the Janet PEG command parser. Include your answers in the corresponding `ANSWERS.md` files. The ε-transition extension is optional. Run the provided self-checks before the exam.
2. **Solutions for the missed seminar week.** Complete all exercises under *Exercise for Students* for that week. The first and third seminar blocks are credited automatically and require no separate submission. Put your solutions in `homework/lab<WEEK_NUMBER>/`, replacing `<WEEK_NUMBER>` with the actual lab week number. The filename is up to you, but the file must be a PDF with selectable text. Photos or image-only scans of written solutions do not count. Diagrams and images, such as JFLAP exports, are welcome alongside the text.

## What we'll discuss

We'll open your fork and look at examples from your submission. Be ready to explain your choices, trace an example, and show how you checked an edge case. For instance, you might explain why a DFA accepts a word, how a set of NFA states becomes one DFA state, or why your PEG accepts one command line and rejects a similar one.

Passing the self-checks is part of preparing; in the exam, you should be able to explain why your solution works.
