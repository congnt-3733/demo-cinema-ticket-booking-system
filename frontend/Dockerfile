# Stage 1: Build the React app
FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

# Pass build arguments for TMDB API if needed
ARG REACT_APP_API_KEY
ARG REACT_APP_ACCESS_TOKEN
ENV REACT_APP_API_KEY=$REACT_APP_API_KEY
ENV REACT_APP_ACCESS_TOKEN=$REACT_APP_ACCESS_TOKEN

RUN npm run build

# Stage 2: Serve with Nginx
FROM nginx:stable-alpine
COPY --from=build /app/build /usr/share/nginx/html
# Optional: Copy a custom nginx config if you have routing issues
# COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
