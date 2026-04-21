FROM alpine:latest
RUN apk add --no-cache ca-certificates unzip wget
# This downloads the Linux version of PocketBase
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v0.22.0/pocketbase_0.22.0_linux_amd64.zip
RUN unzip pocketbase_0.22.0_linux_amd64.zip -d /pb
EXPOSE 8080
# Starts the database on the port Render expects
CMD ["/pb/pocketbase", "serve", "--http=0.0.0.0:8080"]