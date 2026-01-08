# Use the official Ollama base image
FROM ollama/ollama:latest

# Expose the Ollama port
EXPOSE 11434

# 1. Start Ollama in the background
# 2. Wait for the server to be ready (sleep)
# 3. Pull the specific model
# 4. Clean up background processes
RUN ollama serve & \
    sleep 5 && \
    ollama pull qwen3-embedding:0.6b && \
    pkill ollama

# Set the default command to start Ollama
ENTRYPOINT ["ollama", "serve"]