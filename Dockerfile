FROM node:22-alpine

WORKDIR /app

COPY package*.json ./
COPY server/package*.json ./server/
COPY client/package*.json ./client/

RUN npm install --prefix server
RUN npm install --include=dev --prefix client

COPY . .

RUN npm run build --prefix client
ENV NODE_ENV=production

CMD ["npm", "start", "--prefix", "server"]