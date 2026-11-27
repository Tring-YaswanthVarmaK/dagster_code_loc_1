FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /opt/dagster/code_loc_1

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --no-install-project

COPY src ./src
COPY workspace.yaml ./

RUN uv sync --frozen --no-dev

ENV PATH="/opt/dagster/code_loc_1/.venv/bin:$PATH"

EXPOSE 3000

CMD ["/bin/sh", "-c", "dagster-daemon run -w /opt/dagster/code_loc_1/workspace.yaml & exec dagster-webserver -h 0.0.0.0 -p 3000 -w /opt/dagster/code_loc_1/workspace.yaml"]