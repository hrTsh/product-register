FROM ruby:3.2.2-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    postgresql-client \
    nodejs \
    npm \
    libyaml-dev \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn

WORKDIR /product-register
COPY Gemfile Gemfile.lock /product-register/

# プラットフォーム追加（M1 Mac対応）
RUN bundle lock --add-platform x86_64-linux --add-platform aarch64-linux || true
RUN bundle install