(deftemplate user-preference
   (slot genre (default none))
   (slot hate-genre (default none))
   (slot country (default none))
   (slot period (default any))
   (slot max-runtime (default any))
   (slot max-age (default any))
   (slot stage (default 0))
   (slot content-type (default any))
   (slot franchise (default any))
   (slot reviewer-preference (default any))
   (slot critics-important (default no)))

(deftemplate movie
   (slot id (type INTEGER))
   (slot title)
   (slot original-title)
   (slot year (type INTEGER))
   (slot genre)
   (slot country)
   (slot language)
   (slot runtime (type INTEGER))
   (slot kp-rating (type FLOAT))
   (slot kp-votes (type INTEGER))
   (slot age-rating (type INTEGER))
   (slot is-series)
   (slot is-adult)
   (slot awards-count (type INTEGER))
   (slot sequels-count (type INTEGER))
   (slot kp-top250)
   (slot imdb-rating (type FLOAT))
   (slot imdb-votes (type INTEGER))
   (slot rt-rating (type FLOAT))
   (slot rt-votes (type INTEGER))
   (slot imdb-top250)
   (slot rt-best250)
   (slot imdb-bottom100)
   (slot rt-worst100)
   (slot kp-worst250))

(deftemplate recommendation
   (slot movie-title)
   (slot score (type INTEGER))
   (slot reason))

(deftemplate movie-score
   (slot title)
   (slot total (type INTEGER))
   (multislot reasons))

(deftemplate explanation
   (slot rule-name)
   (slot condition))

(deftemplate result-printed)

(deffacts initial-user
   (user-preference (stage 0)))

(deffunction period-match (?period ?year)
   (if (eq ?period classic) then
       (< ?year 1990)
   else
       (if (eq ?period nineties) then
           (and (>= ?year 1990) (<= ?year 1999))
       else
           (if (eq ?period noughties) then
               (and (>= ?year 2000) (<= ?year 2009))
           else
               (if (eq ?period tens) then
                   (and (>= ?year 2010) (<= ?year 2019))
               else
                   (if (eq ?period recent) then
                       (>= ?year 2020)
                   else
                       FALSE))))))

; (defrule match-genre
;    (declare (salience 0))
;    (user-preference (genre ?g&:(neq ?g none)))
;    (movie (title ?t) (genre ?g))
;    =>
;    (assert (recommendation (movie-title ?t) (score 1) (reason "Совпадение по жанру")))
;    (assert (explanation (rule-name "match-genre") (condition (str-cat "Жанр " ?t " = " ?g)))))

(defrule match-country
   (declare (salience 0))
   (user-preference (country ?c&:(neq ?c none)))
   (movie (title ?t) (country ?c))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Совпадение по стране")))
   (assert (explanation (rule-name "match-country") (condition (str-cat "Страна " ?t " = " ?c)))))

(defrule match-period
   (declare (salience 0))
   (user-preference (period ?p&:(neq ?p any)))
   (movie (title ?t) (year ?y))
   (test (period-match ?p ?y))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Совпадение по периоду")))
   (assert (explanation (rule-name "match-period") (condition (str-cat "Период " ?t " = " ?p)))))

; (defrule mismatch-genre
;    (declare (salience 0))
;    (user-preference (genre ?g&:(neq ?g none)))
;    (movie (title ?t) (genre ?mg&:(neq ?mg ?g)))
;    =>
;    (assert (recommendation
;       (movie-title ?t)
;       (score -1)
;       (reason "Несовпадение по жанру")))
;    (assert (explanation
;       (rule-name "mismatch-genre")
;       (condition (str-cat "Жанр фильма " ?t " не совпадает с выбранным жанром " ?g))))
; )

(defrule mismatch-country
   (declare (salience 0))
   (user-preference (country ?c&:(neq ?c none)))
   (movie (title ?t) (country ?mc&:(neq ?mc ?c)))
   =>
   (assert (recommendation
      (movie-title ?t)
      (score -1)
      (reason "Несовпадение по стране")))
   (assert (explanation
      (rule-name "mismatch-country")
      (condition (str-cat "Страна фильма " ?t " не совпадает с выбранной страной " ?c))))
)

(defrule mismatch-period
   (declare (salience 0))
   (user-preference (period ?p&:(neq ?p any)))
   (movie (title ?t) (year ?y))
   (test (not (period-match ?p ?y)))
   =>
   (assert (recommendation
      (movie-title ?t)
      (score -1)
      (reason "Несовпадение по периоду")))
   (assert (explanation
      (rule-name "mismatch-period")
      (condition (str-cat "Год выпуска фильма " ?t " не соответствует выбранному периоду " ?p))))
)

(defrule exclude-by-genre
   (declare (salience 0))
   (user-preference (stage 6) (genre ?g&:(neq ?g none)))
   (movie (title ?t) (genre ?mg&:(neq ?mg ?g)))
   =>
   (assert (recommendation
      (movie-title ?t)
      (score -100)
      (reason "Исключён: Несоответствие жанра")))
)

(defrule exclude-by-age
   (declare (salience 0))
   (user-preference (stage 6) (max-age ?max&:(neq ?max any)))
   (movie (title ?t) (age-rating ?a&:(> ?a ?max)))
   =>
   (assert (recommendation (movie-title ?t) (score -100)
                           (reason "Исключён: возрастной рейтинг выше допустимого"))))

(defrule exclude-by-runtime
   (declare (salience 0))
   (user-preference (stage 6) (max-runtime ?max&:(neq ?max any)))
   (movie (title ?t) (runtime ?r&:(> ?r ?max)))
   =>
   (assert (recommendation (movie-title ?t) (score -100)
                           (reason "Исключён: длительность выше допустимой"))))

(defrule bonus-kp-top250
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-top250 TRUE))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Топ-250 Кинопоиска")))
   (assert (explanation (rule-name "bonus-kp-top250")
                        (condition (str-cat "Топ-250 Кинопоиска: " ?t)))))

(defrule bonus-high-kp
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-rating ?r&:(>= ?r 8.5)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Высокий рейтинг Кинопоиска (>=8.5)")))
   (assert (explanation (rule-name "bonus-high-kp")
                        (condition (str-cat "Высокий рейтинг (>=8.5): " ?t)))))

(defrule bonus-popular
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-votes ?v&:(>= ?v 500000)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Популярный фильм (>=500k оценок)")))
   (assert (explanation (rule-name "bonus-popular")
                        (condition (str-cat "Популярный фильм: " ?t)))))

(defrule bonus-awarded
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (awards-count ?a&:(>= ?a 5)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Много наград (>=5)")))
   (assert (explanation (rule-name "bonus-awarded")
                        (condition (str-cat "Много наград (>=5): " ?t)))))

(defrule penalty-low-kp
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-rating ?r&:(< ?r 6.0)))
   =>
   (assert (recommendation (movie-title ?t) (score -1) (reason "Низкий рейтинг (<6.0)")))
   (assert (explanation (rule-name "penalty-low-kp")
                        (condition (str-cat "Низкий рейтинг (<6.0): " ?t)))))

(defrule bonus-high-imdb
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (imdb-rating ?r&:(>= ?r 8.0)))
   =>
   (assert (recommendation (movie-title ?t) (score 1)
                           (reason "Высокий рейтинг IMDb (>=8.0)")))
   (assert (explanation (rule-name "bonus-high-imdb")
                        (condition (str-cat "Высокий рейтинг IMDb (>=8.0): " ?t)))))

(defrule penalty-low-imdb
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (imdb-rating ?r&:(< ?r 6.0)))
   =>
   (assert (recommendation (movie-title ?t) (score -1)
                           (reason "Низкий рейтинг IMDb (<6.0)")))
   (assert (explanation (rule-name "penalty-low-imdb")
                        (condition (str-cat "Низкий рейтинг IMDb (<6.0): " ?t)))))

(defrule bonus-popular-imdb
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (imdb-votes ?v&:(>= ?v 500000)))
   =>
   (assert (recommendation (movie-title ?t) (score 1)
                           (reason "Популярный фильм на IMDb (>=500k оценок)")))
   (assert (explanation (rule-name "bonus-popular-imdb")
                        (condition (str-cat "Популярный фильм IMDb: " ?t)))))

(defrule penalty-unpopular-imdb
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (imdb-votes ?v&:(< ?v 10000)))
   =>
   (assert (recommendation (movie-title ?t) (score -1)
                           (reason "Непопулярный фильм на IMDb (<10000 оценок)")))
   (assert (explanation (rule-name "penalty-unpopular-imdb")
                        (condition (str-cat "Непопулярный фильм IMDb: " ?t)))))

(defrule bonus-high-rt
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (rt-rating ?r&:(>= ?r 85.0)))
   =>
   (assert (recommendation (movie-title ?t) (score 1)
                           (reason "Высокий рейтинг Rotten Tomatoes (>=85%)")))
   (assert (explanation (rule-name "bonus-high-rt")
                        (condition (str-cat "Высокий рейтинг RT (>=85%): " ?t)))))

(defrule penalty-low-rt
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (rt-rating ?r&:(< ?r 60.0)))
   =>
   (assert (recommendation (movie-title ?t) (score -1)
                           (reason "Низкий рейтинг Rotten Tomatoes (<60%)")))
   (assert (explanation (rule-name "penalty-low-rt")
                        (condition (str-cat "Низкий рейтинг RT (<60%): " ?t)))))

(defrule bonus-popular-rt
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (rt-votes ?v&:(>= ?v 500)))
   =>
   (assert (recommendation (movie-title ?t) (score 1)
                           (reason "Популярный фильм на Rotten Tomatoes (>=500 оценок)")))
   (assert (explanation (rule-name "bonus-popular-rt")
                        (condition (str-cat "Популярный фильм RT: " ?t)))))

(defrule penalty-unpopular-rt
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (rt-votes ?v&:(< ?v 100)))
   =>
   (assert (recommendation (movie-title ?t) (score -1)
                           (reason "Непопулярный фильм на Rotten Tomatoes (<100 оценок)")))
   (assert (explanation (rule-name "penalty-unpopular-rt")
                        (condition (str-cat "Непопулярный фильм RT: " ?t)))))

(defrule aggregate-init
   (declare (salience -5))
   ?rec <- (recommendation (movie-title ?t) (score ?s) (reason ?r))
   (not (movie-score (title ?t)))
   =>
   (retract ?rec)
   (assert (movie-score (title ?t) (total ?s) (reasons ?r))))

(defrule aggregate-add
   (declare (salience -5))
   ?rec <- (recommendation (movie-title ?t) (score ?s) (reason ?r))
   ?ms <- (movie-score (title ?t) (total ?total) (reasons $?reasons))
   =>
   (retract ?rec)
   (modify ?ms (total (+ ?total ?s)) (reasons $?reasons ?r)))

(defrule print-best-movie
   (declare (salience -10))
   (not (result-printed))
   (movie-score (title ?t) (total ?s) (reasons $?r))
   (not (movie-score (title ?t2) (total ?s2&:(> ?s2 ?s))))
   =>
   (assert (result-printed))
   (printout t "==========================================" crlf)
   (printout t "РЕКОМЕНДАЦИЯ: " ?t crlf)
   (printout t "Общий балл: " ?s crlf)
   (printout t "Причины:" crlf)
   (foreach ?reason ?r (printout t "  - " ?reason crlf))
   (printout t "==========================================" crlf))

(defrule print-runner-up
   (declare (salience -11))
   (not (runner-up-printed))
   (movie-score (title ?t1) (total ?s1) (reasons $?r1))
   (movie-score (title ?t2) (total ?s2&:(< ?s2 ?s1)) (reasons $?r2))
   (not (movie-score (title ?t3) (total ?s3&:(> ?s3 ?s2))))
   =>
   (assert (runner-up-printed))
   (printout t ">>> Также стоит рассмотреть: " ?t2 " (балл " ?s2 ")" crlf))

(defrule display-explanation
   (declare (salience -100))
   (explanation (rule-name ?rn) (condition ?c))
   =>
   (printout t "[EXPLAIN] " ?rn ": " ?c crlf))

(defrule no-preferences
   (declare (salience 30))
   ?up <- (user-preference (genre none) (country none) (period any)
                    (max-runtime any) (max-age any) (stage 6))
   =>
   (printout t "[!] Вы не задали предпочтений. Укажите хотя бы один критерий." crlf)
   (modify ?up (genre none) (country none) (period any)
               (max-runtime any) (max-age any) (stage 0)))

(defrule score-movie-type
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (content-type movie))
   (movie (title ?title) (is-series FALSE))
   (not (recommendation
      (movie-title ?title) (reason "Соответствие предпочтению полнометражного фильма")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Соответствие предпочтению полнометражного фильма"))))

(defrule score-series-type
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (content-type series))
   (movie (title ?title) (is-series TRUE))
   (not (recommendation
      (movie-title ?title) (reason "Соответствие предпочтению сериалов")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Соответствие предпочтению сериалов"))))

(defrule score-standalone
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (franchise standalone))
   (movie (title ?title) (sequels-count 0))
   (not (recommendation
      (movie-title ?title)
      (reason "Фильм не имеет продолжений")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Фильм не имеет продолжений")))
)

(defrule score-franchise
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (franchise franchise))
   (movie (title ?title) (sequels-count ?count&:(> ?count 0)))
   (not (recommendation
      (movie-title ?title)
      (reason "Фильм является частью франшизы или имеет продолжения")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Фильм является частью франшизы или имеет продолжения")))
)

(defrule score-all-platforms-consensus
   (recommendation (movie-title ?title) (score ?s))
   (movie
      (title ?title)
      (kp-rating ?kp&:(>= ?kp 8.0))
      (imdb-rating ?imdb&:(>= ?imdb 8.0))
      (rt-rating ?rt&:(>= ?rt 90.0)))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 8)
      (reason "Высокие оценки на всех трёх рейтинговых площадках")))
)

(defrule penalty-critics-lower-russian
   (recommendation (movie-title ?title) (score ?s))
   (user-preference
      (reviewer-preference russian)
      (critics-important yes))
   (movie
      (title ?title)
      (kp-rating ?kp)
      (rt-rating ?rt&:(>= (- ?kp (/ ?rt 10.0)) 2.0)))
   (not (recommendation
      (movie-title ?title)
      (reason "Критики оценивают фильм значительно ниже российских зрителей")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -4)
      (reason "Критики оценивают фильм значительно ниже российских зрителей")))
)

(defrule penalty-critics-lower-foreign
   (recommendation (movie-title ?title) (score ?s))
   (user-preference
      (reviewer-preference foreign)
      (critics-important yes))
   (movie
      (title ?title)
      (imdb-rating ?imdb)
      (rt-rating ?rt&:(>= (- ?imdb (/ ?rt 10.0)) 2.0)))
   (not (recommendation
      (movie-title ?title)
      (reason "Критики оценивают фильм значительно ниже зарубежных зрителей")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -4)
      (reason "Критики оценивают фильм значительно ниже зарубежных зрителей")))
)

(defrule penalty-russian-rating-lower
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (reviewer-preference russian))
   (movie
      (title ?title)
      (kp-rating ?kp)
      (imdb-rating ?imdb&:(<= (+ ?kp 2.0) ?imdb)))
   (not (recommendation
      (movie-title ?title)
      (reason "Российские зрители оценивают фильм значительно ниже зарубежных")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -5)
      (reason "Российские зрители оценивают фильм значительно ниже зарубежных")))
)

(defrule penalty-foreign-rating-lower
   (recommendation (movie-title ?title) (score ?s))
   (user-preference (reviewer-preference foreign))
   (movie
      (title ?title)
      (kp-rating ?kp)
      (imdb-rating ?imdb&:(<= (+ ?imdb 2.0) ?kp)))
   (not (recommendation
      (movie-title ?title)
      (reason "Зарубежные зрители оценивают фильм значительно ниже российских")))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -5)
      (reason "Зарубежные зрители оценивают фильм значительно ниже российских")))
)

(defrule penalty-low-votes-all-platforms
   (movie (title ?title)
          (kp-votes ?kpv&:(< ?kpv 10000))
          (imdb-votes ?iv&:(< ?iv 10000))
          (rt-votes ?rv&:(< ?rv 100)))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -3)
      (reason "Мало оценок на всех трёх площадках"))))

(defrule bonus-imdb-top250
   (declare (salience 0))
   (movie
      (title ?title)
      (imdb-top250 TRUE))
   (not (applied ?title "bonus-imdb-top250"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 10)
      (reason "Фильм входит в IMDb Top 250")))
)

(defrule bonus-rt-best250
   (declare (salience 0))
   (movie
      (title ?title)
      (rt-best250 TRUE))
   (not (applied ?title "bonus-rt-best250"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 8)
      (reason "Фильм входит в первые 250 позиций списка Rotten Tomatoes Best Movies")))
)

(defrule penalty-imdb-bottom100
   (declare (salience 0))
   (movie
      (title ?title)
      (imdb-bottom100 TRUE))
   (not (applied ?title "penalty-imdb-bottom100"))
   =>
   (assert (applied ?title "penalty-imdb-bottom100"))
   (assert (recommendation
      (movie-title ?title)
      (score -25)
      (reason "Фильм входит в IMDb Bottom 100")))
)

(defrule penalty-rt-worst100
   (declare (salience 0))
   (movie
      (title ?title)
      (rt-worst100 TRUE))
   (not (applied ?title "penalty-rt-worst100"))
   =>
   (assert (applied ?title "penalty-rt-worst100"))
   (assert (recommendation
      (movie-title ?title)
      (score -25)
      (reason "Фильм входит в Rotten Tomatoes 100 Worst Movies")))
)

(defrule penalty-kp-worst250
   (declare (salience 0))
   (movie (title ?title) (kp-worst250 TRUE))
   (not (applied ?title "penalty-kp-worst250"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -25)
      (reason "Фильм входит в антирейтинг Кинопоиска")))
)

(defrule penalty-all-antiratings
   (declare (salience 0))
   (movie
      (title ?title)
      (kp-worst250 TRUE)
      (imdb-bottom100 TRUE)
      (rt-worst100 TRUE))
   (not (applied ?title "penalty-all-antiratings"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score -50)
      (reason "Фильм одновременно входит во все три антирейтинга")))
)

(defrule bonus-very-high-kp
   (declare (salience 0))
   (movie
      (title ?title)
      (kp-rating ?rating&:(>= ?rating 8.5)))
   (not (applied ?title "bonus-very-high-kp"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Исключительно высокая оценка на Кинопоиске (8.5 и выше)")))
)

(defrule bonus-very-high-imdb
   (declare (salience 0))
   (movie
      (title ?title)
      (imdb-rating ?rating&:(>= ?rating 8.5)))
   (not (applied ?title "bonus-very-high-imdb"))
   =>
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Исключительно высокая оценка на IMDb (8.5 и выше)")))
)

(defrule bonus-very-high-rt
   (declare (salience 0))
   (movie
      (title ?title)
      (rt-rating ?rating&:(>= ?rating 95.0)))
   (not (applied ?title "bonus-very-high-rt"))
   =>
   (assert (applied ?title "bonus-very-high-rt"))
   (assert (recommendation
      (movie-title ?title)
      (score 5)
      (reason "Исключительно высокая оценка критиков на Rotten Tomatoes (95% и выше)")))
)

(defrule penalty-very-low-kp
   (declare (salience 0))
   (movie
      (title ?title)
      (kp-rating ?rating&:(< ?rating 4.0)))
   (not (applied ?title "penalty-very-low-kp"))
   =>
   (assert (applied ?title "penalty-very-low-kp"))
   (assert (recommendation
      (movie-title ?title)
      (score -5)
      (reason "Очень низкая оценка на Кинопоиске (ниже 4.0)")))
)

(defrule penalty-very-low-imdb
   (declare (salience 0))
   (movie
      (title ?title)
      (imdb-rating ?rating&:(< ?rating 4.0)))
   (not (applied ?title "penalty-very-low-imdb"))
   =>
   (assert (applied ?title "penalty-very-low-imdb"))
   (assert (recommendation
      (movie-title ?title)
      (score -5)
      (reason "Очень низкая оценка на IMDb (ниже 4.0)")))
)

(defrule penalty-very-low-rt
   (declare (salience 0))
   (movie
      (title ?title)
      (rt-rating ?rating&:(< ?rating 20.0)))
   (not (applied ?title "penalty-very-low-rt"))
   =>
   (assert (applied ?title "penalty-very-low-rt"))
   (assert (recommendation
      (movie-title ?title)
      (score -5)
      (reason "Очень низкая оценка критиков на Rotten Tomatoes (ниже 20%)")))
)