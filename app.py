import multiprocessing
import os
import socket
import time

import redis
from flask import Flask

app = Flask(__name__)

redis_host = os.environ.get('REDIS_HOST', 'redis')
redis_port = int(os.environ.get('REDIS_PORT', 6379))
cache = redis.Redis(host=redis_host, port=redis_port)


@app.route('/')
def hello():
    hits = cache.incr('hits')
    hostname = socket.gethostname()
    return (f'Hello! This page has been visited {hits} times. '
            f'<br>Served by pod: <b>{hostname}</b>\n')


@app.route('/busy-wait')
def busy_wait():

    def burn():
        start = time.time()
        i = 0
        while time.time() - start < 5:
            i += 1

    processes = []
    for _ in range(multiprocessing.cpu_count()):
        p = multiprocessing.Process(target=burn)
        p.start()
        processes.append(p)

    for p in processes:
        p.join()

    print('Finished busy-waiting.')
    return 'Finished busy-waiting.\n'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=3000, debug=True)
