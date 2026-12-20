# ---- Stage 1: builder - full image with compilers and build tools ----
FROM python:3.14 AS builder
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --no-cache-dir networkx dash plotly

# ---- Stage 2: runtime - only what's needed to run ----
FROM python:3.14-slim
RUN groupadd -r webservice && useradd --no-log-init -r -g webservice webservice
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
WORKDIR /app
COPY GraphAnalysis.py obj_dependency_data.csv ./
USER webservice:webservice
EXPOSE 8050
ENTRYPOINT ["python", "GraphAnalysis.py"]
CMD ["obj_dependency_data.csv"]