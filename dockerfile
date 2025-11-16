# Use official Meilisearch image
FROM getmeili/meilisearch:v1.8

# Disable analytics + set environment to production
ENV MEILI_NO_ANALYTICS=true
ENV MEILI_ENV=production

# Railway provides PORT automatically, so we match it
ENV MEILI_HTTP_ADDR=0.0.0.0:7700

# Expose the default Meilisearch port
EXPOSE 7700

# Final command to run the search engine
CMD ["meilisearch"]
