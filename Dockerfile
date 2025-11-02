FROM golang:1.25

WORKDIR /app

COPY . ./

RUN go mod download

COPY . .

RUN go build -o my-app

CMD ["./my-app"]
