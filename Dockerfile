FROM ruby:3.2

ARG RAILS_ENV
ARG PROJECT_NAME
ARG PORT

ENV RAILS_ENV=$RAILS_ENV
ENV PROJECT_NAME=$PROJECT_NAME
ENV PORT=$PORT

RUN apt-get update && \
    apt-get install -y \
    nodejs \
    yarn \
    build-essential \
    libpq-dev \
    curl \ 
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /app

COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
    
COPY Gemfile* .
RUN bundle install --jobs 4 --retry 3

COPY . .

EXPOSE $PORT

ENTRYPOINT ["entrypoint.sh"]
