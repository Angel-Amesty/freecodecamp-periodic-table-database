#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number = $1;")
else
  ELEMENT_DATA=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE symbol = '$1' OR name = '$1';")
fi

if [[ -z $ELEMENT_DATA ]]
then
  echo "I could not find that element in the database."
else
  echo "$ELEMENT_DATA" | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
  do
    CLEAN_NAME=$(echo $NAME | sed 's/ //g')
    CLEAN_SYMBOL=$(echo $SYMBOL | sed 's/ //g')
    CLEAN_TYPE=$(echo $TYPE | sed 's/ //g')
    CLEAN_MASS=$(echo $MASS | sed 's/ //g')
    CLEAN_MELTING=$(echo $MELTING | sed 's/ //g')
    CLEAN_BOILING=$(echo $BOILING | sed 's/ //g')

    echo "The element with atomic number $ATOMIC_NUMBER is $CLEAN_NAME ($CLEAN_SYMBOL). It's a $CLEAN_TYPE, with a mass of $CLEAN_MASS amu. $CLEAN_NAME has a melting point of $CLEAN_MELTING celsius and a boiling point of $CLEAN_BOILING celsius."
  done
fi

# update 1
# update 2
# update 3
# update 4
