#!/bin/sh

# Start the Ollama server in the background
ollama serve &

# Capture the Process ID (PID)
pid=$!

# Wait for the server to initialize
sleep 3

# Pull the specified model
ollama pull $OLLAMA_MODEL

# Bring the server process to the foreground to keep the container alive
wait $pid