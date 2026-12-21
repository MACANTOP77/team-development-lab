FROM gcc:13-bookworm AS builder
WORKDIR /app
COPY . .
RUN make -C lib && make -C apps/balancer

FROM debian:bookworm-slim AS runtime
WORKDIR /app
COPY --from=builder /app/apps/balancer/balancer /app/balancer

EXPOSE 8080
CMD ["/app/balancer"]
