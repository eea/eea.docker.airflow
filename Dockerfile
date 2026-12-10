FROM apache/airflow:3.4.0

USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      git \
      libmagic1 \
      gosu && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY ./requirements.txt /requirements.txt
COPY ./docker_start.sh /docker_start.sh
RUN chmod +x /docker_start.sh

USER airflow
RUN pip install --no-cache-dir -r /requirements.txt

USER root
ENTRYPOINT ["/usr/bin/dumb-init", "--", "/docker_start.sh"]
