# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn- make-dfa
  [&named states alphabet start accepting delta]
  {:states (tuple ;states)
   :alphabet alphabet
   :start start
   :accepting (struct ;(mapcat |[$ true] accepting))
   :delta (struct
            ;(mapcat (fn [[state row]]
                       [state (struct ;(mapcat (fn [[sym target]] [(in sym 0) target])
                                               (pairs row)))])
                     (pairs delta)))})

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (def {:alphabet sigma :start q0 :accepting F :delta delta} dfa)
  (var state q0)
  (each byte input
    (set state (if (index-of byte sigma)
                 (get-in delta [state byte])
                 nil))
    (when (nil? state) (break)))
  (truthy? (get F state)))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (def {:states Q :alphabet sigma :delta delta} dfa)
  (truthy? (all (fn [q] (all |(get-in delta [q $]) sigma)) Q)))

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  (make-dfa
    :states [:even :odd]
    :alphabet "ab"
    :start :even
    :accepting [:even]
    :delta {:even {"a" :odd  "b" :even}
            :odd  {"a" :even "b" :odd}})) # TODO

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  (make-dfa
    :states [:r0 :r1 :r2]
    :alphabet "01"
    :start :r0
    :accepting [:r0]
    :delta {:r0 {"0" :r0 "1" :r1}
            :r1 {"0" :r2 "1" :r0}
            :r2 {"0" :r1 "1" :r2}})) # TODO

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  (make-dfa
    :states [:none :a :ab]
    :alphabet "ab"
    :start :none
    :accepting [:ab]
    :delta {:none {"a" :a "b" :none}
            :a    {"a" :a "b" :ab}
            :ab   {"a" :a "b" :none}})) # TODO

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  (make-dfa
    :states [:start :a :ab]
    :alphabet "ab"
    :start :start
    :accepting [:ab]
    :delta {:start {"a" :a}
            :a     {"b" :ab}
            :ab    {}})) # TODO
