FROM docker:27-cli
RUN apk add --no-cache git
COPY build.sh /build.sh
ENTRYPOINT ["sh","/build.sh"]
