FROM node:20-bullseye-slim

RUN apt-get update && apt-get install -y \
    ffmpeg\
    git\
    && rm -rf /var/lib/lists/*

RUN git clone https://github.com/Ainz-dev/c

WORKDIR /ovl_bot

RUN rpm install

EXPOSE 8000

CMD {"npm","run","Ovl"}
