# aircraft-trade-eu
# GPL-3.0, source kept in the image, notices unchanged.
FROM python:3.11-slim

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential git graphviz libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

RUN python -m pip install --upgrade pip \
    && python -m pip install -e . \
    && python -m pip install pytest notebook

# source tree stays in the image: GPL-3.0 obligation
CMD ["python", "-c", "import fastoad; print(fastoad.__version__)"]
