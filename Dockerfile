# Build stage: install dependencies and create Parcel production build
FROM node:20-alpine AS build

WORKDIR /app

COPY package.json ./
RUN npm install

COPY .htmlhintrc .stylelintrc.json ./
COPY src ./src
COPY styles ./styles

RUN npm run verify

# Runtime stage: serve the static website using Nginx
FROM nginx:1.27-alpine

COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
