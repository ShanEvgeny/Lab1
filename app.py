import clips
from flask import Flask, render_template, request

app = Flask(__name__)

env = clips.Environment()
env.load("course-work.clp")
env.load("movies.clp")


@app.route('/', methods=['GET', 'POST'])
def index():
    result = None
    all_results = []

    if request.method == 'POST':
        env.reset()
        for fact in list(env.facts()):
            if fact.template.name == "user-preference":
                fact.retract()

        allowed_values = {
            'genre': [
                'none', 'drama', 'crime', 'action', 'sci-fi',
                'comedy', 'thriller', 'animation', 'fantasy', 'horror'
            ],
            'country': [
                'none', 'USA', 'France', 'Japan',
                'South-Korea', 'UK', 'Australia'
            ],
            'period': [
                'any', 'classic', 'nineties', 'noughties',
                'tens', 'recent'
            ],
            'max-runtime': ['any', '100', '130', '160', '200'],
            'max-age': ['any', '6', '12', '16', '18'],
            'content-type': ['any', 'movie', 'series'],
            'franchise': ['any', 'standalone', 'franchise'],
            'reviewer-preference': ['any', 'russian', 'foreign'],
            'critics-important': ['no', 'yes']
        }
        preferences = {}

        for field, values in allowed_values.items():
            value = request.form.get(field, values[0])
            preferences[field] = value if value in values else values[0]

        env.assert_string(
            f"""
            (user-preference
                (genre {preferences['genre']})
                (country {preferences['country']})
                (period {preferences['period']})
                (max-runtime {preferences['max-runtime']})
                (max-age {preferences['max-age']})
                (content-type {preferences['content-type']})
                (franchise {preferences['franchise']})
                (reviewer-preference {preferences['reviewer-preference']})
                (critics-important {preferences['critics-important']})
                (stage 6))
            """
        )

        env.run(limit=10000)

        for fact in env.facts():
            if fact.template.name == "movie-score":
                all_results.append({
                    'title': fact['title'],
                    'score': fact['total'],
                    'reasons': list(fact['reasons']),
                })

        all_results.sort(
            key=lambda x: x['score'],
            reverse=True
        )

        result = all_results[0] if all_results else None

    return render_template(
        'index.html',
        result=result,
        all_results=all_results
    )


if __name__ == '__main__':
    app.run(debug=True)