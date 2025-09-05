FROM python:3.9-slim-buster

WORKDIR /app

COPY . /app

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000

ENV FLASK_APP=src/flask_app.py

ENTRYPOINT ["flask"]

CMD ["run", "--host=0.0.0.0"]

# disable debug mode
# ENV FLASK_ENV=production

# Flask’s built-in server isn’t suitable for production. Replace with Gunicorn:
# RUN pip install gunicorn
# CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]

# Add a healthcheck to monitor container health:
# HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
# CMD curl --fail http://localhost:5000 || exit 1