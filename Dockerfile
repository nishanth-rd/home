FROM alpine:3.21 AS builder
ARG MDBOOK_VERSION=v0.5.4
RUN apk add --no-cache curl tar \
 && arch="$(uname -m)" \
 && case "$arch" in \
      x86_64) target="x86_64-unknown-linux-musl" ;; \
      aarch64|arm64) target="aarch64-unknown-linux-musl" ;; \
      *) echo "Unsupported architecture: $arch" && exit 1 ;; \
    esac \
 && curl -fsSL "https://github.com/rust-lang/mdBook/releases/download/${MDBOOK_VERSION}/mdbook-${MDBOOK_VERSION}-${target}.tar.gz" \
    | tar -xz -C /usr/local/bin mdbook

WORKDIR /app
COPY book.toml ./
COPY src ./src
RUN mdbook build

FROM nginx:alpine
COPY --from=builder /app/book /usr/share/nginx/html/home
RUN printf 'server {\n  listen 80;\n  root /usr/share/nginx/html;\n  location = / { return 302 /home/; }\n  location /home/ { try_files $uri $uri/ $uri.html /home/404.html; }\n}\n' > /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
