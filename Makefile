SHELL := /bin/bash
ROOT  := $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))

export PYTHONDONTWRITEBYTECODE = 1
export PYTHONUNBUFFERED        = 1
export PYTHONPATH              = $(ROOT)/src

export PIP_DEFAULT_TIMEOUT     = 300
export POETRY_REQUESTS_TIMEOUT = 300

CONDA_ENV_NAME = pandas3

# -----------------------------------------------------------------------------
# defaults
# -----------------------------------------------------------------------------

.DEFAULT_GOAL = notebook

# -----------------------------------------------------------------------------
# conda environment
# -----------------------------------------------------------------------------

.PHONY: env-create
env-create:
	@conda create --yes --name "$(CONDA_ENV_NAME)" \
		python=3.12.12 \
		conda-forge::poetry=2.2.1

.PHONY: env-remove
env-remove:
	@conda env remove --yes --name "$(CONDA_ENV_NAME)"

.PHONY: env-poetry-install
env-poetry-install:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		poetry install --no-root --no-directory

.PHONY: env-poetry-update
env-poetry-update:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		poetry update

.PHONY: env-poetry-show
env-poetry-show:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		poetry show

.PHONY: env-shell
env-shell:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		bash

.PHONY: env-python
env-python:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		python3

.PHONY: env-info
env-info:
	@conda run --no-capture-output --live-stream --name "$(CONDA_ENV_NAME)" \
		conda info
