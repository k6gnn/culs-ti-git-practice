# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, it is regular. Every part is built from fixed keywords, character classes and repetition: tags, words and digit runs. The optional parts come in a fixed order, the range checks (month 01–12, hour 00–23) are finite choices, and nothing needs to be counted or nested. Even the quoted title with escapes is regular: a DFA only has to remember "inside the quotes" and "just read a backslash". The whole-word rule only looks one character ahead, which a DFA can also handle. A PEG is still a good tool because I need more than a yes or no. I need the parts turned into a dictionary, the numbers converted and the escapes replaced, and PEG captures do that while matching. The grammar is also split into small named rules like `:time` and `:title`, which is much easier to read and change than one huge regular expression or a DFA with hundreds of states.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: It is a problem of semantics. The syntax only describes the form: four digits, a month from 01 to 12, a day from 01 to 31, and `2026-02-31` has exactly that form. Whether the day exists depends on the month and, for 29 February, on the leap year, and that is about meaning. I would check it after parsing, in the code that creates the task, with a days-in-month table or by asking the date library, and report a clear error like "there is no 31 February". Doing it in the grammar would need separate rules for each month length plus the leap-year rule, which makes the grammar long and hard to read. A failed match also only gives `nil`, so the user would not learn why the line was rejected.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: For `for 1h30m`, the `Nh` alternative matches `1h` and succeeds. Ordered choice commits to the first alternative that succeeds and never comes back to try `NhMm`. The next thing my grammar needs is the end of a word, a space or the end of the line, but the input continues with `30m`, so it fails. Since the choice has already committed, the whole `for` part fails. The optional part is then skipped, `for 1h30m` is left over, and the full-line match (`-1`) fails, so a valid line gives `nil`. That is why DURATION tries the longest form `NhMm` first, then `Nh`, then `Mm`.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG cannot be ambiguous because every operator is deterministic. Ordered choice takes the first alternative that succeeds and never tries the others, and repetition is greedy and never gives back what it consumed. So for one input, every rule either fails or succeeds in exactly one way, and the result is unique. In exchange, the order of alternatives matters. A wrong order can silently reject valid input, as with DURATION in question 3, because an earlier alternative can hide a later one. A PEG also cannot give all possible readings of an input. And it is often harder to say exactly which language a PEG describes than for a CFG, where there is a clear theory.

Sources and help used (if any):
Used Claude (Claude Code) to help write the code and draft these answers.
