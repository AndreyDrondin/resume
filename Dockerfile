FROM ubuntu:18.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Moscow

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        tzdata \
        texlive-base \
        texlive-latex-recommended \
        texlive-latex-extra \
        texlive-fonts-recommended \
        texlive-fonts-extra \
        texlive-generic-recommended \
        texlive-generic-extra \
        texlive-pictures \
        texlive-science \
        texlive-lang-cyrillic \
        dvipng \
        cm-super && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /resume

COPY CV/ ./CV/
COPY build.sh .
RUN chmod +x build.sh

ENTRYPOINT ["./build.sh"]