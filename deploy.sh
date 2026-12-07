#!/bin/bash

back='/home/ullas/project_2/Recruitment-System/backend'

frontend='/home/ullas/project_2/Recruitment-System/frontend'

backend='/home/ullas/project_2/Recruitment-System/backend/target/recruitment-1.0.0.jar'

sudo apt install nodejs -y

sudo apt install npm -y

sudo apt install maven -y

sudo apt install openjdk-17-jdk -y

sudo apt install mysql-server -y

set -a

source "/home/ullas/project_2/Recruitment-System/.env"

set +a

sudo mysql < /home/ullas/requirement.sql

cd "$back"

mvn clean install -Pprod

if [ -f "$backend" ];
then
	echo "target file created"

	nohup java -jar "$backend" -Pprod > app.log 2>&1 &
else

	echo "error occured"

fi

cd ".."

cd "$frontend"
npm install
npm run build
npm start
