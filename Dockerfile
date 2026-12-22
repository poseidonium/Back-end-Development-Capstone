FROM python:3.9.16-slim

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV APP=/app

WORKDIR $APP

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

RUN chmod +x /app/entrypoint.sh
RUN chgrp -R 0 /app && chmod -R g=u /app

ENTRYPOINT ["/bin/bash","/app/entrypoint.sh"]

CMD ["python","manage.py","runserver","0.0.0.0:8000"]
