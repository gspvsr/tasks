FROM us-central1-docker.pkg.dev/bespokelabs/nebula-devops-registry/nebula-devops:1.0

ENV DISPLAY_NUM=1
ENV COMPUTER_HEIGHT_PX=768
ENV COMPUTER_WIDTH_PX=1024

# Copy grader
WORKDIR /app
COPY grader.py .

# Install any extra python deps if needed (keep minimal)
RUN pip install --no-cache-dir requests

CMD ["python", "grader.py"]
