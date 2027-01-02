#!  /bin/sh

# Extract and download files 
wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz
tar -zxvf bootcamp-node-envvars-project-1.0.0.tgz

# Set environment variables 
export APP_ENV=dev
export DB_USER=myuser
export DB_PWD=mysecret

# Set log directory based on the first parameter
if ![ls "$1" &> /dev./null ]
then 
	mkdir "$1"
fi

export LOG_DIR="$1"

# Enter the decrompress node.js project directory 
cd package

pwd

# Install dependencies 
npm install forever -g
npm install

# Start the node.js server as a background process
node server.js

