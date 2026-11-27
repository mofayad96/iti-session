FROM golang:1.27    


WORKDIR /app


COPY ./src /app


RUN go mod download

ENV PORT=8080

EXPOSE 8080

ENTRYPOINT [ "go", "run" , "." ]
