FROM golang:1.27-alpine AS build
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /helloworld .

FROM alpine:3.23
RUN adduser -D -H -u 10001 app
COPY --from=build /helloworld /usr/local/bin/helloworld
USER app
EXPOSE 8080
ENTRYPOINT ["/usr/local/bin/helloworld"]
