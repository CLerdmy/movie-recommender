FROM python:3.12-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends git libgomp1 \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --shell /bin/bash --uid 1000 vscode

WORKDIR /opt/movie-recommender
COPY pyproject.toml .

RUN python -m pip install --no-cache-dir "torch>=2.4" \
        --index-url https://download.pytorch.org/whl/cpu \
    && python -m pip freeze | grep '^torch==' > /tmp/torch-constraint.txt \
    && python -m pip install --no-cache-dir -c /tmp/torch-constraint.txt . \
    && python -m pip check \
    && python -c "import torch; assert torch.version.cuda is None, 'PyTorch with CUDA'"

USER vscode
WORKDIR /workspaces/movie-recommender