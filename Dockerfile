FROM debian:12-slim

ARG VERSION

WORKDIR /root

COPY code-server /usr/bin/

COPY code-server-$VERSION-linux-amd64.tar.gz .

RUN tar x -zf code-server-$VERSION-linux-amd64.tar.gz \
    && mv code-server-$VERSION-linux-amd64 /usr/lib/code-server \
    && rm code-server-$VERSION-linux-amd64.tar.gz

CMD ["code-server"]
