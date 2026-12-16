# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: An NFA is one struct, like my DFA. `:alphabet` is a string, `:start` is a keyword and `:accepting` is a struct used as a set. `:delta` maps a state, then a byte, to a tuple of target states. A missing key means ∅. For the bonus, an ε-transition is the key `:eps` in a state's row. A helper, `make-nfa`, lets me write δ with keys like `"a"`, the same way `make-dfa` does in task 1. A DFA state is the sorted tuple of the NFA states in its subset, for example `(:q0 :q1)`, and the empty tuple `()` is the dead state. Janet compares tuples by content, so equal subsets give the same key. Sorting makes {q1, q0} and {q0, q1} the same key. I did not have to change task 1, because a DFA state can be any value that works as a key. `nfa->dfa` builds the same struct that `accepts?`, `complete?` and `state-count` already read.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Every DFA state built by the subset construction is a set of NFA states. Each of the n states is either in a subset or not, so there are 2·2·…·2 = 2ⁿ subsets, counting ∅ and the full set. It is an upper bound because the construction never makes a DFA state that is not a subset, and two different DFA states are always two different subsets. So there can never be more DFA states than subsets. Often there are fewer, because only the reachable subsets are built.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last three symbols, because any of them can still become the third symbol from the end. There are 2³ = 8 possible last-three-symbol words, and all of them are distinguishable. For example, `aab` and `bab` differ in the first position, and the empty suffix tells them apart: `aab` is accepted and `bab` is rejected. `aab` and `abb` differ in the second position. The suffix `a` moves that position to the third place from the end: `aaba` is accepted and `abba` is rejected. In general, if two of the words differ at position i, a suffix of i−1 symbols tells them apart. So the 8 words must end in 8 different states, and no DFA with fewer than 8 states exists.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: 8 of the 16 subsets are never reached: exactly the 8 subsets without q0, including ∅. Every reached subset contains q0 because the start subset is {q0}, and q0 goes back to q0 on both `a` and `b`. So once q0 is in the set, it stays there after every symbol. The other three states can be in or out, which gives 2³ = 8 reached subsets, and my construction builds exactly these 8.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure of a set S is S plus every state that can be reached from S by ε-transitions alone, over any number of ε steps. I compute it with a work list and a set of states already seen, so it stops even if there is an ε-cycle. In `nfa-accepts?`, I apply it to the start set {q0} and again after every symbol. In `nfa->dfa`, I apply it to the start subset and after every move on a symbol. Both functions use the same `step` helper, which first moves on the symbol and then takes the closure. The closure also returns the subset sorted, so it doubles as the DFA state name. Because the accepting check runs on closed sets, an accepting state reached by ε counts.

Sources and help used (if any):
Used Claude (Claude Code) to help write the code and draft these answers.
