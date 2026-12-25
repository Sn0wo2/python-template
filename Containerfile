FROM docker.io/library/python:3.15-slim-trixie AS build

COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

ENV UV_COMPILE_BYTECODE=1 \
    UV_NO_CACHE=1 \
    UV_NO_DEV=1 \
    UV_PYTHON_DOWNLOADS=never

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-install-project --no-editable

COPY LICENSE ./
COPY src ./src
RUN uv sync --locked --no-editable

FROM docker.io/library/python:3.15-slim-trixie

COPY --from=build /app/.venv /app/.venv

USER nobody

ENTRYPOINT ["/app/.venv/bin/python-template"]
