# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: An NFA is a struct just like my DFA: `:alphabet` is a string, `:start` a keyword, `:accepting` a struct used as a set. The difference is `:delta`, which maps state → byte → a tuple of target states. A missing key means ∅. For the bonus, ε-transitions go under the key `:eps` in a state's row. I build the NFAs with `make-nfa`, which works the same way as `make-dfa`. A DFA state is the sorted tuple of the NFA states in the subset, e.g. `(:q0 :q1)`, and the empty tuple `()` is the dead state. Tuples with the same contents are the same key in Janet, and sorting makes sure {q1, q0} and {q0, q1} become the same tuple. I didn't have to change task 1. A DFA state there can be any value that works as a key, so `nfa->dfa` just returns the same kind of struct that `accepts?`, `complete?` and `state-count` already use.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Every DFA state the subset construction makes is a subset of the n NFA states. For each NFA state there are two options, in the subset or not, so there are 2ⁿ subsets in total, ∅ and the full set included. That's an upper bound because the construction never creates anything that is not a subset, and two different DFA states are always two different subsets, so you can't get more DFA states than there are subsets. In practice you usually get fewer, since only the reachable ones are built.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA has to remember the last three symbols, since any of them can still end up third from the end. There are 2³ = 8 possible endings of length 3, and any two of them can be told apart. For example `aab` and `bab` differ in the first position, and the empty suffix already separates them: `aab` is accepted, `bab` is not. `aab` and `abb` differ in the second position, and the suffix `a` shifts that position to third from the end: `aaba` is accepted, `abba` is not. In general, if two endings differ at position i, a suffix of i−1 symbols separates them. So all 8 need their own state and no smaller DFA works.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: 8 are never reached, namely all the subsets without q0 (∅ is one of them). Every reached subset contains q0 because we start in {q0}, and q0 goes back to q0 on both `a` and `b`, so once q0 is in the set it never leaves. q1, q2 and q3 can each be in or out, which gives the 2³ = 8 reached subsets, and that is exactly what my `nfa->dfa` builds.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a set S is S plus every state you can get to from S using only ε-transitions, any number of them in a row. My `closure` function uses a work list and a table of states already seen, so an ε-cycle doesn't make it loop forever. In `nfa-accepts?` I close the start set {q0} and then close again after every symbol. In `nfa->dfa` I close the start subset and close after every move on a symbol. Both functions call the same `step` helper, which does "move on the byte, then close". `closure` also returns the subset sorted, so the result is directly the DFA state name. Since the accepting check is done on closed sets, an accepting state reached only through ε also counts.

Sources and help used (if any):
Used Claude (Claude Code) to help write the code and draft these answers.
