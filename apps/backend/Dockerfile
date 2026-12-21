FROM gcc:13-bookworm AS builder
WORKDIR /app
COPY . .
RUN make -C lib && make -C apps/backend

FROM debian:bookworm-slim AS runtime
WORKDIR /app
COPY --from=builder /app/apps/backend/backend /app/backend

EXPOSE 9000
CMD ["/app/backend"]

