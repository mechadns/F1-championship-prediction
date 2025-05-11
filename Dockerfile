FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY . .

# Add retry and timeout options to pip
RUN pip install --upgrade pip
RUN pip install --default-timeout=100 --retries=10 pandas numpy matplotlib seaborn jupyter
RUN pip install --default-timeout=100 --retries=10 git+https://github.com/jolpica/jolpica-f1.git

EXPOSE 8888

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--allow-root", "--no-browser"]

