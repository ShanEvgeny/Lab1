
(deftemplate user-preference
   (slot genre (default none))
   (slot country (default none))
   (slot period (default any))
   (slot max-runtime (default any))
   (slot max-age (default any))
   (slot stage (default 0)))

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
   (slot kp-top250))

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


(deffacts movie-database
   (movie (id 1) (title "Побег из Шоушенка") (original-title "The Shawshank Redemption")
          (year 1994) (genre drama) (country USA) (language English) (runtime 142)
          (kp-rating 9.1) (kp-votes 1000000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 7) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 2) (title "Крёстный отец") (original-title "The Godfather")
          (year 1972) (genre crime) (country USA) (language English) (runtime 175)
          (kp-rating 8.7) (kp-votes 500000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 9) (sequels-count 2) (kp-top250 TRUE))
   (movie (id 3) (title "Тёмный рыцарь") (original-title "The Dark Knight")
          (year 2008) (genre action) (country USA) (language English) (runtime 152)
          (kp-rating 8.5) (kp-votes 800000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 8) (sequels-count 1) (kp-top250 TRUE))
   (movie (id 4) (title "Форрест Гамп") (original-title "Forrest Gump")
          (year 1994) (genre drama) (country USA) (language English) (runtime 142)
          (kp-rating 8.9) (kp-votes 700000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 6) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 5) (title "Начало") (original-title "Inception")
          (year 2010) (genre sci-fi) (country USA) (language English) (runtime 148)
          (kp-rating 8.7) (kp-votes 900000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 4) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 6) (title "Интерстеллар") (original-title "Interstellar")
          (year 2014) (genre sci-fi) (country USA) (language English) (runtime 169)
          (kp-rating 8.6) (kp-votes 800000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 5) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 7) (title "Матрица") (original-title "The Matrix")
          (year 1999) (genre sci-fi) (country USA) (language English) (runtime 136)
          (kp-rating 8.5) (kp-votes 600000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 4) (sequels-count 3) (kp-top250 TRUE))
   (movie (id 8) (title "1+1") (original-title "Intouchables")
          (year 2011) (genre comedy) (country France) (language French) (runtime 112)
          (kp-rating 8.8) (kp-votes 700000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 3) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 9) (title "Паразиты") (original-title "Gisaengchung")
          (year 2019) (genre thriller) (country South-Korea) (language Korean) (runtime 132)
          (kp-rating 8.0) (kp-votes 300000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 6) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 10) (title "Унесённые призраками") (original-title "Sen to Chihiro no Kamikakushi")
          (year 2001) (genre animation) (country Japan) (language Japanese) (runtime 125)
          (kp-rating 8.5) (kp-votes 300000) (age-rating 6) (is-series FALSE) (is-adult FALSE)
          (awards-count 7) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 11) (title "Список Шиндлера") (original-title "Schindler's List")
          (year 1993) (genre drama) (country USA) (language English) (runtime 195)
          (kp-rating 8.9) (kp-votes 500000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 10) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 12) (title "Джокер") (original-title "Joker")
          (year 2019) (genre drama) (country USA) (language English) (runtime 122)
          (kp-rating 8.0) (kp-votes 500000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 5) (sequels-count 1) (kp-top250 FALSE))
   (movie (id 13) (title "Дюна") (original-title "Dune")
          (year 2021) (genre sci-fi) (country USA) (language English) (runtime 155)
          (kp-rating 7.8) (kp-votes 400000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 6) (sequels-count 1) (kp-top250 FALSE))
   (movie (id 14) (title "Очень странные дела") (original-title "Stranger Things")
          (year 2016) (genre sci-fi) (country USA) (language English) (runtime 55)
          (kp-rating 8.4) (kp-votes 400000) (age-rating 16) (is-series TRUE) (is-adult FALSE)
          (awards-count 8) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 15) (title "Игра престолов") (original-title "Game of Thrones")
          (year 2011) (genre fantasy) (country USA) (language English) (runtime 57)
          (kp-rating 8.9) (kp-votes 700000) (age-rating 18) (is-series TRUE) (is-adult FALSE)
          (awards-count 15) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 16) (title "Чужой") (original-title "Alien")
          (year 1979) (genre horror) (country UK) (language English) (runtime 117)
          (kp-rating 8.0) (kp-votes 200000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 2) (sequels-count 6) (kp-top250 FALSE))
   (movie (id 17) (title "Гладиатор") (original-title "Gladiator")
          (year 2000) (genre action) (country USA) (language English) (runtime 155)
          (kp-rating 8.6) (kp-votes 500000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 5) (sequels-count 1) (kp-top250 TRUE))
   (movie (id 18) (title "Амели") (original-title "Le Fabuleux Destin d'Amelie Poulain")
          (year 2001) (genre comedy) (country France) (language French) (runtime 122)
          (kp-rating 8.0) (kp-votes 200000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 4) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 19) (title "Король Лев") (original-title "The Lion King")
          (year 1994) (genre animation) (country USA) (language English) (runtime 88)
          (kp-rating 8.8) (kp-votes 400000) (age-rating 6) (is-series FALSE) (is-adult FALSE)
          (awards-count 4) (sequels-count 2) (kp-top250 TRUE))
   (movie (id 20) (title "Безумный Макс: Дорога ярости") (original-title "Mad Max: Fury Road")
          (year 2015) (genre action) (country Australia) (language English) (runtime 120)
          (kp-rating 7.8) (kp-votes 250000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 6) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 21) (title "Титаник") (original-title "Titanic")
          (year 1997) (genre romance) (country USA) (language English) (runtime 194)
          (kp-rating 8.4) (kp-votes 600000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 11) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 22) (title "Ла-Ла Ленд") (original-title "La La Land")
          (year 2016) (genre musical) (country USA) (language English) (runtime 128)
          (kp-rating 8.3) (kp-votes 500000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 6) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 23) (title "Гарри Поттер и философский камень") (original-title "Harry Potter and the Sorcerer's Stone")
          (year 2001) (genre fantasy) (country UK) (language English) (runtime 152)
          (kp-rating 8.3) (kp-votes 700000) (age-rating 12) (is-series FALSE) (is-adult FALSE)
          (awards-count 3) (sequels-count 7) (kp-top250 TRUE))
   (movie (id 24) (title "Один дома") (original-title "Home Alone")
          (year 1990) (genre comedy) (country USA) (language English) (runtime 103)
          (kp-rating 8.3) (kp-votes 500000) (age-rating 6) (is-series FALSE) (is-adult FALSE)
          (awards-count 2) (sequels-count 4) (kp-top250 TRUE))
   (movie (id 25) (title "Бойцовский клуб") (original-title "Fight Club")
          (year 1999) (genre thriller) (country USA) (language English) (runtime 139)
          (kp-rating 8.7) (kp-votes 800000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 1) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 26) (title "Прочь") (original-title "Get Out")
          (year 2017) (genre horror) (country USA) (language English) (runtime 104)
          (kp-rating 7.7) (kp-votes 300000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 1) (sequels-count 0) (kp-top250 FALSE))
   (movie (id 27) (title "Оппенгеймер") (original-title "Oppenheimer")
          (year 2023) (genre drama) (country USA) (language English) (runtime 180)
          (kp-rating 8.1) (kp-votes 400000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 7) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 28) (title "Мстители: Финал") (original-title "Avengers: Endgame")
          (year 2019) (genre action) (country USA) (language English) (runtime 181)
          (kp-rating 8.0) (kp-votes 600000) (age-rating 16) (is-series FALSE) (is-adult FALSE)
          (awards-count 3) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 29) (title "Твоё имя") (original-title "Kimi no na wa.")
          (year 2016) (genre animation) (country Japan) (language Japanese) (runtime 106)
          (kp-rating 8.4) (kp-votes 400000) (age-rating 6) (is-series FALSE) (is-adult FALSE)
          (awards-count 2) (sequels-count 0) (kp-top250 TRUE))
   (movie (id 30) (title "Молчание ягнят") (original-title "The Silence of the Lambs")
          (year 1991) (genre thriller) (country USA) (language English) (runtime 118)
          (kp-rating 8.3) (kp-votes 400000) (age-rating 18) (is-series FALSE) (is-adult FALSE)
          (awards-count 5) (sequels-count 1) (kp-top250 TRUE))
   (movie (id 31) (title "Гравити Фолз") (original-title "Gravity Falls")
          (year 2012) (genre animation) (country USA) (language English) (runtime 23)
          (kp-rating 8.9) (kp-votes 300000) (age-rating 6) (is-series TRUE) (is-adult FALSE)
          (awards-count 2) (sequels-count 0) (kp-top250 TRUE))
)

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

(deffunction valid-genre (?g)
   (member$ ?g (create$ none drama crime action sci-fi comedy
                       thriller animation fantasy horror romance musical)))

(deffunction valid-country (?c)
   (member$ ?c (create$ none USA France Japan South-Korea UK Australia)))

(deffunction valid-period (?p)
   (member$ ?p (create$ any classic nineties noughties tens recent)))

(deffunction valid-max-runtime (?r)
   (or (eq ?r any)
       (and (integerp ?r) (member$ ?r (create$ 100 130 160 200)))))

(deffunction valid-max-age (?a)
   (or (eq ?a any)
       (and (integerp ?a) (member$ ?a (create$ 6 12 16 18)))))

(defrule match-genre
   (declare (salience 0))
   (user-preference (genre ?g&:(neq ?g none)))
   (movie (title ?t) (genre ?g))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Совпадение по жанру")))
   (assert (explanation (rule-name "match-genre") (condition (str-cat "Жанр " ?t " = " ?g)))))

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

(defrule bonus-very-high-kp
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-rating ?r&:(>= ?r 8.8)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Очень высокий рейтинг (>=8.8)")))
   (assert (explanation (rule-name "bonus-very-high-kp")
                        (condition (str-cat "Очень высокий рейтинг (>=8.8): " ?t)))))

(defrule bonus-popular
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-votes ?v&:(>= ?v 500000)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Популярный фильм (>=500k оценок)")))
   (assert (explanation (rule-name "bonus-popular")
                        (condition (str-cat "Популярный фильм: " ?t)))))

(defrule bonus-very-popular
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-votes ?v&:(>= ?v 700000)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Очень популярный (>=700k оценок)")))
   (assert (explanation (rule-name "bonus-very-popular")
                        (condition (str-cat "Очень популярный фильм: " ?t)))))

(defrule bonus-awarded
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (awards-count ?a&:(>= ?a 5)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Много наград (>=5)")))
   (assert (explanation (rule-name "bonus-awarded")
                        (condition (str-cat "Много наград (>=5): " ?t)))))

(defrule bonus-multi-awarded
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (awards-count ?a&:(>= ?a 8)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Очень много наград (>=8)")))
   (assert (explanation (rule-name "bonus-multi-awarded")
                        (condition (str-cat "Очень много наград (>=8): " ?t)))))

(defrule penalty-low-kp
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (kp-rating ?r&:(< ?r 8.0)))
   =>
   (assert (recommendation (movie-title ?t) (score -1) (reason "Низкий рейтинг (<8.0)")))
   (assert (explanation (rule-name "penalty-low-kp")
                        (condition (str-cat "Низкий рейтинг (<8.0): " ?t)))))

(defrule bonus-franchise
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (sequels-count ?q&:(> ?q 0)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Есть продолжения")))
   (assert (explanation (rule-name "bonus-franchise")
                        (condition (str-cat "Есть продолжения: " ?t)))))

(defrule bonus-modern
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (year ?y&:(>= ?y 2015)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Свежий фильм (>=2015)")))
   (assert (explanation (rule-name "bonus-modern")
                        (condition (str-cat "Свежий фильм (>=2015): " ?t)))))

(defrule bonus-short-movie
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (runtime ?r&:(<= ?r 100)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Короткий фильм (<=100 мин)")))
   (assert (explanation (rule-name "bonus-short-movie")
                        (condition (str-cat "Короткий фильм (<=100 мин): " ?t)))))

(defrule bonus-epic-runtime
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (runtime ?r&:(>= ?r 150)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Эпическая длительность (>=150 мин)")))
   (assert (explanation (rule-name "bonus-epic-runtime")
                        (condition (str-cat "Эпическая длительность (>=150 мин): " ?t)))))

(defrule bonus-classic-film
   (recommendation (movie-title ?t) (score ?s))
   (movie (title ?t) (year ?y&:(< ?y 1990)))
   =>
   (assert (recommendation (movie-title ?t) (score 1) (reason "Классика кино (<1990)")))
   (assert (explanation (rule-name "bonus-classic-film")
                        (condition (str-cat "Классика кино (<1990): " ?t)))))

(defrule combo-drama-nineties
   (user-preference (genre drama) (period nineties))
   (movie (title ?t) (genre drama) (year ?y&:(and (>= ?y 1990) (<= ?y 1999))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: драма 90-х")))
   (assert (explanation (rule-name "combo-drama-nineties")
                        (condition (str-cat "Драма 90-х: " ?t)))))

(defrule combo-sci-fi-tens
   (user-preference (genre sci-fi) (period tens))
   (movie (title ?t) (genre sci-fi) (year ?y&:(and (>= ?y 2010) (<= ?y 2019))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: фантастика 2010-х")))
   (assert (explanation (rule-name "combo-sci-fi-tens")
                        (condition (str-cat "Фантастика 2010-х: " ?t)))))

(defrule combo-action-noughties
   (user-preference (genre action) (period noughties))
   (movie (title ?t) (genre action) (year ?y&:(and (>= ?y 2000) (<= ?y 2009))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: боевик 2000-х")))
   (assert (explanation (rule-name "combo-action-noughties")
                        (condition (str-cat "Боевик 2000-х: " ?t)))))

(defrule combo-animation-nineties
   (user-preference (genre animation) (period nineties))
   (movie (title ?t) (genre animation) (year ?y&:(and (>= ?y 1990) (<= ?y 1999))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: анимация 90-х")))
   (assert (explanation (rule-name "combo-animation-nineties")
                        (condition (str-cat "Анимация 90-х: " ?t)))))

(defrule combo-crime-classic
   (user-preference (genre crime) (period classic))
   (movie (title ?t) (genre crime) (year ?y&:(< ?y 1990)))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: криминальная классика")))
   (assert (explanation (rule-name "combo-crime-classic")
                        (condition (str-cat "Криминальная классика: " ?t)))))

(defrule combo-horror-classic
   (user-preference (genre horror) (period classic))
   (movie (title ?t) (genre horror) (year ?y&:(< ?y 1990)))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: классический хоррор")))
   (assert (explanation (rule-name "combo-horror-classic")
                        (condition (str-cat "Классический хоррор: " ?t)))))

(defrule combo-thriller-tens
   (user-preference (genre thriller) (period tens))
   (movie (title ?t) (genre thriller) (year ?y&:(and (>= ?y 2010) (<= ?y 2019))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: триллер 2010-х")))
   (assert (explanation (rule-name "combo-thriller-tens")
                        (condition (str-cat "Триллер 2010-х: " ?t)))))

(defrule combo-comedy-france
   (user-preference (genre comedy) (country France))
   (movie (title ?t) (genre comedy) (country France))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: французская комедия")))
   (assert (explanation (rule-name "combo-comedy-france")
                        (condition (str-cat "Французская комедия: " ?t)))))

(defrule combo-action-tens
   (user-preference (genre action) (period tens))
   (movie (title ?t) (genre action) (year ?y&:(and (>= ?y 2010) (<= ?y 2019))))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: боевик 2010-х")))
   (assert (explanation (rule-name "combo-action-tens")
                        (condition (str-cat "Боевик 2010-х: " ?t)))))

(defrule combo-sci-fi-recent
   (user-preference (genre sci-fi) (period recent))
   (movie (title ?t) (genre sci-fi) (year ?y&:(>= ?y 2020)))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: свежая фантастика (2020+)")))
   (assert (explanation (rule-name "combo-sci-fi-recent")
                        (condition (str-cat "Свежая фантастика (2020+): " ?t)))))

(defrule combo-sci-fi-usa
   (user-preference (genre sci-fi) (country USA))
   (movie (title ?t) (genre sci-fi) (country USA))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: американская фантастика")))
   (assert (explanation (rule-name "combo-sci-fi-usa")
                        (condition (str-cat "Американская фантастика: " ?t)))))

(defrule combo-animation-japan
   (user-preference (genre animation) (country Japan))
   (movie (title ?t) (genre animation) (country Japan))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: японская анимация")))
   (assert (explanation (rule-name "combo-animation-japan")
                        (condition (str-cat "Японская анимация: " ?t)))))

(defrule combo-thriller-south-korea
   (user-preference (genre thriller) (country South-Korea))
   (movie (title ?t) (genre thriller) (country South-Korea))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: корейский триллер")))
   (assert (explanation (rule-name "combo-thriller-south-korea")
                        (condition (str-cat "Корейский триллер: " ?t)))))

(defrule combo-crime-usa
   (user-preference (genre crime) (country USA))
   (movie (title ?t) (genre crime) (country USA))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: американский криминал")))
   (assert (explanation (rule-name "combo-crime-usa")
                        (condition (str-cat "Американский криминал: " ?t)))))

(defrule combo-action-usa
   (user-preference (genre action) (country USA))
   (movie (title ?t) (genre action) (country USA))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: американский боевик")))
   (assert (explanation (rule-name "combo-action-usa")
                        (condition (str-cat "Американский боевик: " ?t)))))

(defrule combo-drama-usa
   (user-preference (genre drama) (country USA))
   (movie (title ?t) (genre drama) (country USA))
   =>
   (assert (recommendation (movie-title ?t) (score 2) (reason "Идеально: американская драма")))
   (assert (explanation (rule-name "combo-drama-usa")
                        (condition (str-cat "Американская драма: " ?t)))))

(defrule aggregate-init
   (declare (salience 5))
   ?rec <- (recommendation (movie-title ?t) (score ?s) (reason ?r))
   (not (movie-score (title ?t)))
   =>
   (retract ?rec)
   (assert (movie-score (title ?t) (total ?s) (reasons ?r))))

(defrule aggregate-add
   (declare (salience 5))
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

(defrule ask-genre
   (declare (salience 10))
   ?up <- (user-preference (stage 0))
   =>
   (printout t "Жанр (drama, crime, action, sci-fi, comedy, thriller, animation, fantasy, horror, none): " crlf)
   (modify ?up (genre (read)) (stage 1)))

(defrule ask-country
   (declare (salience 10))
   ?up <- (user-preference (stage 1))
   =>
   (printout t "Страна (USA, France, Japan, South-Korea, UK, Australia, none): " crlf)
   (modify ?up (country (read)) (stage 2)))

(defrule ask-period
   (declare (salience 10))
   ?up <- (user-preference (stage 2))
   =>
   (printout t "Период (classic, nineties, noughties, tens, recent, any): " crlf)
   (modify ?up (period (read)) (stage 3)))

(defrule ask-max-runtime
   (declare (salience 10))
   ?up <- (user-preference (stage 3))
   =>
   (printout t "Макс. продолжительность в минутах (100, 130, 160, 200 или any): " crlf)
   (modify ?up (max-runtime (read)) (stage 4)))

(defrule ask-max-age
   (declare (salience 10))
   ?up <- (user-preference (stage 4))
   =>
   (printout t "Макс. возрастной рейтинг (6, 12, 16, 18 или any): " crlf)
   (modify ?up (max-age (read)) (stage 5)))

(defrule validate-all
   (declare (salience 20))
   ?up <- (user-preference (stage 5)
                           (genre ?g) (country ?c) (period ?p)
                           (max-runtime ?r) (max-age ?a))
   (test (or (not (valid-genre ?g))
             (not (valid-country ?c))
             (not (valid-period ?p))
             (not (valid-max-runtime ?r))
             (not (valid-max-age ?a))))
   =>
   (printout t "==========================================" crlf)
   (printout t "ОБНАРУЖЕНЫ ОШИБКИ ВВОДА:" crlf)
   (if (not (valid-genre ?g)) then
       (printout t "  - Жанр: «" ?g "» — недопустимое значение." crlf))
   (if (not (valid-country ?c)) then
       (printout t "  - Страна: «" ?c "» — недопустимое значение." crlf))
   (if (not (valid-period ?p)) then
       (printout t "  - Период: «" ?p "» — недопустимое значение." crlf))
   (if (not (valid-max-runtime ?r)) then
       (printout t "  - Продолжительность: «" ?r "» — требуется число из {100,130,160,200} или any." crlf))
   (if (not (valid-max-age ?a)) then
       (printout t "  - Возрастной рейтинг: «" ?a "» — требуется число из {6,12,16,18} или any." crlf))
   (printout t "Повторите ввод с первого шага." crlf)
   (printout t "==========================================" crlf)
   (modify ?up (genre none) (country none) (period any)
               (max-runtime any) (max-age any) (stage 0)))

(defrule finish-input
   (declare (salience 10))
   ?up <- (user-preference (stage 5)
                           (genre ?g) (country ?c) (period ?p)
                           (max-runtime ?r) (max-age ?a))
   (test (and (valid-genre ?g)
              (valid-country ?c)
              (valid-period ?p)
              (valid-max-runtime ?r)
              (valid-max-age ?a)))
   =>
   (printout t "Ввод завершён. Запуск анализа..." crlf)
   (modify ?up (stage 6)))