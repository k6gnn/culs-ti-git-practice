# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      # TODO: the other rules from the spec.
      :eow (+ (> 0 " ") -1)
      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :eow)
      :tags (* (constant :tags) (group (any (* :S :tag))))
      :hour (+ (* (range "01") :d) (* "2" (range "03")))
      :minute (* (range "05") :d)
      :clock (/ (* (constant :hour) (number :hour) ":" (constant :minute) (number :minute)) ,struct)
      :time (* :S "at" :S (constant :time) :clock :eow)
      :id (* (constant :id) (number (* (range "19") (any :d))) :eow)
      :range (* (constant :range) (/ (<- (+ "today" "week" "all")) ,keyword) :eow)
      :stop (* "stop" (constant :command) (constant :stop) :eow (? :time))
      :done (* "done" (constant :command) (constant :done) :S :id)
      :list (* "list" (constant :command) (constant :list) :eow (? (* :S :range)) :tags)
      :command (+ :stop :done :list)
      :main (/ (* :_ :command :_ -1) ,struct)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
