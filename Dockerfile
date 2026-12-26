# The full image has the tools that some gems need to compile
FROM ruby:3.4 AS build
WORKDIR /app
ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_WITHOUT=development:test
COPY Gemfile Gemfile.lock ./
RUN bundle install && rm -rf "$BUNDLE_APP_CONFIG"/ruby/*/cache
COPY . .
# Prepares files that make the server start faster
RUN bundle exec bootsnap precompile -j 1 --gemfile app/ config/ \
  && SECRET_KEY_BASE_DUMMY=1 bin/rails assets:precompile

# The small image is enough to run the server
FROM ruby:3.4-slim
WORKDIR /app
ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_WITHOUT=development:test \
    PORT=80
COPY --from=build /usr/local/bundle /usr/local/bundle
COPY --from=build /app /app
EXPOSE 80
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
