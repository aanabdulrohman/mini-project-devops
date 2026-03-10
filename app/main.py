from flask import Flask
from redis import Redis

app = Flask(__name__)
redis = Redis(host='redis-server', port=6379)

@app.route('/')
def hello():
    count = redis.incr('hits')
    return f'Hallo! Halaman ini sudah dikunjungi {count} kali.'

if __name__ == '__main__':
    app.run(host="0.0.0.0", debug=True)