#Why do we need Node.js inside the container?
#Because our backend is written using Node.js. The container needs a Node.js runtime to execute server.js.
#node:20-alpine is the base ima

FROM node:20-alpine

#We need a working directory inside the container where our application files will live.
#app is that directory.

WORKDIR /app

#COPY copies files from your computer into the image.
#package*.json matches package.json and package-lock.json.
#./ represents the current working directory inside the container.

COPY package*.json ./

#It installs the project dependencies inside the Docker image.
#Remember the difference:
#- npm ci runs during image building.
#- CMD runs when the container starts.

RUN npm ci

#This copies the remaining project files into the container's /app directory.

COPY . .

#Our HabitLog backend listens on port 5000.
#This instruction documents the container port. It does not publish the port to your computer.

EXPOSE 5000

#This tells Docker what command to execute when the container starts.

CMD ["node", "server.js"]