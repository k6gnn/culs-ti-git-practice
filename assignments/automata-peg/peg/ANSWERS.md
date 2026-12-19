# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, I think it is regular. Everything is made of fixed keywords, character classes and repetition (tags, words, digits). The optional parts always come in the same order, the range checks like month 01–12 or hour 00–23 are just finite choices, and there is no counting or nesting anywhere. Even the quoted title with escapes is regular: a DFA only needs to remember "I'm inside quotes" and "I just read a backslash". The whole-word rule only looks one character ahead, which a DFA can also do. A PEG is still the better tool because I don't only want yes or no. I need a dictionary out of the line, with numbers converted and escapes replaced, and captures do that while matching. The grammar is also split into small named rules like `:time` and `:title`, which is much easier to read and change than one huge regex or a DFA with hundreds of states.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: It's semantics. Syntax only cares about the form: four digits, a month 01–12, a day 01–31, and `2026-02-31` has that form. Whether the date actually exists depends on the month, and for 29 February also on the leap year, so it's about meaning. I would check it after parsing, in the code that creates the task, with a days-in-month table or a date library, and show a clear error like "there is no 31 February". Putting it into the grammar would mean separate rules for every month length plus leap years, so the grammar gets long and hard to read. And a failed match only returns `nil`, so the user wouldn't even know why the line was rejected.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: `Nh` matches `1h` and succeeds. Ordered choice takes the first alternative that succeeds and never goes back to try `NhMm`. After the duration my grammar expects the end of a word (a space or the end of the line), but the input continues with `30m`, so that fails and the whole `for` part fails. Because `for` is optional it is just skipped, `for 1h30m` stays unread, the full-line match `-1` fails, and a valid line gives `nil`. That's why my DURATION tries the longest form `NhMm` first, then `Nh`, then `Mm`.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: Every PEG operator is deterministic. Ordered choice takes the first alternative that works and ignores the rest, and repetition is greedy and never gives back what it has eaten. So for a given input each rule either fails or succeeds in exactly one way, and the result is unique. What you give up: the order of alternatives matters, and a wrong order can quietly reject valid input, like DURATION in question 3, because an earlier alternative hides a later one. A PEG also can't give you all possible readings of an input. And it's often harder to say exactly which language a PEG describes than with a CFG, where the theory is much clearer.

Sources and help used (if any):
Used Claude (Claude Code) to help write the code and draft these answers.
