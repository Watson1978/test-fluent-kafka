FROM ruby:3.2-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    libsasl2-dev \
    libsasl2-modules-gssapi-mit \
    krb5-user

# rdkafka
RUN gem install rdkafka  --platform ruby
RUN gem install ruby-kafka gssapi --platform ruby

WORKDIR /app

CMD ["sleep", "infinity"]