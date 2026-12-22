FROM python:3.11-alpine
WORKDIR /app
COPY server.py /app/
USER nobody
EXPOSE 8080
CMD ["python3", "server.py"]
