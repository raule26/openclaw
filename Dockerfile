FROM node:18

WORKDIR /app

RUN apt-get update && apt-get install -y git

RUN git clone https://github.com/nerfthis/openclaw.git .

RUN npm install

EXPOSE 3000

CMD ["npm", "start"]
