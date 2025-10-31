# Dockerfile for static Nginx site deployment
# ----------------------------------------------------
# This Dockerfile builds a minimal Nginx container image
# serving static files (index.html, login.html, assets/).
# ----------------------------------------------------


# Base image (use Alpine for lightweight image)
FROM nginx:stable-alpine


# Maintainer info (optional)
LABEL maintainer="yourname@example.com"


# Set working directory for website files
WORKDIR /usr/share/nginx/html


# Remove default Nginx website files
RUN rm -rf ./*


# Copy project files from repo (index.html, login.html, assets/)
COPY index.html ./
COPY login.html ./
COPY assets ./assets


# Expose HTTP port
EXPOSE 80


# Optional: Add a custom nginx.conf if needed
# COPY nginx.conf /etc/nginx/conf.d/default.conf


# Healthcheck (optional)
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s CMD wget -qO- http://localhost/ || exit 1


# Start Nginx (default CMD in base image already does this)
CMD ["nginx", "-g", "daemon off;"]
