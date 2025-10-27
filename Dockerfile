# Use the official Ollama image
FROM ollama/ollama

# Expose the standard port
EXPOSE 11434

# Set the model to use a smaller, more efficient one for free tiers
ENV OLLAMA_MODEL=tinyllama

# Copy the startup script and make it executable
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Set the script as the main command for the container
ENTRYPOINT ["/start.sh"]