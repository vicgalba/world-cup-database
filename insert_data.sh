#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

$PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY CASCADE;"

cat games.csv | while IFS=',' read year round winner opponent winner_goals opponent_goals
do

  #tabla de equipos
  if [[ $year == "year" ]]; then
    continue
  fi

  WINNER=$winner
  OPPONENT=$opponent

  WINNER_EXIST=$($PSQL "SELECT name FROM teams WHERE name='$WINNER';")
  OPPONENT_EXIST=$($PSQL "SELECT name FROM teams WHERE name='$OPPONENT';")
  
  if [[ -z $WINNER_EXIST ]]
  then

    echo "$($PSQL "INSERT INTO teams(name) VALUES ('$WINNER')")"
  fi

  if [[ -z $OPPONENT_EXIST ]]
  then

    echo "$($PSQL "INSERT INTO teams(name) VALUES ('$OPPONENT')")"
  fi

  #tabla de partidos

  WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER';")
  OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT';")

  echo "$($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ('$year', '$round', '$WINNER_ID', '$OPPONENT_ID', '$winner_goals', '$opponent_goals')")"


   

done