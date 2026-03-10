#Build and install dependencies
FROM python:3.9-slim as builder
WORKDIR /app
COPY app/requirements.txt .
RUN pip install --user -r requirements.txt

#Final image
FROM python:3.9-slim
WORKDIR /app
#ambil library yang sudah diinstall di builder
COPY --from=builder /root/.local /root/.local
COPY app/ .

ENV PATH=/root/.local/bin:$PATH
EXPOSE 5000
CMD ["python", "main.py"]
