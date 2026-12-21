FROM gcc:13-bookworm AS builder
WORKDIR /app
COPY . .
RUN make -C lib && make -C apps/loadgen

FROM debian:bookworm-slim AS runtime
WORKDIR /app
COPY --from=builder /app/apps/loadgen/loadgen /app/loadgen

CMD ["/app/loadgen"]
