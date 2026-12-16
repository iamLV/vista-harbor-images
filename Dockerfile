FROM ubuntu:24.04 AS runtime

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC
ENV PYTHONUNBUFFERED=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        python3 \
        python3-pip \
        ca-certificates \
        curl \
        fonts-liberation \
        libnss3 \
        libnspr4 \
        libatk1.0-0 \
        libatk-bridge2.0-0 \
        libcups2 \
        libdrm2 \
        libxkbcommon0 \
        libxcomposite1 \
        libxdamage1 \
        libxfixes3 \
        libxrandr2 \
        libgbm1 \
        libasound2t64 \
        libpango-1.0-0 \
        libcairo2 \
        libx11-xcb1 \
        ffmpeg \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install --break-system-packages --no-cache-dir \
        beautifulsoup4==4.12.3 \
        playwright==1.48.0 \
        pillow==10.4.0 \
        numpy==2.1.3 \
    && python3 -m playwright install --with-deps chromium

WORKDIR /app

ENV PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers
RUN mv /root/.cache/ms-playwright /opt/pw-browsers && chmod -R a+rX /opt/pw-browsers && mkdir -p /logs/verifier
FROM runtime AS agent
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC
ENV PYTHONUNBUFFERED=1
ENV REF_URL=http://127.0.0.1:8787/
ENV KAIRO_OBSERVE_SOCK=/run/kairo-observe/observe.sock
ENV PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers

RUN (id ubuntu >/dev/null 2>&1 || useradd -m -u 1000 -s /bin/bash ubuntu) \
    && mkdir -p /app/input \
    && chown -R ubuntu:ubuntu /app \
    && ln -sf /usr/bin/python3 /usr/local/bin/python

COPY tools/ /usr/local/bin/
RUN chmod 755 /usr/local/bin/kairo-*

WORKDIR /app
USER ubuntu
CMD ["sleep", "infinity"]
