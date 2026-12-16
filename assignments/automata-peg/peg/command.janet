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
      :keyword (* (+ "due" "at" "for") :eow)
      :word (* (! (+ "#" :keyword)) (some (if-not (set " \"") 1)))
      :bare (<- (* :word (any (* :S :word))))
      :escape (+ (* "\\\"" (constant "\"")) (* "\\\\" (constant "\\")))
      :quoted (* "\"" (% (some (+ :escape (<- (if-not (set "\"\\") 1))))) "\"" :eow)
      :title (* (constant :title) (+ :quoted :bare))
      :month (+ (* "0" (range "19")) (* "1" (range "02")))
      :day (+ (* "0" (range "19")) (* (range "12") :d) (* "3" (range "01")))
      :calendar (/ (* (constant :year) (number (4 :d)) "-" (constant :month) (number :month)
                      "-" (constant :day) (number :day)) ,struct)
      :due (* :S "due" :S (constant :date) :calendar :eow (? :time))
      :minutes (+ (/ (* (number :d+) "h" (number :d+) "m") ,|(+ (* 60 $0) $1))
                  (/ (* (number :d+) "h") ,|(* 60 $))
                  (* (number :d+) "m"))
      :for (* :S "for" :S (constant :duration) :minutes :eow)
      :id (* (constant :id) (number (* (range "19") (any :d))) :eow)
      :range (* (constant :range) (/ (<- (+ "today" "week" "all")) ,keyword) :eow)
      :add (* "add" (constant :command) (constant :add) :S :title :tags (? :due) (? :for))
      :start (* "start" (constant :command) (constant :start) :S :title :tags (? :time))
      :stop (* "stop" (constant :command) (constant :stop) :eow (? :time))
      :done (* "done" (constant :command) (constant :done) :S :id)
      :list (* "list" (constant :command) (constant :list) :eow (? (* :S :range)) :tags)
      :command (+ :add :start :stop :done :list)
      :main (/ (* :_ :command :_ -1) ,struct)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
