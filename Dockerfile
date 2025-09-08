# Use official Nginx image
FROM nginx:latest

# Remove default Nginx HTML
RUN rm -rf /usr/share/nginx/html/*

# Copy all your website files into Nginx root
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
