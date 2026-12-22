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

        for f in env.facts():
            if f.template.name == "user-preference":
                f.retract()

        genre       = request.form.get('genre', 'none')
        country     = request.form.get('country', 'none')
        period      = request.form.get('period', 'any')
        max_runtime = request.form.get('max-runtime', 'any')
        max_age     = request.form.get('max-age', 'any')

        env.assert_string(
            f"(user-preference (genre {genre}) (country {country}) (period {period}) "
            f"(max-runtime {max_runtime}) (max-age {max_age}) (stage 6))"
        )
        env.run(limit=10000)

        for f in env.facts():
            if f.template.name == "movie-score":
                all_results.append({
                    'title': f['title'],
                    'score': f['total'],
                    'reasons': list(f['reasons']),
                })

        all_results.sort(key=lambda x: x['score'], reverse=True)
        result = all_results[0] if all_results else None

    return render_template('index.html', result=result, all_results=all_results)


if __name__ == '__main__':
    app.run(debug=True)