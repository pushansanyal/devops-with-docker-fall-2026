FROM docker:27-cli
RUN apk add --no-cache git
COPY builder.sh /build.sh
ENTRYPOINT ["sh","/build.sh"]
