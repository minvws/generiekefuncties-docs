FROM eclipse-temurin:21-jdk-jammy

# Install native compilation dependencies.
RUN apt-get update -y && apt-get upgrade -y
RUN apt-get install -y gcc g++ make apt-utils

# Install Node from NodeSource.
RUN curl -fsSL https://deb.nodesource.com/setup_26.x | bash -
RUN apt-get install -y nodejs

# Install Jekyll for Ubuntu/Debian: https://jekyllrb.com/docs/installation/ubuntu/
RUN apt-get install -y ruby-full build-essential zlib1g-dev
RUN gem install -N jekyll bundler

RUN mkdir /app
WORKDIR /app

# Install the FHIR Shorthand transfiler:
RUN npm i -g fsh-sushi

# A new version invalidates the cache from here, so `make builder` downloads it.
ARG PUBLISHER_VERSION=latest
RUN mkdir -p /opt/ig-publisher \
    && if [ "$PUBLISHER_VERSION" = latest ]; then \
         url=https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar; \
       else \
         url=https://github.com/HL7/fhir-ig-publisher/releases/download/$PUBLISHER_VERSION/publisher.jar; \
       fi \
    && curl -fL "$url" -o /opt/ig-publisher/publisher.jar \
    && echo "$PUBLISHER_VERSION" > /opt/ig-publisher/version.txt

# Allow builds with the host UID/GID rather than root.
RUN chmod 1777 /app
ENV HOME=/tmp

# Note: ig.ini and sushi-config.yaml should be mounted as volumes when running the container
# This allows for configuration changes without rebuilding the image

ENTRYPOINT ["java", "-Dfile.encoding=UTF-8", "-jar", "/opt/ig-publisher/publisher.jar", "-ig", "/app"]
