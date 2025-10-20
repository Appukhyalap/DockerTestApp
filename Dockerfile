FROM node:alpine

ENV APP_NAME=LearnDocker \
    PORT=3000 \
    DB_URI=mongodb://mongo_db:27017/dockerlearn  

WORKDIR /app

COPY package.json ./
RUN npm install

COPY ./src ./src/

COPY ./config.js ./
COPY ./.env ./

EXPOSE 3000

CMD ["node", "src/server.js"]