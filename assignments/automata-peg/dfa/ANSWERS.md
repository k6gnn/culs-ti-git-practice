# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: A DFA is one struct with a key for each part. Q is `:states`, a tuple of keywords such as `[:even :odd]`. Σ is `:alphabet`, a string where each byte is one symbol. q₀ is `:start`, a keyword. F is `:accepting`, a struct used as a set (`{:even true}`). δ is `:delta`, nested structs that map a state, then a byte, to the next state. A helper, `make-dfa`, lets me write δ with readable keys like `"a"` and turns them into bytes, because looping over the input string gives bytes. I chose this because the whole automaton is one value I can pass to any function. Checking whether a state is accepting is a single `get`. A missing key in δ is a missing transition, so an incomplete DFA needs no special case. I store Q explicitly so that a state with no outgoing transitions is still counted.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: On the empty word, no symbol is read, so the automaton stays in its start state. Both start states are accepting. In `even-as` it ends in `:even`, because the word has zero `a`s and zero is even. In `div-by-3` it ends in `:r0`, because the empty word counts as 0, which is divisible by 3.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: The dead state `:dead` is non-accepting. These transitions lead to it: `:start` on `b`, `:a` on `a`, `:ab` on both `a` and `b`, and `:dead` on both `a` and `b` (it loops back to itself). With those added, the automaton is complete and has 4 states. A language over Σ is a subset of Σ*. A word with a byte outside Σ is not in Σ*, so it cannot be in the language, and the correct answer to "is it in the language?" is no. Rejecting gives exactly that answer, and is the same as sending every outside byte to the dead state. Raising an error would treat such a word as invalid input instead of answering the membership question, and every caller would have to handle the error.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: Each state stores the value read so far modulo 3. Every pair of states is distinguishable:
   - `:r0` and `:r1`: the empty word is accepted from `:r0` and rejected from `:r1`.
   - `:r0` and `:r2`: the empty word is accepted from `:r0` and rejected from `:r2`.
   - `:r1` and `:r2`: the word `1` is accepted from `:r1` (2·1+1 = 3 ≡ 0) and rejected from `:r2` (2·2+1 = 5 ≡ 2).

   The words ε, `1` and `10` lead to `:r0`, `:r1` and `:r2`. Suppose a DFA had only 2 states. Then two of these three words would end in the same state, and from that state they would give the same answer on every suffix. But the suffixes above give them different answers, so this is impossible, and at least 3 states are needed.

Sources and help used (if any):
Used Claude for deeper analysis of code.
