FROM python:3.10-slim

WORKDIR /app

# сначала зависимости — чтобы кэш работал эффективно
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

# затем код
COPY . /app

CMD ["python", "app.py"]
