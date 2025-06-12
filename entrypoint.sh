#! /bin/bash

set -e

RAILS_ENV=${RAILS_ENV:-development}
PROJECT_NAME=${PROJECT_NAME:-core}
PORT=${PORT:-3000}

if [ ! -f Gemfile.lock ]; then
    rails new . \
        --api \
        --skip-test \
        --skip-docker \
        --skip-git

    echo "Projeto Rails '$PROJECT_NAME' criado com sucesso"
else
    bundle install --jobs 4 --retry 3
fi

rails db:create || true
rails db:migrate || true

if [ "$RAILS_ENV" = "production" ]; then
    echo "Pré-compilando assets para produção..."
    rails assets:precompile
fi

rm -f tmp/pids/server.pid

if [ -z "$1" ]; then
    echo "Iniciando o servidor Rails em $RAILS_ENV na porta $PORT..."
    ls
    exec bundle exec rails s -b 0.0.0.0 -p "$PORT"
else
    echo "Executando o comando: $@"
    exec "$@"
fi
