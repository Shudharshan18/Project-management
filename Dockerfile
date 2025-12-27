# Use official Leantime image as base
FROM leantime/leantime:latest

# Copy your modified source code into container
COPY . /var/www/html

# Fix permissions for Apache/PHP
RUN chown -R www-data:www-data /var/www/html \
 && chmod -R 755 /var/www/html
