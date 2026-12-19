# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

(defn- make-nfa
  [&named alphabet start accepting delta]
  {:alphabet alphabet
   :start start
   :accepting (struct ;(mapcat |[$ true] accepting))
   :delta (struct
            ;(mapcat (fn [[state row]]
                       [state (struct ;(mapcat (fn [[sym targets]]
                                                 [(if (keyword? sym) sym (in sym 0))
                                                  (tuple ;targets)])
                                               (pairs row)))])
                     (pairs delta)))})

(defn- closure
  [nfa states]
  (def seen @{})
  (def todo (array ;states))
  (while (not (empty? todo))
    (def q (array/pop todo))
    (unless (seen q)
      (put seen q true)
      (array/concat todo (get-in nfa [:delta q :eps] []))))
  (tuple ;(sorted (keys seen))))

(defn- step
  [nfa S byte]
  (closure nfa (mapcat |(get-in nfa [:delta $ byte] []) S)))

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (def {:alphabet sigma :start q0 :accepting F} nfa)
  (var S (closure nfa [q0]))
  (each byte input
    (if (index-of byte sigma)
      (set S (step nfa S byte))
      (do (set S []) (break))))
  (truthy? (some |(get F $) S)))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (def {:alphabet sigma :start q0 :accepting F} nfa)
  (def start (closure nfa [q0]))
  (def delta @{start @{}})
  (def states @[start])
  (def work @[start])
  (while (not (empty? work))
    (def S (array/pop work))
    (each byte sigma
      (def T (step nfa S byte))
      (put (delta S) byte T)
      (unless (delta T)
        (put delta T @{})
        (array/push states T)
        (array/push work T))))
  {:states (tuple ;states)
   :alphabet sigma
   :start start
   :accepting (struct ;(mapcat |(if (some F $) [$ true] []) states))
   :delta (struct ;(mapcat (fn [[S row]] [S (table/to-struct row)]) (pairs delta)))})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  (make-nfa
    :alphabet "ab"
    :start :q0
    :accepting [:q3]
    :delta {:q0 {"a" [:q0 :q1] "b" [:q0]}
            :q1 {"a" [:q2] "b" [:q2]}
            :q2 {"a" [:q3] "b" [:q3]}
            :q3 {}})) # TODO

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  (make-nfa
    :alphabet "ab"
    :start :p0
    :accepting [:p2]
    :delta {:p0 {"a" [:p0 :p1] "b" [:p0]}
            :p1 {"b" [:p2]}
            :p2 {}})) # TODO

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star
  (make-nfa
    :alphabet "ab"
    :start :s0
    :accepting [:s1]
    :delta {:s0 {"a" [:s0] :eps [:s1]}
            :s1 {"b" [:s1]}})) # TODO (bonus)
(def a-plus-or-b-plus
  (make-nfa
    :alphabet "ab"
    :start :s
    :accepting [:a1 :b1]
    :delta {:s  {:eps [:a0 :b0]}
            :a0 {"a" [:a1]}
            :a1 {"a" [:a1]}
            :b0 {"b" [:b1]}
            :b1 {"b" [:b1]}})) # TODO (bonus)
