FROM node:20-alpine

WORKDIR /usr/src/app

# Install dependencies
COPY package.json package-lock.json* ./
RUN npm ci --only=production

# Copy app
COPY . .

EXPOSE 3000

ENV NODE_ENV=production

CMD ["node", "src/index.js"]
