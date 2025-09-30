export VERSION=4.104.2

[ ! -f  code-server-$VERSION-linux-amd64.tar.gz ] && wget \
    https://github.com/coder/code-server/releases/download/v$VERSION/code-server-$VERSION-linux-amd64.tar.gz

docker build -t audinue/code-server:latest --build-arg VERSION=$VERSION .
