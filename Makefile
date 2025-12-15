.PHONY: all base gemini clean

BASE_TAG := ai-base:1
GEMINI_TAG := ai-gemini:1

BASE_DIR := base
GEMINI_DIR := gemini

all: base gemini

base:
	docker build -t $(BASE_TAG) $(BASE_DIR)

gemini: base
	docker build -t $(GEMINI_TAG) $(GEMINI_DIR)

clean:
	docker rmi $(GEMINI_TAG) $(BASE_TAG) || true
