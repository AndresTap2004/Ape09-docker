FROM python:3.12-slim AS builder
WORKDIR /build
COPY app/main.py .

FROM python:3.12-slim AS runner
WORKDIR /app
ENV PORT=8000
RUN useradd -m appuser
COPY --from=builder /build/main.py .
USER appuser
EXPOSE 8000
ENTRYPOINT ["python", "-u"]
CMD ["main.py"]
