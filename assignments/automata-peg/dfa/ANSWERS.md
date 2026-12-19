# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: Every DFA is one struct. Q is `:states`, a tuple of keywords like `[:even :odd]`. Σ is `:alphabet`, a string, and each byte of it is one symbol. q₀ is `:start`. F is `:accepting`, a struct that I use as a set (`{:even true}`). δ is `:delta`, nested structs: state → byte → next state. I write the automata through a small helper, `make-dfa`, so I can type `"a"` in the table instead of `97`, and the helper converts the keys to bytes, because `each` over a string gives bytes. I wanted the whole automaton to be one value that I can pass to `accepts?`, `complete?` and `state-count`. A missing key in δ just means a missing transition, so incomplete automata work without extra code. I keep Q separately so a state with no outgoing transitions (like `:ab` in `exactly-ab`) is still counted.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: With the empty word nothing is read, so the automaton stays in the start state, and in both automata the start state is accepting. `even-as` ends in `:even`, which makes sense because zero `a`s is an even number. `div-by-3` ends in `:r0`, because the empty word has value 0 and 0 is divisible by 3.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: I add a non-accepting state `:dead`. It is reached by `:start` on `b`, by `:a` on `a`, by `:ab` on `a` and on `b`, and `:dead` loops to itself on `a` and `b`. Then the automaton is complete with 4 states. For a byte outside Σ: a language over Σ is a subset of Σ*, and a word with a byte outside Σ is not in Σ* at all, so it can't be in the language. The correct answer to "is this word in the language?" is simply no, and rejecting says exactly that. It is the same as sending the byte to the dead state. An error would not answer the question, it would just push the problem to whoever calls `accepts?`.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: Each state is the value read so far modulo 3, and every two states can be told apart:
   - `:r0` and `:r1`: the empty word is accepted from `:r0`, rejected from `:r1`.
   - `:r0` and `:r2`: the empty word again, accepted from `:r0`, rejected from `:r2`.
   - `:r1` and `:r2`: the word `1`. From `:r1` we get 2·1+1 = 3 ≡ 0, accepted. From `:r2` we get 2·2+1 = 5 ≡ 2, rejected.

   The words ε, `1` and `10` end in `:r0`, `:r1` and `:r2`. With only 2 states, two of these words would have to end in the same state and would then answer the same on every suffix. The suffixes above show they don't, so 3 states is the minimum.

Sources and help used (if any):
Used Claude for deeper analysis of code.
