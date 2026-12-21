FROM ruby:3.1.7-slim-bookworm
WORKDIR /app
COPY Gemfile* ./
RUN gem install bundler:2.4.22
ENV BUNDLER_VERSION=2.4.22
RUN apt-get update \
 && apt-get install -y --no-install-recommends build-essential \
 && rm -rf /var/lib/apt/lists/*

RUN bundle install --jobs 4 --retry 3

EXPOSE 4567
CMD ["bundle", "exec", "middleman", "server", "--watcher-force-polling"]
