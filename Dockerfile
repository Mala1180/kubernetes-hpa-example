FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY requirements.txt .
COPY app.py .
COPY pyproject.toml .
COPY poetry.lock .

RUN pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

RUN poetry install --no-root


EXPOSE 3000

CMD ["poetry", "run", "python", "app.py"]
